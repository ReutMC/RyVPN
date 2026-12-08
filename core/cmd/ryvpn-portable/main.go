//go:generate go run ../../tools/winres -program portable
// Command ryvpn-portable is RyVPN's single-file Windows build: the whole
// app — its interface, its engine, and its tunnel service — travels inside
// this executable. It unpacks into a stable folder of the user's profile,
// runs the app there, pointing it at a data folder of its own that outlives
// versions, and waits for it to end.
package main

import (
	_ "embed"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"

	"github.com/ReutMC/RyVPN/core/internal/portable"
)

//go:embed app.zip
var bundle []byte

// version is the app's version, set at build time (-ldflags -X).
var version = "dev"

func main() {
	code, err := run()
	if err != nil {
		fmt.Fprintln(os.Stderr, "RyVPN:", err)
	}
	os.Exit(code)
}

func run() (int, error) {
	base, err := baseDir()
	if err != nil {
		return 1, err
	}
	appDir := filepath.Join(base, "app")
	if portable.NeedsUnpack(appDir, version) {
		if err := portable.Unpack(bundle, appDir, version); err != nil {
			// An older copy of the app may be running, holding its files;
			// if the app can still start, it runs this once more.
			if !portable.HasApp(appDir) {
				return 1, fmt.Errorf("unpacking the app: %w", err)
			}
			fmt.Fprintln(os.Stderr, "RyVPN:", err)
		}
	}
	exe := filepath.Join(appDir, portable.AppExe)
	if !portable.HasApp(appDir) {
		return 1, portable.ErrNoApp
	}
	// The app's data — the accounts, the settings, the logs — lives in a
	// folder of its own, so unpacking a new version never touches it.
	cmd := exec.Command(exe, "--data-dir="+filepath.Join(base, "user-data"))
	cmd.Stdin, cmd.Stdout, cmd.Stderr = os.Stdin, os.Stdout, os.Stderr
	if err := cmd.Run(); err != nil {
		var exit *exec.ExitError
		if errors.As(err, &exit) {
			return exit.ExitCode(), nil
		}
		return 1, fmt.Errorf("starting the app: %w", err)
	}
	return 0, nil
}

// baseDir is where the portable app lives: the user's profile, on Windows
// %LOCALAPPDATA%\RyVPN\portable (the app's own copy installs beside
// Programs, apart from this one).
func baseDir() (string, error) {
	cache, err := os.UserCacheDir()
	if err != nil {
		return "", err
	}
	return filepath.Join(cache, "RyVPN", "portable"), nil
}
