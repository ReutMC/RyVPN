package portable

import (
	"archive/zip"
	"bytes"
	"os"
	"path/filepath"
	"testing"
)

// bundle zips [files] (name to content) as the build's zip would.
func bundle(t *testing.T, files map[string]string) []byte {
	t.Helper()
	var buf bytes.Buffer
	w := zip.NewWriter(&buf)
	for name, content := range files {
		entry, err := w.Create(name)
		if err != nil {
			t.Fatal(err)
		}
		if _, err := entry.Write([]byte(content)); err != nil {
			t.Fatal(err)
		}
	}
	if err := w.Close(); err != nil {
		t.Fatal(err)
	}
	return buf.Bytes()
}

func read(t *testing.T, path string) string {
	t.Helper()
	b, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	return string(b)
}

func TestUnpackWritesTheAppAndItsMarker(t *testing.T) {
	dir := filepath.Join(t.TempDir(), "app")
	b := bundle(t, map[string]string{
		"ryvpn.exe":           "the app",
		"core/ryvpn-core.exe": "the core",
		"core/ryvpn-tun.exe":  "the service",
		"data/flutter_assets": "assets",
		"flutter_windows.dll": "the engine",
	})
	if err := Unpack(b, dir, "1.1.0"); err != nil {
		t.Fatal(err)
	}
	if got := read(t, filepath.Join(dir, "ryvpn.exe")); got != "the app" {
		t.Errorf("the app: %q", got)
	}
	if got := read(t, filepath.Join(dir, "core", "ryvpn-core.exe")); got != "the core" {
		t.Errorf("the core: %q", got)
	}
	if got := read(t, filepath.Join(dir, "core", "ryvpn-tun.exe")); got != "the service" {
		t.Errorf("the service: %q", got)
	}
	if got := read(t, filepath.Join(dir, MarkerFile)); got != "1.1.0" {
		t.Errorf("the marker: %q", got)
	}
	if !HasApp(dir) {
		t.Error("the app's executable is not there")
	}
}

func TestNeedsUnpackForAnotherVersion(t *testing.T) {
	dir := filepath.Join(t.TempDir(), "app")
	b := bundle(t, map[string]string{AppExe: "app"})
	if err := Unpack(b, dir, "1.1.0"); err != nil {
		t.Fatal(err)
	}
	if NeedsUnpack(dir, "1.1.0") {
		t.Error("the same version needs no unpacking")
	}
	if !NeedsUnpack(dir, "1.2.0") {
		t.Error("another version needs unpacking")
	}
}

func TestNeedsUnpackWithoutTheApp(t *testing.T) {
	dir := filepath.Join(t.TempDir(), "app")
	if err := os.MkdirAll(dir, 0o700); err != nil {
		t.Fatal(err)
	}
	if !NeedsUnpack(dir, "1.1.0") {
		t.Error("a folder without the app needs unpacking")
	}
	if HasApp(dir) {
		t.Error("the app is not there")
	}
}

func TestUnpackReplacesTheOldApp(t *testing.T) {
	dir := filepath.Join(t.TempDir(), "app")
	if err := Unpack(
		bundle(t, map[string]string{AppExe: "old", "old.txt": "old"}),
		dir, "1.1.0",
	); err != nil {
		t.Fatal(err)
	}
	if err := Unpack(
		bundle(t, map[string]string{AppExe: "new"}),
		dir, "1.2.0",
	); err != nil {
		t.Fatal(err)
	}
	if got := read(t, filepath.Join(dir, AppExe)); got != "new" {
		t.Errorf("the app: %q", got)
	}
	if _, err := os.Stat(filepath.Join(dir, "old.txt")); !os.IsNotExist(err) {
		t.Error("the old app's files are still there")
	}
	if got := read(t, filepath.Join(dir, MarkerFile)); got != "1.2.0" {
		t.Errorf("the marker: %q", got)
	}
}

func TestUnpackRefusesPathsOutsideTheApp(t *testing.T) {
	dir := filepath.Join(t.TempDir(), "app")
	for _, name := range []string{"../escape.txt", "a/../../escape.txt", "/abs.txt"} {
		if err := Unpack(bundle(t, map[string]string{name: "x"}), dir, "1.1.0"); err == nil {
			t.Errorf("%q escaped the app folder", name)
		}
		if _, err := os.Stat(filepath.Join(filepath.Dir(dir), "escape.txt")); !os.IsNotExist(err) {
			t.Errorf("%q wrote outside the app folder", name)
		}
	}
	// The temporary folder is cleaned up behind a failure.
	if _, err := os.Stat(dir + ".unpacking"); !os.IsNotExist(err) {
		t.Error("the unpacking folder stayed behind")
	}
}

func TestUnpackTakesBackslashEntryNames(t *testing.T) {
	// Windows PowerShell 5.1 writes zip entry names with backslashes.
	var buf bytes.Buffer
	w := zip.NewWriter(&buf)
	entry, err := w.Create(`core\ryvpn-core.exe`)
	if err != nil {
		t.Fatal(err)
	}
	if _, err := entry.Write([]byte("the core")); err != nil {
		t.Fatal(err)
	}
	if err := w.Close(); err != nil {
		t.Fatal(err)
	}
	dir := filepath.Join(t.TempDir(), "app")
	if err := Unpack(buf.Bytes(), dir, "1.1.0"); err != nil {
		t.Fatal(err)
	}
	if got := read(t, filepath.Join(dir, "core", "ryvpn-core.exe")); got != "the core" {
		t.Errorf("the core: %q", got)
	}
}

func TestUnpackOfNothingUsable(t *testing.T) {
	if err := Unpack([]byte("not a zip"), filepath.Join(t.TempDir(), "app"), "1.1.0"); err == nil {
		t.Error("a broken bundle unpacked")
	}
}
