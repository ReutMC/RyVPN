import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'theme.dart';

/// What the button shows.
enum ConnectState { idle, connecting, connected }

/// The big Connect button: a 180 dp circle with a gradient and a soft glow.
/// Idle, a ring breathes slowly; connecting, an arc turns and ripples grow;
/// connected, the circle fills and, once, a burst runs out of it.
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

  static const double diameter = 180;

  @override
  State<ConnectButton> createState() => _ConnectButtonState();
}

class _ConnectButtonState extends State<ConnectButton>
    with TickerProviderStateMixin {
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..repeat(reverse: true);

  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  late final AnimationController _burst = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );

  ConnectState? _shown;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (reduce) {
      _breath.stop();
      _spin.stop();
      _burst.stop();
    } else {
      if (!_breath.isAnimating) _breath.repeat(reverse: true);
      if (widget.state == ConnectState.connecting && !_spin.isAnimating) {
        _spin.repeat();
      }
    }
  }

  @override
  void didUpdateWidget(ConnectButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    final reduce = MediaQuery.disableAnimationsOf(context);
    if (widget.state == ConnectState.connecting) {
      if (!reduce && !_spin.isAnimating) _spin.repeat();
    } else {
      _spin.stop();
      _spin.reset();
    }
    // The burst runs once, when the connection is made.
    if (widget.state == ConnectState.connected && _shown != ConnectState.connected) {
      if (!reduce) _burst.forward(from: 0);
    }
    _shown = widget.state;
  }

  @override
  void dispose() {
    _breath.dispose();
    _spin.dispose();
    _burst.dispose();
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
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: ConnectButton.diameter + 48,
          height: ConnectButton.diameter + 48,
          child: AnimatedBuilder(
            animation: Listenable.merge([_breath, _spin, _burst]),
            builder: (context, _) => CustomPaint(
              painter: _ButtonPainter(
                state: widget.state,
                breath: _breath.value,
                angle: _spin.value * 2 * math.pi,
                burst: _burst.value,
                dark: dark,
                enabled: widget.enabled,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ButtonPainter extends CustomPainter {
  const _ButtonPainter({
    required this.state,
    required this.breath,
    required this.angle,
    required this.burst,
    required this.dark,
    required this.enabled,
  });

  final ConnectState state;
  final double breath;
  final double angle;
  final double burst;
  final bool dark;
  final bool enabled;

  static const _center = Color(0xFF19D3E3);
  static const _edge = Color(0xFF0A8FA3);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = ConnectButton.diameter / 2;

    // The glow behind the circle.
    final glowStrength = switch (state) {
      ConnectState.connected => 0.55,
      ConnectState.connecting => 0.30,
      ConnectState.idle => 0.12 + 0.10 * breath,
    };
    canvas.drawCircle(
      center,
      radius + 26,
      Paint()
        ..color = RyColors.primary.withValues(
          alpha: enabled ? glowStrength : glowStrength * 0.4,
        )
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 26),
    );

    if (state == ConnectState.connecting) {
      _ripples(canvas, center, radius);
    }

    // The disc.
    final rect = Rect.fromCircle(center: center, radius: radius);
    final disc = Paint()
      ..shader = RadialGradient(
        colors: state == ConnectState.idle && !enabled
            ? [Colors.grey.shade600, Colors.grey.shade800]
            : const [_center, _edge],
        stops: const [0.0, 1.0],
      ).createShader(rect);
    canvas.drawCircle(center, radius, disc);

    if (state == ConnectState.connected) {
      // A one-time ring running out of the button.
      if (burst > 0 && burst < 1) {
        canvas.drawCircle(
          center,
          radius + 6 + 46 * Curves.easeOut.transform(burst),
          Paint()
            ..color = RyColors.light.withValues(alpha: 0.5 * (1 - burst))
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    } else if (state == ConnectState.connecting) {
      _arc(canvas, center, radius, angle);
    } else {
      // Idle: the breathing ring.
      final t = 0.5 + 0.5 * breath;
      canvas.drawCircle(
        center,
        radius + 7,
        Paint()
          ..color = RyColors.light.withValues(alpha: enabled ? 0.18 + 0.22 * t : 0.08)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      canvas.drawCircle(
        center,
        radius + 16,
        Paint()
          ..color = RyColors.primary.withValues(alpha: 0.05 + 0.08 * t)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
  }

  void _ripples(Canvas canvas, Offset center, double radius) {
    for (var i = 0; i < 2; i++) {
      final phase = (angle / (2 * math.pi) + i / 2) % 1.0;
      final eased = Curves.easeOutCubic.transform(phase);
      canvas.drawCircle(
        center,
        radius + 4 + 34 * eased,
        Paint()
          ..color = RyColors.light.withValues(alpha: 0.28 * (1 - phase))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }
  }

  void _arc(Canvas canvas, Offset center, double radius, double angle) {
    final rect = Rect.fromCircle(center: center, radius: radius + 7);
    canvas.drawArc(
      rect,
      angle,
      math.pi * 1.15,
      false,
      Paint()
        ..color = RyColors.light.withValues(alpha: 0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawArc(
      rect,
      angle + math.pi,
      math.pi * 0.35,
      false,
      Paint()
        ..color = RyColors.light.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_ButtonPainter old) =>
      old.state != state ||
      old.breath != breath ||
      old.angle != angle ||
      old.burst != burst ||
      old.dark != dark ||
      old.enabled != enabled;
}
