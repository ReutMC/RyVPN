import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'mark.dart';
import 'theme.dart';

/// What the button shows.
enum ConnectState { idle, connecting, connected }

/// The big RyVPN Connect button.
///
/// This is the V2 Ripple style from the design pack:
/// - idle: a clean white/dark circular button with a thin border and a
///   turquoise bolt;
/// - connecting: three turquoise ripple rings grow outward from the button;
/// - connected: the circle becomes solid turquoise with a soft glow and a
///   white bolt.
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
  late final AnimationController _ripples = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1700),
  );

  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  )..repeat(reverse: true);

  late final AnimationController _press = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 140),
    reverseDuration: const Duration(milliseconds: 170),
    lowerBound: 0,
    upperBound: 1,
  );

  @override
  void initState() {
    super.initState();
    _syncAnimations();
  }

  @override
  void didUpdateWidget(covariant ConnectButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state != widget.state) {
      _syncAnimations();
      if (widget.state == ConnectState.connected) {
        HapticFeedback.lightImpact();
      }
    }
  }

  void _syncAnimations() {
    if (widget.state == ConnectState.connecting) {
      if (!_ripples.isAnimating) _ripples.repeat();
    } else {
      _ripples.stop();
      _ripples.value = 0;
    }
  }

  @override
  void dispose() {
    _ripples.dispose();
    _breath.dispose();
    _press.dispose();
    super.dispose();
  }

  void _tapDown(TapDownDetails _) {
    if (_canTap) _press.forward();
  }

  void _tapCancel() => _press.reverse();

  void _tapUp(TapUpDetails _) {
    if (!_canTap) return;
    _press.reverse();
    HapticFeedback.selectionClick();
    widget.onPressed?.call();
  }

  bool get _canTap => widget.enabled && widget.onPressed != null;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final dark = brightness == Brightness.dark;
    final surface = RyColors.surface(brightness);
    final text = RyColors.text(brightness);
    final muted = RyColors.muted(brightness);
    final primary = Theme.of(context).colorScheme.primary;
    final connected = widget.state == ConnectState.connected;
    final connecting = widget.state == ConnectState.connecting;

    return Semantics(
      button: true,
      enabled: _canTap,
      label: switch (widget.state) {
        ConnectState.idle => 'Connect',
        ConnectState.connecting => 'Connecting',
        ConnectState.connected => 'Disconnect',
      },
      child: AnimatedBuilder(
        animation: Listenable.merge([_ripples, _breath, _press]),
        builder: (context, _) {
          final pressedScale = 1 - (_press.value * 0.045);
          final breath = Curves.easeInOut.transform(_breath.value);
          final connectedGlow = connected ? 0.42 + breath * 0.22 : 0.0;
          final idleShadow = dark ? 0.08 : 0.12;

          return SizedBox(
            width: ConnectButton.diameter + 58,
            height: ConnectButton.diameter + 58,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                if (connecting)
                  CustomPaint(
                    size: const Size(
                      ConnectButton.diameter + 58,
                      ConnectButton.diameter + 58,
                    ),
                    painter: _RipplePainter(
                      progress: _ripples.value,
                      color: primary,
                      baseRadius: ConnectButton.diameter / 2,
                    ),
                  ),
                Transform.scale(
                  scale: pressedScale,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: _tapDown,
                    onTapCancel: _tapCancel,
                    onTapUp: _tapUp,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 360),
                      curve: Curves.easeOutCubic,
                      width: ConnectButton.diameter,
                      height: ConnectButton.diameter,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: connected ? primary : surface,
                        gradient: connected
                            ? const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [Color(0xFF1DE9D6), Color(0xFF0FB9B1)],
                              )
                            : null,
                        border: Border.all(
                          color: connected
                              ? Colors.transparent
                              : connecting
                                  ? primary.withValues(alpha: 0.58)
                                  : muted.withValues(alpha: dark ? 0.28 : 0.22),
                          width: connecting ? 1.6 : 1.1,
                        ),
                        boxShadow: [
                          if (connected)
                            BoxShadow(
                              color: primary.withValues(alpha: connectedGlow),
                              blurRadius: 42 + breath * 18,
                              spreadRadius: 1 + breath * 2,
                              offset: const Offset(0, 16),
                            )
                          else
                            BoxShadow(
                              color: Colors.black.withValues(alpha: idleShadow),
                              blurRadius: dark ? 26 : 30,
                              spreadRadius: -18,
                              offset: const Offset(0, 20),
                            ),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (connecting)
                            Positioned.fill(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      primary.withValues(alpha: 0.15),
                                      primary.withValues(alpha: 0.03),
                                      Colors.transparent,
                                    ],
                                    stops: const [0.0, 0.58, 1.0],
                                  ),
                                ),
                              ),
                            ),
                          if (connected)
                            Positioned.fill(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    center: const Alignment(-0.32, -0.46),
                                    radius: 0.82,
                                    colors: [
                                      Colors.white.withValues(alpha: 0.23),
                                      Colors.white.withValues(alpha: 0.00),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          AnimatedScale(
                            scale: connecting ? 0.96 + math.sin(_ripples.value * math.pi * 2) * 0.025 : 1,
                            duration: const Duration(milliseconds: 160),
                            child: BoltMark(
                              size: 72,
                              color: connected ? Colors.white : primary,
                            ),
                          ),
                          if (connecting)
                            Positioned(
                              bottom: 38,
                              child: SizedBox(
                                width: 34,
                                height: 3,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(999),
                                  child: LinearProgressIndicator(
                                    value: null,
                                    minHeight: 3,
                                    backgroundColor: primary.withValues(alpha: 0.13),
                                    color: primary,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (!_canTap)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: text.withValues(alpha: 0.035),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _RipplePainter extends CustomPainter {
  const _RipplePainter({
    required this.progress,
    required this.color,
    required this.baseRadius,
  });

  final double progress;
  final Color color;
  final double baseRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.1
      ..isAntiAlias = true;

    for (var i = 0; i < 3; i++) {
      final phase = (progress + i / 3) % 1.0;
      final eased = Curves.easeOutCubic.transform(phase);
      final radius = baseRadius + eased * 28;
      final opacity = (1 - eased).clamp(0.0, 1.0) * 0.52;
      paint.color = color.withValues(alpha: opacity);
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _RipplePainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.color != color ||
      oldDelegate.baseRadius != baseRadius;
}
