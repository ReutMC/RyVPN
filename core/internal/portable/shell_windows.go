//go:build windows

package portable

// After Unpack replaced the app in the same folder of the user's profile,
// Windows keeps showing the old icon for the files and shortcuts that
// name them (Explorer's and the taskbar's icon cache is keyed by path):
// a new version's icon appears only once the cache is flushed. Unpack
// tells the shell that things changed, so the new icon shows at once.

import (
	"golang.org/x/sys/windows"

	"github.com/ReutMC/RyVPN/core/internal/logx"
)

// SHChangeNotify's constants: SHCNE_ASSOCCHANGED, the file associations
// (and with them the icons) changed, and SHCNF_FLUSH | SHCNF_FLUSHNOWAIT,
// which asks the shell to refresh its caches at once.
const (
	shcneAssociate   = 0x08000000
	shcnfFlushNowait = 0x1000 | 0x2000
)

var procSHChangeNotify = windows.NewLazySystemDLL("shell32.dll").NewProc("SHChangeNotify")

// notifyUnpacked tells the shell the app's files changed, so their icons
// (the app's own, and the shortcuts to it) are read again.
func notifyUnpacked() {
	if err := procSHChangeNotify.Find(); err != nil {
		return
	}
	procSHChangeNotify.Call(shcneAssociate, shcnfFlushNowait, 0, 0)
	logx.Debug("portable: the shell's icon cache was refreshed")
}
