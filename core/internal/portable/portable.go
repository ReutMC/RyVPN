// Package portable unpacks RyVPN's single-file Windows build: the whole
// app travels inside the executable as a zip, and unpacks into a stable
// folder of the user's profile, where its data (accounts, settings, logs)
// stays across versions.
package portable

import (
	"archive/zip"
	"bytes"
	"errors"
	"fmt"
	"io"
	"os"
	"path"
	"path/filepath"
	"strings"
)

// MarkerFile holds the unpacked app's version, so a new build replaces
// the old files exactly once.
const MarkerFile = ".ryvpn-version"

// AppExe is the app's executable inside the unpacked folder.
const AppExe = "ryvpn.exe"

// NeedsUnpack tells whether the app in [dir] is not [version]'s: the
// marker is missing or differs, or the executable is.
func NeedsUnpack(dir, version string) bool {
	if !hasApp(dir) {
		return true
	}
	marker, err := os.ReadFile(filepath.Join(dir, MarkerFile))
	return err != nil || strings.TrimSpace(string(marker)) != version
}

// HasApp tells whether dir holds the app's executable.
func HasApp(dir string) bool { return hasApp(dir) }

func hasApp(dir string) bool {
	info, err := os.Stat(filepath.Join(dir, AppExe))
	return err == nil && !info.IsDir()
}

// Unpack extracts [bundle] (a zip whose entries are the app folder's
// contents) into dir, replacing what is there. The unpacking goes to a
// sibling folder first, so an interrupted run never leaves a half-written
// app behind; on failure the old folder is untouched.
func Unpack(bundle []byte, dir, version string) error {
	zipReader, err := zip.NewReader(bytes.NewReader(bundle), int64(len(bundle)))
	if err != nil {
		return fmt.Errorf("reading the bundle: %w", err)
	}
	tmp := dir + ".unpacking"
	if err := os.RemoveAll(tmp); err != nil {
		return fmt.Errorf("clearing %s: %w", tmp, err)
	}
	if err := extract(zipReader, tmp); err != nil {
		os.RemoveAll(tmp)
		return err
	}
	if err := os.WriteFile(
		filepath.Join(tmp, MarkerFile), []byte(version), 0o600,
	); err != nil {
		os.RemoveAll(tmp)
		return err
	}
	// The old folder may be in use (the app is running): its files stay,
	// and the next run, after it closed, unpacks again.
	if err := os.RemoveAll(dir); err != nil {
		os.RemoveAll(tmp)
		return fmt.Errorf("removing the old app: %w", err)
	}
	if err := os.Rename(tmp, dir); err != nil {
		os.RemoveAll(tmp)
		return fmt.Errorf("moving the new app in: %w", err)
	}
	// The app's files changed under the same paths: the Windows shell is
	// told, so its icon cache does not keep the old icon (shell_windows.go).
	notifyUnpacked()
	return nil
}

// extract writes every file of the bundle into dir. The bundle's entry
// names are the app folder's contents; a path outside it is refused, and
// so is every absolute name.
func extract(zipReader *zip.Reader, dir string) error {
	for _, entry := range zipReader.File {
		name := strings.ReplaceAll(entry.Name, "\\", "/")
		if name == "" || strings.HasPrefix(name, "/") {
			return fmt.Errorf("the bundle has an unusable path: %q", entry.Name)
		}
		if path.Clean(name) != name || strings.HasPrefix(name, "../") ||
			name == ".." {
			return fmt.Errorf("the bundle has a path outside the app: %q", entry.Name)
		}
		target := filepath.Join(dir, filepath.FromSlash(name))
		if entry.FileInfo().IsDir() {
			if err := os.MkdirAll(target, 0o700); err != nil {
				return err
			}
			continue
		}
		if err := os.MkdirAll(filepath.Dir(target), 0o700); err != nil {
			return err
		}
		if err := writeEntry(entry, target); err != nil {
			return fmt.Errorf("unpacking %s: %w", entry.Name, err)
		}
	}
	return nil
}

func writeEntry(entry *zip.File, target string) error {
	from, err := entry.Open()
	if err != nil {
		return err
	}
	mode := os.FileMode(0o755)
	if entry.FileInfo().Mode().IsRegular() {
		mode = entry.FileInfo().Mode()
	}
	to, err := os.OpenFile(target, os.O_CREATE|os.O_TRUNC|os.O_WRONLY, mode)
	if err != nil {
		from.Close()
		return err
	}
	_, copyErr := io.Copy(to, from)
	closeErr := to.Close()
	from.Close()
	if copyErr != nil {
		return copyErr
	}
	return closeErr
}

// ErrNoApp is returned when the app's executable is missing.
var ErrNoApp = errors.New("the app's executable is missing")
