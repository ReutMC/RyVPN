//go:build !windows

package portable

// Unpack's partner on the other platforms (tests run on Linux): nothing
// to tell, there is no shell that caches by path.

// notifyUnpacked is the Windows build's flush of the shell's icon cache;
// here there is nothing to do.
func notifyUnpacked() {}
