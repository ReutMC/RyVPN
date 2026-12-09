package service

import (
	"testing"

	"github.com/ReutMC/RyVPN/core/internal/config"
	"github.com/ReutMC/RyVPN/core/internal/proxy"
)

// The connection test takes the apps' way while the TUN mode runs the
// TUN, and the engine's way everywhere else: the mode must be tun and be
// supported, and the TUN must be on, not merely starting or failed.
func TestTheConnectionTestGoesThroughTheTUNWhileItRuns(t *testing.T) {
	d := newTestDaemon(t)
	engine := &proxy.Controller{}
	if d.tunTestActive() {
		t.Fatal("the TUN is not supported here")
	}
	if _, through := d.testOpenerFor(engine, "test"); through {
		t.Fatal("a test does not go through the TUN while the mode is not tun")
	}
	d.TunSupported = true
	if d.tunTestActive() {
		t.Fatal("the mode is still not tun")
	}
	d.mu.Lock()
	d.cfg.SystemProxy.Mode = config.SystemProxyTun
	d.mu.Unlock()
	if d.tunTestActive() {
		t.Fatal("the TUN is not on yet")
	}
	if _, through := d.testOpenerFor(engine, "test"); through {
		t.Fatal("a test does not go through the TUN while it is not on")
	}
	for _, state := range []string{TunStarting, TunError} {
		d.SetTunStatus(TunStatus{State: state})
		if d.tunTestActive() {
			t.Fatalf("the TUN is %s, not on", state)
		}
	}
	d.SetTunStatus(TunStatus{State: TunOn})
	if !d.tunTestActive() {
		t.Fatal("the TUN is on; the test goes through it")
	}
	opener, through := d.testOpenerFor(engine, "test")
	if !through || opener != testOpener(tunTestOpener{}) {
		t.Fatal("the test opener is not the TUN's")
	}
	d.SetTunStatus(TunStatus{State: TunOff})
	opener, through = d.testOpenerFor(engine, "test")
	if through || opener != testOpener(engine) {
		t.Fatal("the test opener is not the engine's")
	}
}
