import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'theme.dart';

/// What the button shows.
enum ConnectState { idle, connecting, connected }

/// The big Connect button, after the "V2 · Ripple" design: a card-coloured
/// circle with the bolt outlined in the theme colour; while connecting,
/// three rings ripple out of it; connected, it fills solid and glows, the
/// bolt white. Pressed, it shrinks a little; a disabled button keeps the
/// circle but greys the bolt.
class ConnectButton extends StatefulWidget {
  const ConnectButton({
    super.key,
    required this.state,
    required this.onPressed,
    this.enabled = true,
  });

  final ConnectState state;
  final VoidCallback? onPressed;
  final bool enabled;

  static const double diameter = 170;

  /// The rings reach 1.6 times the circle, so the canvas is a little
  /// larger than the button itself.
  static const double _margin = 50;

  @override
  State<ConnectButton> createState() => _ConnectButtonState();
}

class _ConnectButtonState extends State<ConnectButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ripple = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  bool _pressed = false;

  bool get _reduce => MediaQuery.disableAnimationsOf(context);

  @override
  void didUpdateWidget(ConnectButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    _follow();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _follow();
  }

  void _follow() {
    if (widget.state == ConnectState.connecting &&
        !_reduce &&
        !_ripple.isAnimating) {
      _ripple.repeat();
    } else if (widget.state != ConnectState.connecting && _ripple.isAnimating) {
      _ripple.stop();
      _ripple.value = 0;
    }
  }

  @override
  void dispose() {
    _ripple.dispose();
    super.dispose();
  }

  void _tap() {
    if (!widget.enabled) return;
    HapticFeedback.mediumImpact();
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: switch (widget.state) {
        ConnectState.connected => 'Disconnect',
        ConnectState.connecting => 'Connecting',
        ConnectState.idle => 'Connect',
      },
      child: GestureDetector(
        onTap: _tap,
        onTapDown: widget.enabled
            ? (details) => setState(() => _pressed = true)
            : null,
        onTapUp: widget.enabled
            ? (details) => setState(() => _pressed = false)
            : null,
        onTapCancel: widget.enabled ? () => setState(() => _pressed = false) : null,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: ConnectButton.diameter + ConnectButton._margin * 2,
          height: ConnectButton.diameter + ConnectButton._margin * 2,
          child: AnimatedScale(
            scale: _pressed ? 0.95 : 1,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            child: AnimatedBuilder(
              animation: _ripple,
              builder: (context, _) => CustomPaint(
                painter: _RipplePainter(
                  state: widget.state,
                  ripple: _ripple.value,
                  animating: _ripple.isAnimating,
                  enabled: widget.enabled,
                  dark: dark,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The bolt of the "V2 · Ripple" design, on its 24-unit canvas: outlined
/// while off and connecting, filled white once connected.
const List<Offset> _boltPoints = [
  Offset(13, 2),
  Offset(4.5, 13.5),
  Offset(11, 13.5),
  Offset(10, 22),
  Offset(18.5, 10.5),
  Offset(12, 10.5),
];

class _RipplePainter extends CustomPainter {
  const _RipplePainter({
    required this.state,
    required this.ripple,
    required this.animating,
    required this.enabled,
    required this.dark,
  });

  final ConnectState state;
  final double ripple;
  final bool animating;
  final bool enabled;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = ConnectButton.diameter / 2;
    final surface = RyColors.surface(dark ? Brightness.dark : Brightness.light);
    final muted = RyColors.muted(dark ? Brightness.dark : Brightness.light);
    final on = state == ConnectState.connected;

    // The shadow under the circle: a soft grey one while off and
    // connecting, the glow of the filled one when connected.
    final shadow = Paint()
      ..color = on
          ? RyColors.primary.withValues(alpha: enabled ? 0.45 : 0.2)
          : Colors.black.withValues(alpha: dark ? 0.30 : 0.06)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, on ? 30 : 18);
    canvas.drawCircle(
      center + Offset(0, on ? 4 : 7),
      radius + (on ? 4 : 1),
      shadow,
    );

    if (state == ConnectState.connecting) {
      _rings(canvas, center, radius);
    }

    // The disc.
    if (on && enabled) {
      canvas.drawCircle(center, radius, Paint()..color = RyColors.primary);
    } else {
      canvas.drawCircle(center, radius, Paint()..color = surface);
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = muted.withValues(alpha: 0.25)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }

    _bolt(canvas, center, radius);
  }

  /// Three rings ripple out of the circle, half a second apart: each grows
  /// out of the button's edge and fades as it goes. Without the animation
  /// (reduced motion) one quiet ring stays.
  void _rings(Canvas canvas, Offset center, double radius) {
    if (!animating) {
      canvas.drawCircle(
        center,
        radius * 1.2,
        Paint()
          ..color = RyColors.primary.withValues(alpha: 0.35)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      return;
    }
    // The delays of the three rings: 0, 0.5, and 1 second of the 1.6 s
    // cycle.
    const phases = [0.0, 0.3125, 0.625];
    for (final phase in phases) {
      final t = (ripple + phase) % 1.0;
      final eased = Curves.easeOut.transform(t);
      canvas.drawCircle(
        center,
        radius * (1 + 0.59 * eased),
        Paint()
          ..color = RyColors.primary.withValues(alpha: 0.6 * (1 - t))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  /// The bolt: the app's colour outlined while off and connecting, white
  /// and filled once connected, grey while disabled.
  void _bolt(Canvas canvas, Offset center, double radius) {
    final boltSize = radius * 0.64; // 48 of the 150 px circle, scaled.
    final scale = boltSize / 24;
    final path = Path()..moveTo(_boltPoints.first.dx, _boltPoints.first.dy);
    for (final p in _boltPoints.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    path.close();

    final color = switch (state) {
      ConnectState.connected when enabled => Colors.white,
      ConnectState.idle || ConnectState.connecting =>
        enabled ? RyColors.primary : RyColors.muted(dark ? Brightness.dark : Brightness.light),
      _ => RyColors.muted(dark ? Brightness.dark : Brightness.light),
    };
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.2 * scale
      ..isAntiAlias = true;

    canvas.save();
    canvas.translate(center.dx - boltSize / 2, center.dy - boltSize / 2);
    canvas.scale(scale);
    canvas.drawPath(path, paint);
    if (state == ConnectState.connected && enabled) {
      canvas.drawPath(
        path,
        paint
          ..style = PaintingStyle.fill
          ..strokeWidth = 0,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_RipplePainter old) =>
      old.state != state ||
      old.ripple != ripple ||
      old.animating != animating ||
      old.enabled != enabled ||
      old.dark != dark;
}
