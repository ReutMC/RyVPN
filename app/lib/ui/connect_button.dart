import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';
import 'theme.dart';

/// What the button shows.
enum ConnectState { idle, connecting, connected }

/// The Connect button's styles, as the 32 designs of the "RyVPN Connect
/// Buttons" set: [id] is the design's number (1, the "V2 · Ripple", is the
/// app's own), [name] its name, and [wide]/[tall] its shape.
class ConnectStyle {
  const ConnectStyle(this.id, this.name, {this.wide = false, this.tall = false});

  /// The design's number, 1 to 32.
  final int id;

  /// The design's name, as the set names it.
  final String name;

  /// A wide button (a pill, a bar) instead of a circle.
  final bool wide;

  /// A tall button (a capsule) instead of a circle.
  final bool tall;

  Size get size => wide
      ? const Size(252, 132)
      : tall
      ? const Size(150, 264)
      : const Size(270, 270);
}

/// The 32 styles, in the set's order.
const List<ConnectStyle> connectStyles = [
  ConnectStyle(1, 'V2 Ripple'),
  ConnectStyle(2, 'Ring + Arc'),
  ConnectStyle(3, 'Pill Switch', wide: true),
  ConnectStyle(4, 'Mono Orbit'),
  ConnectStyle(5, 'Glass Orb'),
  ConnectStyle(6, 'Thin Halo'),
  ConnectStyle(7, 'Soft Neumorphic'),
  ConnectStyle(8, 'Liquid Fill'),
  ConnectStyle(9, 'Rounded Tile'),
  ConnectStyle(10, 'Floating Chip', wide: true),
  ConnectStyle(11, 'Split Toggle', wide: true),
  ConnectStyle(12, 'Progress Arc'),
  ConnectStyle(13, 'Power Minimal'),
  ConnectStyle(14, 'Orbit Dot'),
  ConnectStyle(15, 'Radar Sweep'),
  ConnectStyle(16, 'Magnetic Core'),
  ConnectStyle(17, 'Triple Pulse'),
  ConnectStyle(18, 'Hex Portal'),
  ConnectStyle(19, 'Shield Lock'),
  ConnectStyle(20, 'Secure Waveform', wide: true),
  ConnectStyle(21, 'Segmented Dial'),
  ConnectStyle(22, 'Tunnel Rings'),
  ConnectStyle(23, 'Signal Bars', wide: true),
  ConnectStyle(24, 'Sliding Bolt', wide: true),
  ConnectStyle(25, 'Crosshair'),
  ConnectStyle(26, 'Text Only', wide: true),
  ConnectStyle(27, 'Satellite Dot'),
  ConnectStyle(28, 'Morphing Square'),
  ConnectStyle(29, 'Energy Capsule', tall: true),
  ConnectStyle(30, 'Equalizer'),
  ConnectStyle(31, 'Bolt Runner', wide: true),
  ConnectStyle(32, 'Orbit Runner'),
];

/// The labels the text designs of the set show, in the app's language.
class ConnectLabels {
  const ConnectLabels({
    required this.idle,
    required this.connecting,
    required this.connected,
  });

  factory ConnectLabels.of(AppLocalizations l) => ConnectLabels(
    idle: l.connect,
    connecting: l.statusConnecting,
    connected: l.statusConnected,
  );

  final String idle, connecting, connected;

  String of(ConnectState state) => switch (state) {
    ConnectState.idle => idle,
    ConnectState.connecting => connecting,
    ConnectState.connected => connected,
  };
}

const ConnectLabels _enLabels = ConnectLabels(
  idle: 'Connect',
  connecting: 'Connecting…',
  connected: 'Connected',
);

/// The big Connect button, in any of the 32 styles of the set: [style] is
/// a style's number (1 to 32; 1, "V2 · Ripple", when it is left out).
/// Every style draws its own idle, connecting, and connected look, on one
/// canvas; while connecting (and, for the designs that live, once
/// connected) a single clock drives the animation. Pressed, the button
/// shrinks a little; a disabled one keeps its shape but greys its marks.
class ConnectButton extends StatefulWidget {
  const ConnectButton({
    super.key,
    required this.state,
    required this.onPressed,
    this.enabled = true,
    this.style = 1,
    this.labels,
  });

  final ConnectState state;
  final VoidCallback? onPressed;

  /// Whether the button takes presses.
  final bool enabled;

  /// The style's number, 1 to 32 ([connectStyles]).
  final int style;

  /// The text designs' words; the app's language when left out.
  final ConnectLabels? labels;

  @override
  State<ConnectButton> createState() => _ConnectButtonState();
}

class _ConnectButtonState extends State<ConnectButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drive = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2000),
  );

  bool _pressed = false;

  bool get _reduce => MediaQuery.disableAnimationsOf(context);

  /// The styles that also animate once connected (the set's breathing and
  /// orbiting designs); the rest come to rest.
  static const _liveWhenOn = {4, 8, 14, 27, 32};

  @override
  void didUpdateWidget(ConnectButton old) {
    super.didUpdateWidget(old);
    _follow();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _follow();
  }

  void _follow() {
    final animate =
        widget.state == ConnectState.connecting ||
        (widget.state == ConnectState.connected &&
            _liveWhenOn.contains(widget.style));
    if (animate && !_reduce && !_drive.isAnimating) {
      _drive.repeat();
    } else if (!animate && _drive.isAnimating) {
      _drive.stop();
      _drive.value = 0;
    }
  }

  @override
  void dispose() {
    _drive.dispose();
    super.dispose();
  }

  void _tap() {
    if (!widget.enabled) return;
    HapticFeedback.mediumImpact();
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final labels = widget.labels ?? _enLabels;
    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: labels.of(widget.state),
      child: GestureDetector(
        onTap: _tap,
        onTapDown: widget.enabled
            ? (details) => setState(() => _pressed = true)
            : null,
        onTapUp: widget.enabled
            ? (details) => setState(() => _pressed = false)
            : null,
        onTapCancel: widget.enabled
            ? () => setState(() => _pressed = false)
            : null,
        behavior: HitTestBehavior.opaque,
        child: AnimatedScale(
          scale: _pressed ? 0.95 : 1,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          child: SizedBox(
            width: _spec.size.width,
            height: _spec.size.height,
            child: AnimatedBuilder(
              animation: _drive,
              builder: (context, _) => CustomPaint(
                painter: _StylePainter(
                  style: widget.style,
                  state: widget.state,
                  drive: _drive.isAnimating ? _drive.value : 0,
                  animating: _drive.isAnimating,
                  enabled: widget.enabled,
                  dark: Theme.of(context).brightness == Brightness.dark,
                  labels: labels,
                  textDirection: Directionality.of(context),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  ConnectStyle get _spec =>
      connectStyles[(widget.style - 1).clamp(0, connectStyles.length - 1)];
}

/// The bolt of the designs, on its 24-unit canvas.
const List<Offset> _boltPoints = [
  Offset(13, 2),
  Offset(4.5, 13.5),
  Offset(11, 13.5),
  Offset(10, 22),
  Offset(18.5, 10.5),
  Offset(12, 10.5),
];

/// The power sign, on the same 24-unit canvas.
const List<Offset> _powerArc = [
  Offset(7.4, 6.4),
  Offset(12, 2.2),
  Offset(16.6, 6.4),
];
const Offset _powerLineTop = Offset(12, 3.6);
const Offset _powerLineEnd = Offset(12, 11.2);

/// One palette for the painter, from the app's.
class _Pal {
  _Pal(this.dark)
    : surface = RyColors.surface(dark ? Brightness.dark : Brightness.light),
      muted = RyColors.muted(dark ? Brightness.dark : Brightness.light),
      text = RyColors.text(dark ? Brightness.dark : Brightness.light);

  final bool dark;
  final Color surface, muted, text;
  Color get primary => RyColors.primary;
  Color get primaryDeep => RyColors.dark;
  Color get primaryLight => RyColors.light;
  Color get error => RyColors.error;
  Color get glow => RyColors.primary.withValues(alpha: 0.45);
  Color get soft => RyColors.primary.withValues(alpha: 0.13);

  Paint get fillPrimary =>
      Paint()..color = primary..isAntiAlias = true;
  Paint get fillSurface =>
      Paint()..color = surface..isAntiAlias = true;
  Paint get fillWhite =>
      Paint()..color = Colors.white..isAntiAlias = true;
}

/// The connected fill of every design: the set's gradient.
List<Color> get _onGradient => const [RyColors.light, RyColors.primary, RyColors.dark];

class _StylePainter extends CustomPainter {
  _StylePainter({
    required this.style,
    required this.state,
    required this.drive,
    required this.animating,
    required this.enabled,
    required this.dark,
    required this.labels,
    required this.textDirection,
  });

  final int style;
  final ConnectState state;
  final double drive;
  final bool animating;
  final bool enabled;
  final bool dark;
  final ConnectLabels labels;
  final TextDirection textDirection;

  _Pal? _p;

  _Pal get pal => _p!;

  bool get _on => state == ConnectState.connected;
  bool get _connecting => state == ConnectState.connecting;

  @override
  void paint(Canvas canvas, Size size) {
    _p = _Pal(dark);
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.shortestSide / 2 - 50; // a circular button's radius
    switch (style) {
    case 1:
      _s01(canvas, size, c, r);
    case 2:
      _s02(canvas, size, c, r);
    case 3:
      _s03(canvas, size, c);
    case 4:
      _s04(canvas, size, c, r);
    case 5:
      _s05(canvas, size, c, r);
    case 6:
      _s06(canvas, size, c, r);
    case 7:
      _s07(canvas, size, c, r);
    case 8:
      _s08(canvas, size, c, r);
    case 9:
      _s09(canvas, size, c, r);
    case 10:
      _s10(canvas, size, c);
    case 11:
      _s11(canvas, size, c);
    case 12:
      _s12(canvas, size, c, r);
    case 13:
      _s13(canvas, size, c, r);
    case 14:
      _s14(canvas, size, c, r);
    case 15:
      _s15(canvas, size, c, r);
    case 16:
      _s16(canvas, size, c, r);
    case 17:
      _s17(canvas, size, c, r);
    case 18:
      _s18(canvas, size, c, r);
    case 19:
      _s19(canvas, size, c, r);
    case 20:
      _s20(canvas, size, c);
    case 21:
      _s21(canvas, size, c, r);
    case 22:
      _s22(canvas, size, c, r);
    case 23:
      _s23(canvas, size, c);
    case 24:
      _s24(canvas, size, c);
    case 25:
      _s25(canvas, size, c, r);
    case 26:
      _s26(canvas, size, c);
    case 27:
      _s27(canvas, size, c, r);
    case 28:
      _s28(canvas, size, c, r);
    case 29:
      _s29(canvas, size, c);
    case 30:
      _s30(canvas, size, c, r);
    case 31:
      _s31(canvas, size, c);
    case 32:
      _s32(canvas, size, c, r);
    }
  }

  // -- the shared pieces ------------------------------------------------

  /// The bolt, on a 24-unit canvas at rect, stroked or filled.
  void _boltPath(Canvas canvas, Rect rect, Paint paint) {
    final scale = rect.width / 24;
    final path = Path()..moveTo(_boltPoints.first.dx, _boltPoints.first.dy);
    for (final p in _boltPoints.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    path.close();
    canvas.save();
    canvas.translate(rect.left, rect.top);
    canvas.scale(scale);
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  void _bolt(Canvas canvas, Offset center, double size, Color color,
      {bool filled = false, double strokeWidth = 2.2}) {
    final paint = Paint()
      ..color = color
      ..style = filled ? PaintingStyle.fill : PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..strokeWidth = filled ? 0 : strokeWidth * size / 24
      ..isAntiAlias = true;
    _boltPath(
      canvas,
      Rect.fromCenter(center: center, width: size, height: size),
      paint,
    );
  }

  /// The power sign, stroked.
  void _power(Canvas canvas, Offset center, double size, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.6 * size / 24
      ..isAntiAlias = true;
    final scale = size / 24;
    canvas.save();
    canvas.translate(center.dx - size / 2, center.dy - size / 2);
    canvas.scale(scale);
    final arc = Path()..moveTo(_powerArc.first.dx, _powerArc.first.dy);
    for (final p in _powerArc.skip(1)) {
      arc.lineTo(p.dx, p.dy);
    }
    // A rounded cap arc: stroke through the three points with a quadratic.
    final arcPaint = paint..strokeJoin = StrokeJoin.round;
    canvas.drawPath(arc, arcPaint);
    canvas.drawLine(_powerLineTop, _powerLineEnd, paint);
    canvas.restore();
  }

  /// A word, centred, in the design's small capitals.
  void _word(Canvas canvas, Offset at, String text, Color color,
      {double size = 11, double spacing = 1.0}) {
    final tp = TextPainter(
      text: TextSpan(
        text: text.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: size,
          fontWeight: FontWeight.w800,
          letterSpacing: spacing,
        ),
      ),
      textDirection: textDirection,
    )..layout();
    tp.paint(canvas, at - Offset(tp.width / 2, tp.height / 2));
  }

  /// The design's gradient sweep angle, turning once a cycle.
  double get _turn => drive * 2 * math.pi;

  /// One of three phases, for the sets' staggered rings: [i] of 3.
  double _phase(int i, [double apart = 1 / 3]) => (drive + i * apart) % 1.0;

  /// The ease-out growth the set's ripples use.
  double _ease(double t) => 1 - (1 - t) * (1 - t);

  /// A soft shadow like the set's cards throw, under a rounded [radius].
  void _shadow(Canvas canvas, Rect rect, {double blur = 18, double? radius, Color? color}) {
    final paint = Paint()
      ..color = color ?? (dark ? Colors.black54 : Colors.black.withValues(alpha: 0.07))
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius ?? rect.height / 2)),
      paint,
    );
  }

  /// A rounded square with the set's gradient.
  void _gradientTile(Canvas canvas, Rect rect, double radius) {
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: _onGradient,
      ).createShader(rect)
      ..isAntiAlias = true;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius)),
      paint,
    );
  }

  /// The running mascot of designs 31 and 32: the app's mark with eyes
  /// and limbs, centred on [at] by its whole figure, [h] tall, the arms
  /// and legs swinging with [swing] radians, bobbed by [bob].
  void _mascot(Canvas canvas, Offset at, double h,
      {double swing = 0, double bob = 0}) {
    final bodySide = h * 58 / 87; // the body is 58 of the 87 tall
    final bodyRect = Rect.fromCenter(
      center: at + Offset(0, -h * 0.33 + bob),
      width: bodySide,
      height: bodySide,
    );
    final limbPaint = Paint()
      ..color = pal.primaryDeep
      ..strokeWidth = h * 7 / 87
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    // A limb hangs from top, swung by angle from straight down.
    void limb(Offset top, double angle, double length) {
      final dir = Offset(math.sin(angle), math.cos(angle));
      canvas.drawLine(top, top + dir * length, limbPaint);
    }

    final shoulderY = bodyRect.top + bodyRect.height * 0.62;
    final hipY = bodyRect.top + bodyRect.height * 0.97;
    // The arms swing against the legs, as a run goes.
    limb(
      Offset(bodyRect.left + 2, shoulderY),
      -swing,
      h * 0.34,
    );
    limb(Offset(bodyRect.right - 2, shoulderY), swing, h * 0.34);
    final legSwing = -swing;
    limb(Offset(bodyRect.left + 6, hipY), legSwing, h * 0.30);
    limb(Offset(bodyRect.right - 6, hipY), -legSwing, h * 0.30);
    // The body: the gradient tile with a light rim.
    _gradientTile(canvas, bodyRect, bodySide * 18 / 58);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        bodyRect,
        Radius.circular(bodySide * 18 / 58),
      ),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * 2 / 87
        ..isAntiAlias = true,
    );
    // The eyes.
    final eyePaint = Paint()..color = Colors.white..isAntiAlias = true;
    final pupil = Paint()
      ..color = const Color(0xFF075D69)
      ..isAntiAlias = true;
    final eyeY = bodyRect.top + bodyRect.height * 0.20;
    for (final x in [
      bodyRect.left + bodyRect.width * 0.26,
      bodyRect.right - bodyRect.width * 0.26,
    ]) {
      canvas.drawCircle(Offset(x, eyeY), h * 4 / 87, eyePaint);
      canvas.drawCircle(
        Offset(x + h * 0.8 / 87, eyeY + h * 1.2 / 87),
        h * 2 / 87,
        pupil,
      );
    }
    // The bolt on the body.
    _bolt(
      canvas,
      bodyRect.center + Offset(0, bodyRect.height * 0.10),
      bodySide * 0.55,
      Colors.white,
      filled: true,
    );
  }

  // -- the designs -------------------------------------------------------

  /// 01 · V2 Ripple: the app's own. A card-coloured circle with the bolt
  /// outlined in the theme colour; while connecting, three rings ripple
  /// out of it; connected, it fills with the gradient and glows, the bolt
  /// white.
  void _s01(Canvas canvas, Size size, Offset c, double r) {
    final shadow = Paint()
      ..color = _on && enabled
          ? pal.glow
          : Colors.black.withValues(alpha: dark ? 0.30 : 0.06)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, _on ? 30 : 18);
    canvas.drawCircle(c + Offset(0, _on ? 4 : 7), r + (_on ? 4 : 1), shadow);

    if (_connecting) {
      if (!animating) {
        canvas.drawCircle(
          c,
          r * 1.2,
          Paint()
            ..color = pal.primary.withValues(alpha: 0.35)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      } else {
        for (final phase in [0.0, 0.3125, 0.625]) {
          final t = (drive + phase) % 1.0;
          final eased = _ease(t);
          canvas.drawCircle(
            c,
            r * (1 + 0.59 * eased),
            Paint()
              ..color = pal.primary.withValues(alpha: 0.6 * (1 - t))
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2,
          );
        }
      }
    }

    if (_on && enabled) {
      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: _onGradient,
        ).createShader(Rect.fromCircle(center: c, radius: r))
        ..isAntiAlias = true;
      canvas.drawCircle(c, r, paint);
    } else {
      canvas.drawCircle(c, r, pal.fillSurface);
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = pal.muted.withValues(alpha: 0.25)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }

    final color = _on && enabled
        ? Colors.white
        : enabled ? pal.primary : pal.muted;
    _bolt(canvas, c, r * 0.64, color, filled: _on && enabled);
  }

  /// 02 · Ring + Arc: a ring in the theme colour; while connecting an arc
  /// races around a quiet ring; connected, the gradient fills the circle.
  void _s02(Canvas canvas, Size size, Offset c, double r) {
    if (_on && enabled) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = pal.glow
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 16),
      );
      _gradientTile(canvas, Rect.fromCircle(center: c, radius: r), r);
      _bolt(canvas, c, r * 0.6, Colors.white, filled: true);
      return;
    }
    final ring = Paint()
      ..color = enabled ? pal.primary : pal.muted
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..isAntiAlias = true;
    if (_connecting) {
      ring.color = pal.muted.withValues(alpha: 0.35);
      canvas.drawCircle(c, r, ring);
      if (animating) {
        final sweep = 2 * math.pi * 0.28;
        canvas.drawArc(
          Rect.fromCircle(center: c, radius: r),
          _turn,
          sweep,
          false,
          Paint()
            ..color = pal.primary
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..strokeCap = StrokeCap.butt
            ..isAntiAlias = true,
        );
      }
    } else {
      canvas.drawCircle(c, r, ring);
      _bolt(canvas, c, r * 0.6, enabled ? pal.primary : pal.muted);
    }
  }

  /// 03 · Pill Switch: a wide pill whose thumb carries the bolt; the thumb
  /// slides while connecting, lands on the right once connected, the pill
  /// filling with the gradient.
  void _s03(Canvas canvas, Size size, Offset c) {
    const w = 202.0, h = 67.0;
    final rect = Rect.fromCenter(center: c, width: w, height: h);
    final radius = Radius.circular(h / 2);
    _shadow(canvas, rect.inflate(1), blur: 14);
    if (_on && enabled) {
      _gradientTile(canvas, rect, h / 2);
    } else {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, radius),
        Paint()
          ..color = pal.surface
          ..style = PaintingStyle.fill
          ..isAntiAlias = true,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, radius),
        Paint()
          ..color = pal.muted.withValues(alpha: 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
    final travel = w - 14 - 51; // padding to the thumb's right end
    final t = _on ? 1.0 : (_connecting ? 0.5 : 0.0);
    final thumbX = rect.left + 7 + travel * t;
    final thumbRect = Rect.fromLTWH(thumbX, rect.top + 7, 51, 51);
    final thumbColor = _on && enabled
        ? Colors.white.withValues(alpha: 0.25)
        : dark
        ? RyColors.darkBackground
        : RyColors.lightBackground;
    canvas.drawCircle(
      thumbRect.center,
      25.5,
      Paint()
        ..color = thumbColor
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4)
        ..isAntiAlias = true,
    );
    canvas.drawCircle(thumbRect.center, 25.5, pal.fillSurface);
    _bolt(
      canvas,
      thumbRect.center,
      26,
      _on && enabled ? pal.primary : enabled ? pal.primary : pal.muted,
      filled: _on && enabled,
    );
    if (!_on) {
      _word(
        canvas,
        Offset(rect.right - 72, rect.center.dy),
        labels.of(state),
        pal.muted,
        size: 10,
      );
    }
  }

  /// 04 · Mono Orbit: a dashed orbit around the bolt; connecting, it races;
  /// connected, the orbit turns slowly over a soft-filled circle and the
  /// bolt fills.
  void _s04(Canvas canvas, Size size, Offset c, double r) {
    if (_on) {
      canvas.drawCircle(c, r, Paint()..color = pal.soft..isAntiAlias = true);
    }
    final orbit = Paint()
      ..color = _on ? pal.primary : pal.primary.withValues(alpha: enabled ? 0.4 : 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..isAntiAlias = true;
    final spin = _connecting
        ? _turn
        : _on
        ? _turn / 10
        : -math.pi / 8;
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(spin);
    _dashedCircle(canvas, r * 0.87, 24, orbit);
    canvas.restore();
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = pal.muted.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    _bolt(
      canvas,
      c,
      r * 0.62,
      enabled ? (_on ? pal.primary : pal.primary) : pal.muted,
      filled: _on,
    );
  }

  void _dashedCircle(Canvas canvas, double radius, int dashes, Paint paint) {
    final step = 2 * math.pi / dashes;
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: Offset.zero, radius: radius),
        i * step,
        step * 0.55,
        false,
        paint,
      );
    }
  }

  /// 05 · Glass Orb: a glossy circle; a highlight sits high on it, a sweep
  /// runs under its rim while connecting, and the gradient fills it once
  /// connected.
  void _s05(Canvas canvas, Size size, Offset c, double r) {
    if (_connecting && animating) {
      final paint = Paint()
        ..color = pal.primary
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 12)
        ..isAntiAlias = true;
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r - 2),
        _turn,
        1.3,
        false,
        paint..strokeWidth = 6..style = PaintingStyle.stroke,
      );
    }
    if (_on && enabled) {
      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: _onGradient,
        ).createShader(Rect.fromCircle(center: c, radius: r))
        ..isAntiAlias = true;
      canvas.drawCircle(c, r, paint);
    } else {
      canvas.drawCircle(c, r, pal.fillSurface);
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = pal.primary.withValues(alpha: enabled ? 0.42 : 0.2)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
      // The highlight.
      canvas.drawOval(
        Rect.fromCenter(
          center: c + Offset(-r * 0.16, -r * 0.52),
          width: r * 1.2,
          height: r * 0.46,
        ),
        Paint()
          ..color = Colors.white.withValues(alpha: dark ? 0.10 : 0.30)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6)
          ..isAntiAlias = true,
      );
    }
    _bolt(canvas, c, r * 0.6, _on && enabled ? Colors.white : enabled ? pal.primary : pal.muted,
        filled: _on && enabled);
  }

  /// 06 · Thin Halo: a hairline halo; an arc runs it while connecting; it
  /// turns whole and bright once connected, over a soft glow.
  void _s06(Canvas canvas, Size size, Offset c, double r) {
    if (_on) {
      canvas.drawCircle(
        c,
        r,
        Paint()..color = pal.soft..maskFilter = MaskFilter.blur(BlurStyle.normal, 20),
      );
    }
    final halo = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _on ? 2.4 : 1.6
      ..isAntiAlias = true;
    if (_connecting && animating) {
      canvas.drawCircle(
        c,
        r,
        halo..color = pal.muted.withValues(alpha: 0.3),
      );
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        _turn,
        2 * math.pi * 0.35,
        false,
        halo..color = pal.primary..strokeWidth = 2.2,
      );
    } else if (_on) {
      canvas.drawCircle(c, r, halo..color = pal.primary);
    } else {
      canvas.drawCircle(
        c,
        r,
        halo..color = pal.muted.withValues(alpha: enabled ? 0.6 : 0.3),
      );
    }
    _bolt(
      canvas,
      c,
      r * 0.58,
      _on
          ? enabled ? pal.primary : pal.muted
          : enabled ? pal.primary : pal.muted,
      filled: _on,
    );
  }

  /// 07 · Soft Neumorphic: a rounded square lit from one side and shadowed
  /// from the other; connecting, it presses in; connected, it rounds into
  /// the gradient circle.
  void _s07(Canvas canvas, Size size, Offset c, double r) {
    final side = r * 1.18;
    final rect = Rect.fromCenter(center: c, width: side, height: side);
    final radius = _on || _connecting ? side / 2 : side * 0.36;
    // Light and shadow, offset opposite ways.
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect.translate(-6, -6), Radius.circular(radius)),
      Paint()
        ..color = dark ? Colors.white.withValues(alpha: 0.045) : Colors.white.withValues(alpha: 0.8)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 12)
        ..isAntiAlias = true,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect.translate(6, 6), Radius.circular(radius)),
      Paint()
        ..color = dark ? Colors.black.withValues(alpha: 0.4) : const Color(0x22374548)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 12)
        ..isAntiAlias = true,
    );
    if (_on && enabled) {
      _gradientTile(canvas, rect, radius);
      _bolt(canvas, c, r * 0.6, Colors.white, filled: true);
      return;
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius)),
      Paint()
        ..color = pal.surface
        ..isAntiAlias = true,
    );
    if (_connecting) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(radius)),
        Paint()
          ..color = (dark ? Colors.black26 : Colors.white70).withValues(alpha: dark ? 0.25 : 0.7)
          ..maskFilter = MaskFilter.blur(BlurStyle.inner, 9)
          ..isAntiAlias = true,
      );
    }
    _bolt(canvas, c, r * 0.6, enabled ? pal.primary : pal.muted);
  }

  /// 08 · Liquid Fill: the circle fills with the gradient liquid, the
  /// surface turning; connecting it climbs halfway, connected it stands
  /// high, and the bolt goes white as it covers it.
  void _s08(Canvas canvas, Size size, Offset c, double r) {
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(c, r, pal.fillSurface);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = pal.muted.withValues(alpha: 0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    final level = _on
        ? (animating ? 0.96 - 0.02 * (0.5 + 0.5 * math.sin(_turn * 2)) : 0.96)
        : _connecting
        ? 0.55
        : 0.12;
    _liquid(canvas, rect, level, spin: animating ? _turn : 0);
    // The bolt, white where the liquid covers it.
    final covered = level > 0.5;
    _bolt(
      canvas,
      c,
      r * 0.6,
      covered && enabled ? Colors.white : enabled ? pal.primary : pal.muted,
      filled: covered && enabled,
    );
  }

  void _liquid(Canvas canvas, Rect rect, double level, {double spin = 0}) {
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: _onGradient,
      ).createShader(rect)
      ..isAntiAlias = true;
    final surfaceY = rect.bottom - rect.height * level;
    final path = Path()..moveTo(rect.left, rect.bottom);
    path.lineTo(rect.left, surfaceY);
    final across = rect.width;
    const waves = 2;
    for (var i = 0; i <= waves * 2; i++) {
      final x = rect.left + across * i / (waves * 2);
      final y = surfaceY +
          math.sin(spin + i * math.pi) *
              rect.width * 0.045 *
              (1 - level.clamp(0.0, 1.0)) *
              (1 - level.clamp(0.0, 1.0));
      path.lineTo(x, y);
    }
    path.lineTo(rect.right, rect.bottom);
    path.close();
    canvas.save();
    canvas.clipPath(Path()..addOval(rect));
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  /// 09 · Rounded Tile: a square with an inner frame; the frame turns
  /// dashed and runs while connecting; connected, the tile fills with the
  /// gradient and rises.
  void _s09(Canvas canvas, Size size, Offset c, double r) {
    final side = r * 1.15;
    var rect = Rect.fromCenter(center: c, width: side, height: side);
    if (_on && enabled) rect = rect.translate(0, -3);
    _shadow(canvas, rect.inflate(1), blur: _on ? 16 : 12);
    if (_on && enabled) {
      _gradientTile(canvas, rect, side * 0.20);
      _bolt(canvas, rect.center, r * 0.6, Colors.white, filled: true);
      return;
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(side * 0.20)),
      pal.fillSurface,
    );
    final inner = Paint()
      ..color = pal.primary.withValues(alpha: enabled ? 0.32 : 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..isAntiAlias = true;
    final innerRect = RRect.fromRectAndRadius(
      rect.deflate(side * 0.11),
      Radius.circular(side * 0.155),
    );
    if (_connecting && animating) {
      canvas.save();
      canvas.translate(rect.center.dx, rect.center.dy);
      canvas.rotate(_turn);
      canvas.translate(-rect.center.dx, -rect.center.dy);
      canvas.drawRRect(innerRect, inner..strokeWidth = 1.6);
      canvas.restore();
    } else {
      canvas.drawRRect(innerRect, inner);
    }
    _bolt(canvas, rect.center, r * 0.6, enabled ? pal.primary : pal.muted);
  }

  /// 10 · Floating Chip: a pill with the bolt in a badge and the word
  /// beside it; the badge breathes while connecting; the whole chip takes
  /// the gradient once connected.
  void _s10(Canvas canvas, Size size, Offset c) {
    const w = 197.0, h = 72.0;
    final rect = Rect.fromCenter(center: c, width: w, height: h);
    _shadow(canvas, rect.inflate(1), blur: 12);
    if (_on && enabled) {
      _gradientTile(canvas, rect, h / 2);
    } else {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(h / 2)),
        pal.fillSurface,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(h / 2)),
        Paint()
          ..color = pal.muted.withValues(alpha: 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
    var badgeScale = 1.0;
    if (_connecting && animating) {
      badgeScale = 1 + 0.06 * math.sin(_turn * 3);
    }
    final badgeR = 27.0 * badgeScale;
    final badgeC = Offset(rect.left + 8 + badgeR, rect.center.dy);
    canvas.drawCircle(
      badgeC,
      badgeR,
      Paint()
        ..color = _on && enabled
            ? Colors.white.withValues(alpha: 0.22)
            : pal.soft
        ..maskFilter = MaskFilter.blur(
          BlurStyle.normal,
          _connecting ? 16 : 8,
        )
        ..isAntiAlias = true,
    );
    canvas.drawCircle(badgeC, badgeR, pal.fillSurface);
    _bolt(
      canvas,
      badgeC,
      26,
      _on && enabled ? pal.primary : enabled ? pal.primary : pal.muted,
      filled: _on && enabled,
    );
    _word(
      canvas,
      Offset(rect.left + 8 + badgeR + 14 + (w - 8 - 2 * badgeR - 22) / 2 - 8,
          rect.center.dy),
      labels.of(state),
      _on && enabled ? Colors.white : pal.text,
      size: 11,
    );
  }

  /// 11 · Split Toggle: OFF and ON share a bar; the gradient slider rides
  /// across it as the state changes.
  void _s11(Canvas canvas, Size size, Offset c) {
    const w = 202.0, h = 68.0;
    final rect = Rect.fromCenter(center: c, width: w, height: h);
    _shadow(canvas, rect.inflate(1), blur: 12);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(22)),
      pal.fillSurface,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(22)),
      Paint()
        ..color = pal.muted.withValues(alpha: 0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    final t = _on ? 1.0 : (_connecting ? 0.5 : 0.0);
    final half = (w - 10) / 2;
    final slider = Rect.fromLTWH(rect.left + 5 + half * t, rect.top + 5, half,
        rect.height - 10);
    if (_on && enabled) {
      _gradientTile(canvas, slider, 17);
    } else {
      canvas.drawRRect(
        RRect.fromRectAndRadius(slider, const Radius.circular(17)),
        Paint()..color = pal.soft..isAntiAlias = true,
      );
    }
    _word(canvas, Offset(rect.left + 5 + half / 2, rect.center.dy), 'OFF',
        t < 0.5 ? pal.text : pal.muted, size: 12, spacing: 0.8);
    _word(
      canvas,
      Offset(rect.right - 5 - half / 2, rect.center.dy),
      'ON',
      _on && enabled ? Colors.white : pal.muted,
      size: 12,
      spacing: 0.8,
    );
  }

  /// 12 · Progress Arc: a quiet circle with a ring around it that grows
  /// from an arc to the whole while it runs.
  void _s12(Canvas canvas, Size size, Offset c, double r) {
    canvas.drawCircle(c, r, pal.fillSurface);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = pal.muted.withValues(alpha: 0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    final ring = Paint()
      ..color = pal.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..isAntiAlias = true;
    if (_connecting && animating) {
      canvas.drawArc(Rect.fromCircle(center: c, radius: r), _turn, 2.1, false, ring);
    } else if (_on) {
      canvas.drawCircle(c, r, ring);
    } else {
      canvas.drawCircle(
        c,
        r,
        ring
          ..color = pal.muted.withValues(alpha: 0.25)
          ..strokeWidth = 1,
      );
    }
    _bolt(
      canvas,
      c,
      r * 0.6,
      enabled ? pal.primary : pal.muted,
      filled: _on && enabled,
    );
  }

  /// 13 · Power Minimal: the power sign; connecting, it turns; connected,
  /// the gradient circle carries it in white.
  void _s13(Canvas canvas, Size size, Offset c, double r) {
    if (_on && enabled) {
      _gradientTile(canvas, Rect.fromCircle(center: c, radius: r), r);
      _power(canvas, c, r * 0.56, Colors.white);
      return;
    }
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = pal.muted.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    canvas.save();
    if (_connecting && animating) {
      canvas.translate(c.dx, c.dy);
      canvas.rotate(_turn);
      canvas.translate(-c.dx, -c.dy);
    }
    _power(canvas, c, r * 0.56, enabled ? pal.primary : pal.muted);
    canvas.restore();
  }

  /// 14 · Orbit Dot: a glowing dot races a quiet track while connecting
  /// and strolls it once connected.
  void _s14(Canvas canvas, Size size, Offset c, double r) {
    if (_on) {
      canvas.drawCircle(c, r, Paint()..color = pal.soft..isAntiAlias = true);
    }
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = pal.muted.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    final track = Paint()
      ..color = _on ? pal.primary : pal.primary.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..isAntiAlias = true;
    final trackR = r * 0.86;
    canvas.drawCircle(c, trackR, track);
    final angle = _connecting
        ? _turn
        : _on
        ? _turn / 6
        : -math.pi / 3;
    final dot = Offset(c.dx + trackR * math.cos(angle), c.dy + trackR * math.sin(angle));
    canvas.drawCircle(
      dot,
      5,
      Paint()..color = pal.primary.withValues(alpha: 0.5)..maskFilter = MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawCircle(dot, 4.5, pal.fillPrimary);
    _bolt(canvas, c, r * 0.6, enabled ? pal.primary : pal.muted, filled: _on);
  }

  /// 15 · Radar Sweep: a radar of rings; the sweep runs while connecting;
  /// connected, a blip sits lit in the field.
  void _s15(Canvas canvas, Size size, Offset c, double r) {
    final rings = Paint()
      ..color = pal.muted.withValues(alpha: 0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..isAntiAlias = true;
    for (final f in [0.28, 0.55, 0.82]) {
      canvas.drawCircle(c, r * f, rings);
    }
    canvas.drawLine(c - Offset(r, 0), c + Offset(r, 0), rings);
    canvas.drawLine(c - Offset(0, r), c + Offset(0, r), rings);
    if (_connecting && animating) {
      final sweep = Paint()
        ..shader = SweepGradient(
          startAngle: 0,
          endAngle: 2 * math.pi,
          colors: [
            pal.primary.withValues(alpha: 0.55),
            pal.primary.withValues(alpha: 0.0),
          ],
          transform: GradientRotation(_turn),
        ).createShader(Rect.fromCircle(center: c, radius: r))
        ..isAntiAlias = true;
      canvas.drawCircle(c, r, sweep);
    }
    if (_on || _connecting) {
      final blip = c + Offset(r * 0.5, -r * 0.42);
      canvas.drawCircle(
        blip,
        6,
        Paint()..color = pal.primary.withValues(alpha: 0.5)..maskFilter = MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawCircle(blip, 3.5, pal.fillPrimary);
    }
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = _on ? pal.primary : pal.muted.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = _on ? 1.6 : 1,
    );
    _bolt(canvas, c, r * 0.42, enabled ? (_on ? pal.primary : pal.primary) : pal.muted,
        filled: _on);
  }

  /// 16 · Magnetic Core: two arcs of the set's colours race each other in
  /// opposite ways; the core fills once connected.
  void _s16(Canvas canvas, Size size, Offset c, double r) {
    final outer = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    final inner = outer;
    if (_connecting && animating) {
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r * 0.92),
        _turn,
        math.pi * 1.2,
        false,
        outer..color = pal.primary,
      );
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r * 0.62),
        -_turn * 1.4,
        math.pi * 0.8,
        false,
        inner..color = pal.primaryLight.withValues(alpha: 0.7),
      );
    } else {
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r * 0.92),
        -math.pi / 4,
        math.pi * 1.2,
        false,
        outer..color = _on ? pal.primary : pal.muted.withValues(alpha: 0.5),
      );
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r * 0.62),
        math.pi * 0.8,
        math.pi * 0.8,
        false,
        inner..color = pal.primaryLight.withValues(alpha: _on ? 0.9 : 0.4),
      );
    }
    if (_on && enabled) {
      _gradientTile(canvas, Rect.fromCircle(center: c, radius: r * 0.5), r * 0.5);
    } else {
      canvas.drawCircle(c, r * 0.5, Paint()..color = pal.soft..isAntiAlias = true);
    }
    _bolt(
      canvas,
      c,
      r * 0.34,
      _on && enabled ? Colors.white : enabled ? pal.primary : pal.muted,
      filled: _on && enabled,
    );
  }

  /// 17 · Triple Pulse: three rings ripple out, one behind another; the
  /// innermost turns to the gradient once connected.
  void _s17(Canvas canvas, Size size, Offset c, double r) {
    if (_connecting && animating) {
      for (var i = 0; i < 3; i++) {
        final t = _phase(i);
        canvas.drawCircle(
          c,
          r * (0.4 + 0.6 * _ease(t)),
          Paint()
            ..color = pal.primary.withValues(alpha: 0.6 * (1 - t))
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.6,
        );
      }
    }
    if (_on && enabled) {
      _gradientTile(canvas, Rect.fromCircle(center: c, radius: r * 0.42), r * 0.42);
      canvas.drawCircle(
        c,
        r * 0.62,
        Paint()..color = pal.soft.withValues(alpha: 0.6),
      );
      _bolt(canvas, c, r * 0.28, Colors.white, filled: true);
      return;
    }
    canvas.drawCircle(c, r * 0.62, Paint()..color = pal.soft);
    canvas.drawCircle(
      c,
      r * 0.42,
      Paint()
        ..color = pal.primary.withValues(alpha: enabled ? 0.5 : 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );
    _bolt(canvas, c, r * 0.28, enabled ? pal.primary : pal.muted);
  }

  /// 18 · Hex Portal: a hexagon; a light races its edge while connecting;
  /// connected, the whole hexagon fills with the gradient.
  void _s18(Canvas canvas, Size size, Offset c, double r) {
    final hex = _hexPath(c, r);
    if (_on && enabled) {
      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: _onGradient,
        ).createShader(Rect.fromCircle(center: c, radius: r))
        ..isAntiAlias = true;
      canvas.drawPath(hex, paint);
      _bolt(canvas, c, r * 0.55, Colors.white, filled: true);
      return;
    }
    canvas.drawPath(
      hex,
      Paint()
        ..color = pal.surface
        ..isAntiAlias = true,
    );
    if (_connecting && animating) {
      final paint = Paint()
        ..color = pal.primary
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;
      final full = hex.computeMetrics().first;
      final along = full.length * 0.3;
      final start = _turn * full.length % full.length;
      canvas.drawPath(full.extractPath(start, start + along), paint);
    } else {
      canvas.drawPath(
        hex,
        Paint()
          ..color = pal.muted.withValues(alpha: enabled ? 0.6 : 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4,
      );
    }
    _bolt(canvas, c, r * 0.55, enabled ? pal.primary : pal.muted);
  }

  Path _hexPath(Offset c, double r) {
    final path = Path();
    for (var i = 0; i <= 6; i++) {
      final a = -math.pi / 2 + i * math.pi / 3;
      final p = c + Offset(r * math.cos(a), r * math.sin(a));
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();
    return path;
  }

  /// 19 · Shield Lock: the shield; a scanner line runs down it while
  /// connecting; connected, it fills with the theme colour.
  void _s19(Canvas canvas, Size size, Offset c, double r) {
    final shield = _shieldPath(c, r);
    if (_on && enabled) {
      canvas.drawPath(shield, Paint()..color = pal.glow..maskFilter = MaskFilter.blur(BlurStyle.normal, 14));
      canvas.drawPath(shield, Paint()..color = pal.primary..isAntiAlias = true);
      _bolt(canvas, c + Offset(0, r * 0.12), r * 0.55, Colors.white, filled: true);
      return;
    }
    canvas.drawPath(
      shield,
      Paint()
        ..color = pal.surface
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      shield,
      Paint()
        ..color = pal.muted.withValues(alpha: 0.6)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..isAntiAlias = true,
    );
    if (_connecting && animating) {
      final t = (drive * 2) % 1.0;
      final y = c.dy - r * 0.8 + r * 1.6 * t;
      canvas.drawRect(
        Rect.fromCenter(center: Offset(c.dx, y), width: r * 0.9, height: 2.2),
        Paint()
          ..color = pal.primary.withValues(alpha: 0.9)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 2)
          ..isAntiAlias = true,
      );
    }
    _bolt(canvas, c + Offset(0, r * 0.12), r * 0.55, enabled ? pal.primary : pal.muted);
  }

  Path _shieldPath(Offset c, double r) {
    final w = r * 0.86, h = r;
    return Path()
      ..moveTo(c.dx, c.dy - h)
      ..lineTo(c.dx + w, c.dy - h * 0.74)
      ..lineTo(c.dx + w, c.dy - h * 0.14)
      ..quadraticBezierTo(c.dx + w, c.dy + h * 0.62, c.dx, c.dy + h)
      ..quadraticBezierTo(c.dx - w, c.dy + h * 0.62, c.dx - w, c.dy - h * 0.14)
      ..lineTo(c.dx - w, c.dy - h * 0.74)
      ..close();
  }

  /// 20 · Secure Waveform: the bolt between two groups of bars that dance
  /// while it connects and stand tall once connected.
  void _s20(Canvas canvas, Size size, Offset c) {
    const w = 205.0, h = 78.0;
    final rect = Rect.fromCenter(center: c, width: w, height: h);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(24)),
      _on ? (Paint()..color = pal.soft) : pal.fillSurface,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(24)),
      Paint()
        ..color = _on
            ? pal.primary.withValues(alpha: 0.5)
            : pal.muted.withValues(alpha: 0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    final barColor = (_on || _connecting)
        ? pal.primary
        : pal.primary.withValues(alpha: enabled ? 0.4 : 0.2);
    // A group of dancing bars; the ones nearer the bolt are taller.
    void group(double groupLeft) {
      const heights = [14.0, 24.0, 34.0, 26.0, 16.0];
      const barW = 3.0, step = 9.0;
      for (var i = 0; i < heights.length; i++) {
        var level = 0.35;
        if (_connecting && animating) {
          level = 0.3 + 0.7 * (0.5 + 0.5 * math.sin(_turn * 5 + i * 1.1));
        } else if (_on) {
          level = 1.0;
        }
        final bh = heights[i] * level;
        final bar = Rect.fromLTWH(
          groupLeft + i * step,
          rect.center.dy - bh / 2,
          barW,
          bh,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(bar, const Radius.circular(2)),
          Paint()..color = barColor..isAntiAlias = true,
        );
      }
    }

    group(rect.left + 22);
    _bolt(
      canvas,
      rect.center,
      34,
      enabled ? pal.primary : pal.muted,
      filled: _on && enabled,
    );
    group(rect.right - 22 - 4 * 9.0 - 3.0);
  }

  /// 21 · Segmented Dial: a dial of ticks; the lit ticks turn by steps
  /// while connecting and stand whole once connected.
  void _s21(Canvas canvas, Size size, Offset c, double r) {
    if (_on) {
      canvas.drawCircle(c, r, Paint()..color = pal.soft);
    }
    final ticks = 20;
    final step = 2 * math.pi / ticks;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    var lit = 0;
    if (_connecting && animating) {
      lit = (drive * 8).floor() % (ticks + 1);
    } else if (_on) {
      lit = ticks;
    }
    for (var i = 0; i < ticks; i++) {
      final a = -math.pi / 2 + i * step;
      final from = c + Offset(r * 0.9 * math.cos(a), r * 0.9 * math.sin(a));
      final to = c + Offset(r * math.cos(a), r * math.sin(a));
      paint.color = i < lit
          ? pal.primary
          : pal.muted.withValues(alpha: 0.4);
      canvas.drawLine(from, to, paint);
    }
    _bolt(canvas, c, r * 0.6, enabled ? pal.primary : pal.muted, filled: _on);
  }

  /// 22 · Tunnel Rings: rings grow out of a lit centre while connecting;
  /// connected, the centre glows like a tunnel mouth.
  void _s22(Canvas canvas, Size size, Offset c, double r) {
    if (_connecting && animating) {
      for (var i = 0; i < 3; i++) {
        final t = _phase(i);
        final radius = r * (0.3 + 1.25 * _ease(t));
        canvas.drawCircle(
          c,
          radius,
          Paint()
            ..color = pal.primary.withValues(alpha: 0.65 * (1 - t))
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      }
    }
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = _on ? pal.primary : pal.muted.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    if (_on && enabled) {
      final paint = Paint()
        ..shader = RadialGradient(colors: [
          pal.primary,
          pal.soft,
          Colors.transparent,
        ]).createShader(Rect.fromCircle(center: c, radius: r))
        ..isAntiAlias = true;
      canvas.drawCircle(c, r, paint);
      _bolt(canvas, c, r * 0.6, Colors.white, filled: true);
      return;
    }
    _bolt(canvas, c, r * 0.6, enabled ? pal.primary : pal.muted);
  }

  /// 23 · Signal Bars: four bars and the word; the bars climb while
  /// connecting and stand full once connected.
  void _s23(Canvas canvas, Size size, Offset c) {
    const w = 196.0, h = 78.0;
    final rect = Rect.fromCenter(center: c, width: w, height: h);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(20)),
      _on ? (Paint()..color = pal.soft) : pal.fillSurface,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(20)),
      Paint()
        ..color = _on ? pal.primary.withValues(alpha: 0.5) : pal.muted.withValues(alpha: 0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    const heights = [12.0, 21.0, 31.0, 41.0];
    for (var i = 0; i < heights.length; i++) {
      var level = 0.35;
      if (_connecting && animating) {
        level = 0.3 + 0.7 * (0.5 + 0.5 * math.sin(_turn * 5 + i * 1.2));
      } else if (_on) {
        level = 1.0;
      }
      final bh = heights[i] * level;
      final bar = Rect.fromLTWH(
        rect.left + 17 + i * 10,
        rect.bottom - 12 - bh,
        6,
        bh,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(bar, const Radius.circular(3)),
        Paint()
          ..color = (_on || _connecting)
              ? pal.primary
              : pal.muted.withValues(alpha: 0.6)
          ..isAntiAlias = true,
      );
    }
    _word(
      canvas,
      Offset(rect.left + 66 + (rect.width - 66 - 17) / 2, rect.center.dy),
      labels.of(state),
      _on ? pal.text : pal.muted,
      size: 11,
    );
  }

  /// 24 · Sliding Bolt: the word and a thumb that slides and rounds as it
  /// connects, landing on a gradient bar once connected.
  void _s24(Canvas canvas, Size size, Offset c) {
    const w = 210.0, h = 64.0;
    final rect = Rect.fromCenter(center: c, width: w, height: h);
    _shadow(canvas, rect.inflate(1), blur: 12);
    if (_on && enabled) {
      _gradientTile(canvas, rect, 18);
    } else {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(18)),
        pal.fillSurface,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(18)),
        Paint()
          ..color = pal.muted.withValues(alpha: 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
    final travel = w - 12 - 52;
    final t = _on ? 1.0 : (_connecting ? 0.5 : 0.0);
    final thumbRect = Rect.fromLTWH(rect.left + 6 + travel * t, rect.top + 6,
        52, h - 12);
    final radius = _connecting ? 20.0 : 14.0;
    canvas.drawRRect(
      RRect.fromRectAndRadius(thumbRect, Radius.circular(radius)),
      Paint()
        ..color = _on && enabled
            ? Colors.white.withValues(alpha: 0.25)
            : pal.soft
        ..isAntiAlias = true,
    );
    _bolt(
      canvas,
      thumbRect.center,
      26,
      _on && enabled ? pal.primary : enabled ? pal.primary : pal.muted,
      filled: _on && enabled,
    );
    if (!_on) {
      _word(
        canvas,
        Offset(rect.left + 6 + 52 + 16 + (travel - 52 - 20) / 2, rect.center.dy),
        labels.of(state),
        pal.muted,
        size: 10,
      );
    }
  }

  /// 25 · Crosshair: a field of lines; a dashed ring runs while
  /// connecting; the ring closes once connected.
  void _s25(Canvas canvas, Size size, Offset c, double r) {
    final lines = Paint()
      ..color = pal.muted.withValues(alpha: 0.35)
      ..strokeWidth = 1
      ..isAntiAlias = true;
    canvas.drawLine(c - Offset(r, 0), c + Offset(r, 0), lines);
    canvas.drawLine(c - Offset(0, r), c + Offset(0, r), lines);
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..isAntiAlias = true;
    if (_connecting && animating) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(_turn);
      _dashedCircle(canvas, r * 0.5, 18, ring..color = pal.primary);
      canvas.restore();
    } else {
      canvas.drawCircle(
        c,
        r * 0.5,
        ring..color = _on ? pal.primary : pal.primary.withValues(alpha: 0.5),
      );
    }
    if (_on) {
      canvas.drawCircle(
        c,
        r * 0.96,
        Paint()..color = pal.soft.withValues(alpha: 0.5),
      );
    }
    canvas.drawCircle(c, 4, pal.fillPrimary);
    _bolt(canvas, c, r * 0.32, Colors.white, filled: true);
  }

  /// 26 · Text Only: the word over a rule that grows with the connection.
  void _s26(Canvas canvas, Size size, Offset c) {
    final width = 206.0;
    final rule = Rect.fromCenter(center: c, width: width, height: 78);
    _word(
      canvas,
      rule.center - Offset(0, 8),
      labels.of(state),
      _on && enabled ? pal.primary : pal.text,
      size: 18,
      spacing: 2.2,
    );
    final t = _on ? 1.0 : (_connecting && animating ? (drive * 2 % 1.0) * 0.58 : 0.0);
    final lineY = rule.bottom - 24;
    canvas.drawLine(
      Offset(rule.left, lineY),
      Offset(rule.right, lineY),
      Paint()
        ..color = pal.muted.withValues(alpha: 0.4)
        ..strokeWidth = 2
        ..isAntiAlias = true,
    );
    if (t > 0) {
      canvas.drawLine(
        Offset(rule.left, lineY),
        Offset(rule.left + width * t, lineY),
        Paint()
          ..color = pal.primary
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round
          ..isAntiAlias = true,
      );
    }
  }

  /// 27 · Satellite Dot: a tilted orbit with a bright satellite; the core
  /// fills with the gradient once connected.
  void _s27(Canvas canvas, Size size, Offset c, double r) {
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(-math.pi / 9.5);
    final orbit = Paint()
      ..color = _on ? pal.primary.withValues(alpha: 0.8) : pal.muted.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..isAntiAlias = true;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset.zero,
        width: r * 2.1,
        height: r * 1.08,
      ),
      orbit,
    );
    final a = _connecting
        ? _turn
        : _on
        ? _turn / 7
        : -0.6;
    final sat = Offset(
      r * 1.05 * math.cos(a),
      r * 0.54 * math.sin(a),
    );
    canvas.drawCircle(
      sat,
      6,
      Paint()
        ..color = pal.primary.withValues(alpha: 0.5)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 7),
    );
    canvas.drawCircle(sat, 5, pal.fillPrimary);
    canvas.restore();

    final coreR = r * 0.47;
    if (_on && enabled) {
      _gradientTile(canvas, Rect.fromCircle(center: c, radius: coreR), coreR);
    } else {
      canvas.drawCircle(c, coreR, pal.fillSurface);
      canvas.drawCircle(
        c,
        coreR,
        Paint()
          ..color = pal.muted.withValues(alpha: 0.4)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
    _bolt(
      canvas,
      c,
      coreR * 0.85,
      _on && enabled ? Colors.white : enabled ? pal.primary : pal.muted,
      filled: _on && enabled,
    );
  }

  /// 28 · Morphing Square: the outline turns as a blob while connecting;
  /// connected, it rounds into the gradient circle.
  void _s28(Canvas canvas, Size size, Offset c, double r) {
    final morph = _connecting
        ? math.sin(drive * 2 * math.pi * 1.6) * 0.5 + 0.5
        : (_on ? 1.0 : 0.0);
    final spinAngle = _connecting && animating ? _turn : 0.0;
    canvas.save();
    canvas.translate(c.dx, c.dy);
    canvas.rotate(spinAngle);
    final side = r * 1.6;
    final radius = lerpDouble(
      side * 0.18,
      side / 2,
      morph,
    )!;
    final path = Path();
    final corners = [
      Offset(-side / 2, -side / 2),
      Offset(side / 2, -side / 2),
      Offset(side / 2, side / 2),
      Offset(-side / 2, side / 2),
    ];
    path.moveTo(corners[0].dx + radius, corners[0].dy);
    for (var i = 0; i < 4; i++) {
      final next = corners[(i + 1) % 4];
      final cur = corners[i];
      final mid = Offset.lerp(cur, next, 0.5)!;
      final rr = radius * (0.7 + 0.5 * ((i % 2 == 0) ? morph : 1 - morph));
      path.quadraticBezierTo(mid.dx + (i % 2 == 0 ? rr : 0),
          mid.dy + (i % 2 == 1 ? rr : 0), next.dx, next.dy);
    }
    path.close();
    if (_on && enabled) {
      final paint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: _onGradient,
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: r))
        ..isAntiAlias = true;
      canvas.drawPath(path, paint);
    } else {
      canvas.drawPath(path, Paint()..color = pal.soft..isAntiAlias = true);
      canvas.drawPath(
        path,
        Paint()
          ..color = pal.primary
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..isAntiAlias = true,
      );
    }
    canvas.rotate(-spinAngle * 2); // the bolt stays upright
    _bolt(
      canvas,
      Offset.zero,
      r * 0.62,
      _on && enabled ? Colors.white : enabled ? pal.primary : pal.muted,
      filled: _on && enabled,
    );
    canvas.restore();
  }

  /// 29 · Energy Capsule: a tall capsule with the gradient rising in it;
  /// the bolt rides above the level.
  void _s29(Canvas canvas, Size size, Offset c) {
    const w = 82.0, h = 154.0;
    final rect = Rect.fromCenter(center: c, width: w, height: h);
    _shadow(canvas, rect.inflate(1), blur: 14);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(41)),
      pal.fillSurface,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(41)),
      Paint()
        ..color = pal.muted.withValues(alpha: 0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    final level = _on
        ? 0.97
        : _connecting
        ? 0.55
        : 0.13;
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [RyColors.dark, RyColors.primary, RyColors.light],
      ).createShader(rect)
      ..isAntiAlias = true;
    final energy = Rect.fromLTWH(
      rect.left + 5,
      rect.top + 5 + (rect.height - 10) * (1 - level),
      rect.width - 10,
      (rect.height - 10) * level,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(energy, const Radius.circular(36)),
      paint,
    );
    _bolt(
      canvas,
      Offset(c.dx, level > 0.5 ? energy.top + 26 : c.dy - 10),
      26,
      level > 0.5 && enabled ? Colors.white : enabled ? pal.primary : pal.muted,
      filled: level > 0.5 && enabled,
    );
  }

  /// 30 · Equalizer: five bars dancing while connecting, standing whole
  /// once connected, the bolt in the middle bar's place.
  void _s30(Canvas canvas, Size size, Offset c, double r) {
    canvas.drawCircle(c, r, pal.fillSurface);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = _on
            ? pal.primary.withValues(alpha: 0.5)
            : pal.muted.withValues(alpha: 0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    const heights = [50.0, 72.0, 94.0, 72.0, 50.0];
    const barW = 5.0, gap = 5.0;
    final total = heights.length * barW + (heights.length - 1) * gap;
    for (var i = 0; i < heights.length; i++) {
      var level = 0.25;
      if (_connecting && animating) {
        level = 0.25 + 0.75 * (0.5 + 0.5 * math.sin(_turn * 6 + i * 0.9));
      } else if (_on) {
        level = 1.0;
      }
      final bh = heights[i] * level;
      final bar = Rect.fromLTWH(
        c.dx - total / 2 + i * (barW + gap),
        c.dy - bh / 2,
        barW,
        bh,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(bar, const Radius.circular(3)),
        Paint()
          ..color = (_on || _connecting)
              ? pal.primary
              : pal.primary.withValues(alpha: enabled ? 0.4 : 0.2)
          ..isAntiAlias = true,
      );
    }
    if (_on && enabled) {
      final glow = Paint()
        ..color = pal.glow
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 16);
      canvas.drawCircle(c, r, glow);
    }
  }

  /// 31 · Bolt Runner: the mascot runs across a runway while connecting;
  /// connected, it stands at the middle, arms up.
  void _s31(Canvas canvas, Size size, Offset c) {
    const w = 220.0, h = 142.0;
    final rect = Rect.fromCenter(center: c, width: w, height: h);
    // The card.
    if (_on && enabled) {
      final paint = Paint()
        ..shader = RadialGradient(colors: [
          pal.primary.withValues(alpha: 0.28),
          Colors.transparent,
        ]).createShader(rect)
        ..isAntiAlias = true;
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(28)), paint);
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(28)),
      pal.fillSurface,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(28)),
      Paint()
        ..color = _on ? pal.primary : pal.muted.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    // The runway.
    final runwayY = rect.bottom - 24;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(rect.left + 14, runwayY, w - 28, 2),
        const Radius.circular(2),
      ),
      Paint()..color = pal.muted.withValues(alpha: 0.5),
    );
    final mascotH = 74.0;
    if (_connecting) {
      // Running across, the legs and arms swinging.
      final t = animating ? drive % 1.0 : 0.1;
      final x = rect.left - 40 + (w + 80) * t;
      final ground = runwayY - 2;
      final at = Offset(x, ground - mascotH / 2);
      final swing = animating ? math.sin(drive * 2 * math.pi * 7) * 0.7 : 0.5;
      _mascot(canvas, at, mascotH, swing: swing, bob: math.sin(t * 40) * 1.5);
      // The wind behind it.
      for (var i = 0; i < 3; i++) {
        final wy = at.dy - 18 + i * 12;
        final wx = x - 46 + ((t * 3 + i * 0.2) % 0.4) * 40;
        canvas.drawLine(
          Offset(wx, wy),
          Offset(wx - 22, wy),
          Paint()
            ..color = pal.primary.withValues(alpha: 0.5)
            ..strokeWidth = 2.5
            ..strokeCap = StrokeCap.round,
        );
      }
    } else {
      // Standing at the middle: arms up once connected.
      final at = Offset(rect.center.dx, runwayY - 2 - mascotH / 2);
      final swing = _on ? 0.0 : 0.0;
      final bob = _on && animating ? math.sin(_turn * 3) * 6 - 4 : 0.0;
      _mascot(canvas, at, mascotH, swing: swing, bob: bob);
      if (_on && enabled) {
        _word(canvas, Offset(at.dx, rect.top + 18), labels.connected, pal.primary,
            size: 10);
      } else {
        _word(canvas, Offset(at.dx, rect.top + 18), labels.idle, pal.muted, size: 10);
      }
    }
  }

  /// 32 · Orbit Runner: the mascot orbits a planet; the planet fills with
  /// the gradient once connected, and the mascot cheers above it.
  void _s32(Canvas canvas, Size size, Offset c, double r) {
    if (_on) {
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = pal.primary.withValues(alpha: _connecting ? 0.0 : 0.45)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, 22),
      );
    }
    // The orbit path, dashed.
    canvas.drawCircle(
      c,
      r * 0.92,
      Paint()
        ..color = pal.primary.withValues(alpha: 0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
    // The planet.
    final planetR = r * 0.5;
    if (_on && enabled) {
      _gradientTile(canvas, Rect.fromCircle(center: c, radius: planetR), planetR);
      // A slow breathing glow.
      if (animating) {
        final g = 1 + 0.06 * math.sin(_turn * 3);
        canvas.drawCircle(
          c,
          planetR * g,
          Paint()
            ..color = pal.primary.withValues(alpha: 0.35)
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, 10),
        );
      }
      _bolt(canvas, c, planetR * 0.8, Colors.white, filled: true);
    } else {
      canvas.drawCircle(c, planetR, pal.fillSurface);
      canvas.drawCircle(
        c,
        planetR,
        Paint()
          ..color = pal.muted.withValues(alpha: 0.4)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
      _bolt(canvas, c, planetR * 0.8, enabled ? pal.primary : pal.muted);
    }
    // The mascot on its orbit.
    final mascotH = 52.0;
    final a = _connecting && animating ? _turn : -math.pi / 2;
    final orbitR = r * 0.92;
    final at = Offset(
      c.dx + orbitR * math.cos(a),
      c.dy + orbitR * math.sin(a) - mascotH / 2 + 8,
    );
    final swing = _connecting && animating ? math.sin(drive * 2 * math.pi * 8) * 0.7 : 0.0;
    _mascot(canvas, at, mascotH, swing: swing);
    if (_on && enabled) {
      // Cheering: the arms up, drawn again over the planet.
      _word(canvas, c + Offset(0, planetR + 22), labels.connected, pal.primary, size: 10);
    }
  }

  @override
  bool shouldRepaint(_StylePainter old) =>
      old.style != style ||
      old.state != state ||
      old.drive != drive ||
      old.animating != animating ||
      old.enabled != enabled ||
      old.dark != dark;
}
