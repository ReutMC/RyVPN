package service

import (
	"fmt"
	"net"
	"time"

	"github.com/ReutMC/RyVPN/core/internal/config"
	"github.com/ReutMC/RyVPN/core/internal/logx"
)

// The end-to-end test of the TUN mode. A connection test through the
// engine alone (the core's own way to Mozilla) says nothing of the
// computer's traffic: the apps' connections go through the TUN adapter,
// the service's TCP/IP stack, and the core's SOCKS5 server back in this
// process. While the TUN runs, the test therefore takes the apps' way:
// the name is resolved by the system's resolver, whose DNS Windows sends
// to the TUN's adapter address (the service answers it with a FakeDNS
// address), and the connection is dialed plain — not bound outside the
// adapter as the core's own are (internal/egress) — so the computer's
// routes send it into the TUN like any app's. A test that passes proves
// the whole chain, from the apps' view; one that fails names the part
// that failed, and the app shows the connection as not confirmed rather
// than a "connected" whose tunnel carries nothing.

// tunTestDialTimeout bounds one connection through the TUN; creating it
// can first wake and connect the engine to Mozilla.
const tunTestDialTimeout = 20 * time.Second

// testOpener is the way of one connection test: the engine's controller
// (proxy.RunConnectionTest's opener) or, in the TUN mode, the TUN.
type testOpener interface {
	OpenTunnel(authority string) (net.Conn, error)
}

// tunTestOpener opens connections the way an app's go: through the
// computer's own resolver and routes, which the TUN holds while it runs.
type tunTestOpener struct{}

// OpenTunnel connects to authority ("host:port") through the TUN.
func (tunTestOpener) OpenTunnel(authority string) (net.Conn, error) {
	d := net.Dialer{Timeout: tunTestDialTimeout}
	conn, err := d.Dial("tcp", authority)
	if err != nil {
		return nil, fmt.Errorf("through the TUN: %w", err)
	}
	return conn, nil
}

// tunTestActive reports whether the TUN runs now, so a connection test
// goes through it.
func (d *Daemon) tunTestActive() bool {
	if !d.TunSupported || d.config().SystemProxy.Mode != config.SystemProxyTun {
		return false
	}
	d.tun.mu.Lock()
	defer d.tun.mu.Unlock()
	return d.tun.status != nil && d.tun.status.State == TunOn
}

// testOpenerFor is the way a connection test goes, and says so in the log
// when it is the tunnel's. controller is the engine's way, for the modes
// the TUN does not carry.
func (d *Daemon) testOpenerFor(controller testOpener, why string) (testOpener, bool) {
	if d.tunTestActive() {
		logx.Debug("connection test through the TUN reason=%s", why)
		return tunTestOpener{}, true
	}
	return controller, false
}

// tunTestOpenerOr is testOpenerFor for a retry's opener: the TUN's while
// the TUN runs, else the engine's.
func (d *Daemon) tunTestOpenerOr(controller testOpener, why string) testOpener {
	opener, _ := d.testOpenerFor(controller, why)
	return opener
}
