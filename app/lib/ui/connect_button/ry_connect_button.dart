import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// What the button shows: off, connecting, or on.
enum RyConnectState {
  off,
  connecting,
  on,
}

/// The 32 designs of the "RyVPN Connect Buttons" set, in the set's
/// order; `ripple` ("V2 Ripple") is the app's own and the default.
enum RyConnectButtonStyle {
  ripple,
  ringArc,
  pillSwitch,
  monoOrbit,
  glassOrb,
  thinHalo,
  softNeumorphic,
  liquidFill,
  roundedTile,
  floatingChip,
  splitToggle,
  progressArc,
  powerMinimal,
  orbitDot,
  radarSweep,
  magneticCore,
  triplePulse,
  hexPortal,
  shieldLock,
  secureWaveform,
  segmentedDial,
  tunnelRings,
  signalBars,
  slidingBolt,
  crosshair,
  textOnly,
  satelliteDot,
  morphingSquare,
  energyCapsule,
  equalizer,
  boltRunner,
  orbitRunner,
}

/// The designs' names (in Persian for `fa`), the shapes they ask for,
/// and the storage round-trip: [fromStorage] falls back to `ripple`.
extension RyConnectButtonStyleX on RyConnectButtonStyle {
  String get storageValue => name;

  String label({required bool fa}) {
    switch (this) {
      case RyConnectButtonStyle.ripple:
        return fa ? 'موجی' : 'V2 Ripple';
      case RyConnectButtonStyle.ringArc:
        return fa ? 'حلقه و کمان' : 'Ring + Arc';
      case RyConnectButtonStyle.pillSwitch:
        return fa ? 'کلید کشویی' : 'Pill Switch';
      case RyConnectButtonStyle.monoOrbit:
        return fa ? 'مدار مینیمال' : 'Mono Orbit';
      case RyConnectButtonStyle.glassOrb:
        return fa ? 'گوی شیشه‌ای' : 'Glass Orb';
      case RyConnectButtonStyle.thinHalo:
        return fa ? 'هاله باریک' : 'Thin Halo';
      case RyConnectButtonStyle.softNeumorphic:
        return fa ? 'نئومورفیک نرم' : 'Soft Neumorphic';
      case RyConnectButtonStyle.liquidFill:
        return fa ? 'پر شدن مایع' : 'Liquid Fill';
      case RyConnectButtonStyle.roundedTile:
        return fa ? 'کاشی گرد' : 'Rounded Tile';
      case RyConnectButtonStyle.floatingChip:
        return fa ? 'چیپ شناور' : 'Floating Chip';
      case RyConnectButtonStyle.splitToggle:
        return fa ? 'دو حالته' : 'Split Toggle';
      case RyConnectButtonStyle.progressArc:
        return fa ? 'کمان پیشرفت' : 'Progress Arc';
      case RyConnectButtonStyle.powerMinimal:
        return fa ? 'پاور مینیمال' : 'Power Minimal';
      case RyConnectButtonStyle.orbitDot:
        return fa ? 'نقطه مداری' : 'Orbit Dot';
      case RyConnectButtonStyle.radarSweep:
        return fa ? 'رادار' : 'Radar Sweep';
      case RyConnectButtonStyle.magneticCore:
        return fa ? 'هسته مغناطیسی' : 'Magnetic Core';
      case RyConnectButtonStyle.triplePulse:
        return fa ? 'پالس سه‌لایه' : 'Triple Pulse';
      case RyConnectButtonStyle.hexPortal:
        return fa ? 'درگاه شش‌ضلعی' : 'Hex Portal';
      case RyConnectButtonStyle.shieldLock:
        return fa ? 'سپر امنیتی' : 'Shield Lock';
      case RyConnectButtonStyle.secureWaveform:
        return fa ? 'موج امن' : 'Secure Waveform';
      case RyConnectButtonStyle.segmentedDial:
        return fa ? 'دایره قطعه‌ای' : 'Segmented Dial';
      case RyConnectButtonStyle.tunnelRings:
        return fa ? 'حلقه‌های تونل' : 'Tunnel Rings';
      case RyConnectButtonStyle.signalBars:
        return fa ? 'نوار سیگنال' : 'Signal Bars';
      case RyConnectButtonStyle.slidingBolt:
        return fa ? 'صاعقه کشویی' : 'Sliding Bolt';
      case RyConnectButtonStyle.crosshair:
        return fa ? 'نشانه‌گیر' : 'Crosshair';
      case RyConnectButtonStyle.textOnly:
        return fa ? 'فقط متن' : 'Text Only';
      case RyConnectButtonStyle.satelliteDot:
        return fa ? 'ماهواره' : 'Satellite Dot';
      case RyConnectButtonStyle.morphingSquare:
        return fa ? 'مربع متحرک' : 'Morphing Square';
      case RyConnectButtonStyle.energyCapsule:
        return fa ? 'کپسول انرژی' : 'Energy Capsule';
      case RyConnectButtonStyle.equalizer:
        return fa ? 'اکولایزر' : 'Equalizer';
      case RyConnectButtonStyle.boltRunner:
        return fa ? 'کاراکتر دونده' : 'Bolt Runner';
      case RyConnectButtonStyle.orbitRunner:
        return fa ? 'کاراکتر مداری' : 'Orbit Runner';
    }
  }

  bool get isWide {
    return this == RyConnectButtonStyle.pillSwitch ||
        this == RyConnectButtonStyle.floatingChip ||
        this == RyConnectButtonStyle.splitToggle ||
        this == RyConnectButtonStyle.secureWaveform ||
        this == RyConnectButtonStyle.signalBars ||
        this == RyConnectButtonStyle.slidingBolt ||
        this == RyConnectButtonStyle.textOnly ||
        this == RyConnectButtonStyle.boltRunner;
  }

  bool get isCharacter {
    return this == RyConnectButtonStyle.boltRunner ||
        this == RyConnectButtonStyle.orbitRunner;
  }

  static RyConnectButtonStyle fromStorage(String? value) {
    if (value == null || value.isEmpty) return RyConnectButtonStyle.ripple;
    return RyConnectButtonStyle.values.firstWhere(
      (style) => style.storageValue == value,
      orElse: () => RyConnectButtonStyle.ripple,
    );
  }
}

/// The set's palette for both themes, and its turquoise gradient.
class RyButtonColors {
  final Color a;
  final Color a1;
  final Color a2;
  final Color a3;
  final Color bg;
  final Color surface;
  final Color text;
  final Color muted;
  final Color line;
  final Color soft;
  final Color glow;

  const RyButtonColors({
    required this.a,
    required this.a1,
    required this.a2,
    required this.a3,
    required this.bg,
    required this.surface,
    required this.text,
    required this.muted,
    required this.line,
    required this.soft,
    required this.glow,
  });

  factory RyButtonColors.of(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    if (dark) {
      return const RyButtonColors(
        a: Color(0xFF1DD3C0),
        a1: Color(0xFF1DE9D6),
        a2: Color(0xFF0FA9B8),
        a3: Color(0xFF087E8B),
        bg: Color(0xFF08111F),
        surface: Color(0xFF111C2E),
        text: Color(0xFFF3F8FA),
        muted: Color(0xFF8E9CAF),
        line: Color(0xFF243349),
        soft: Color(0x1A1DD3C0),
        glow: Color(0x731DE9D6),
      );
    }

    return const RyButtonColors(
      a: Color(0xFF1DD3C0),
      a1: Color(0xFF1DE9D6),
      a2: Color(0xFF0FA9B8),
      a3: Color(0xFF087E8B),
      bg: Color(0xFFF4FBFB),
      surface: Color(0xFFFFFFFF),
      text: Color(0xFF0B1728),
      muted: Color(0xFF718096),
      line: Color(0xFFDCEAEA),
      soft: Color(0x221DD3C0),
      glow: Color(0x661DD3C0),
    );
  }

  LinearGradient get gradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [a1, a2],
      );
}

/// The words the text designs of the set show, in the app's language.
class RyConnectLabels {
  const RyConnectLabels({
    required this.off,
    required this.connecting,
    required this.on,
  });

  factory RyConnectLabels.of(AppLocalizations l) => RyConnectLabels(
    off: l.connect,
    connecting: l.statusConnecting,
    on: l.statusConnected,
  );

  final String off, connecting, on;

  String of(RyConnectState state) => switch (state) {
    RyConnectState.off => off,
    RyConnectState.connecting => connecting,
    RyConnectState.on => on,
  };
}

/// The big Connect button, in any of the 32 styles of the set: every
/// style draws its own off, connecting, and on look. The button only
/// paints; [onTap] does the connecting.
class RyConnectButton extends StatefulWidget {
  final RyConnectButtonStyle style;
  final RyConnectState state;
  final VoidCallback onTap;
  final double size;
  final bool compactPreview;
  final String? textLabel;

  /// The words the text designs show, in the app's language; the set's
  /// own English words when left out.
  final RyConnectLabels? labels;

  /// Whether the button takes presses; a disabled one keeps its shape
  /// but greys out.
  final bool enabled;

  const RyConnectButton({
    super.key,
    required this.style,
    required this.state,
    required this.onTap,
    this.size = 150,
    this.compactPreview = false,
    this.textLabel,
    this.labels,
    this.enabled = true,
  });

  @override
  State<RyConnectButton> createState() => _RyConnectButtonState();
}

class _RyConnectButtonState extends State<RyConnectButton>
    with TickerProviderStateMixin {
  late final AnimationController spin;
  late final AnimationController slowSpin;
  late final AnimationController pulse;
  late final AnimationController runner;
  late final AnimationController step;
  late final AnimationController jump;

  @override
  void initState() {
    super.initState();

    spin = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );

    slowSpin = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5200),
    );

    pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1550),
    );

    runner = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1450),
    );

    step = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );

    jump = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    );
  }

  @override
  void didUpdateWidget(covariant RyConnectButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.state == RyConnectState.on &&
        oldWidget.state != RyConnectState.on &&
        widget.style.isCharacter &&
        !_reduceMotion) {
      jump.forward(from: 0);
    }
    _followMotion();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _followMotion();
  }

  /// The styles that keep moving once connected: the breathing and the
  /// orbiting designs; the rest come to rest.
  static const _liveWhenOn = {
    RyConnectButtonStyle.monoOrbit,
    RyConnectButtonStyle.orbitDot,
    RyConnectButtonStyle.satelliteDot,
    RyConnectButtonStyle.orbitRunner,
  };

  bool get _reduceMotion => MediaQuery.disableAnimationsOf(context);

  /// Runs only the clocks the current design and state need, so a grid
  /// of previews stays light and an idle button costs nothing. Under
  /// "remove animations" every design rests at its first frame.
  void _followMotion() {
    final busy = isConnecting && !_reduceMotion;
    final live = isOn && _liveWhenOn.contains(widget.style) && !_reduceMotion;
    _setClock(spin, busy);
    _setClock(pulse, busy);
    _setClock(runner, busy);
    _setClock(step, busy, reverse: true);
    _setClock(slowSpin, live);
  }

  void _setClock(AnimationController clock, bool on, {bool reverse = false}) {
    if (on && !clock.isAnimating) {
      clock.repeat(reverse: reverse);
    } else if (!on && clock.isAnimating) {
      clock
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    spin.dispose();
    slowSpin.dispose();
    pulse.dispose();
    runner.dispose();
    step.dispose();
    jump.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = RyButtonColors.of(context);

    return Semantics(
      button: true,
      enabled: widget.enabled,
      label: _semanticLabel(context),
      child: GestureDetector(
        onTap: widget.enabled
            ? () {
                HapticFeedback.lightImpact();
                widget.onTap();
              }
            : null,
        child: AnimatedOpacity(
          opacity: widget.enabled ? 1 : 0.55,
          duration: const Duration(milliseconds: 200),
          child: AnimatedScale(
            scale: widget.compactPreview ? 0.78 : 1,
            duration: const Duration(milliseconds: 180),
            child: _buildByStyle(c),
          ),
        ),
      ),
    );
  }

  String _semanticLabel(BuildContext context) {
    final labels = widget.labels;
    if (labels != null) return labels.of(widget.state);
    switch (widget.state) {
      case RyConnectState.off:
        return 'Connect';
      case RyConnectState.connecting:
        return 'Connecting';
      case RyConnectState.on:
        return 'Disconnect';
    }
  }

  Widget _buildByStyle(RyButtonColors c) {
    switch (widget.style) {
      case RyConnectButtonStyle.ripple:
        return _ripple(c);
      case RyConnectButtonStyle.ringArc:
        return _arc(c, ring: true);
      case RyConnectButtonStyle.pillSwitch:
        return _pill(c);
      case RyConnectButtonStyle.monoOrbit:
        return _orbitDashed(c);
      case RyConnectButtonStyle.glassOrb:
        return _glass(c);
      case RyConnectButtonStyle.thinHalo:
        return _thinHalo(c);
      case RyConnectButtonStyle.softNeumorphic:
        return _neumorphic(c);
      case RyConnectButtonStyle.liquidFill:
        return _liquid(c);
      case RyConnectButtonStyle.roundedTile:
        return _tile(c);
      case RyConnectButtonStyle.floatingChip:
        return _floatingChip(c);
      case RyConnectButtonStyle.splitToggle:
        return _splitToggle(c);
      case RyConnectButtonStyle.progressArc:
        return _progressArc(c);
      case RyConnectButtonStyle.powerMinimal:
        return _power(c);
      case RyConnectButtonStyle.orbitDot:
        return _orbitDot(c);
      case RyConnectButtonStyle.radarSweep:
        return _radar(c);
      case RyConnectButtonStyle.magneticCore:
        return _magnetic(c);
      case RyConnectButtonStyle.triplePulse:
        return _triplePulse(c);
      case RyConnectButtonStyle.hexPortal:
        return _hex(c);
      case RyConnectButtonStyle.shieldLock:
        return _shield(c);
      case RyConnectButtonStyle.secureWaveform:
        return _waveform(c);
      case RyConnectButtonStyle.segmentedDial:
        return _segmentedDial(c);
      case RyConnectButtonStyle.tunnelRings:
        return _tunnel(c);
      case RyConnectButtonStyle.signalBars:
        return _signalBars(c);
      case RyConnectButtonStyle.slidingBolt:
        return _slidingBolt(c);
      case RyConnectButtonStyle.crosshair:
        return _crosshair(c);
      case RyConnectButtonStyle.textOnly:
        return _textOnly(c);
      case RyConnectButtonStyle.satelliteDot:
        return _satellite(c);
      case RyConnectButtonStyle.morphingSquare:
        return _morphingSquare(c);
      case RyConnectButtonStyle.energyCapsule:
        return _energy(c);
      case RyConnectButtonStyle.equalizer:
        return _equalizer(c);
      case RyConnectButtonStyle.boltRunner:
        return _boltRunner(c);
      case RyConnectButtonStyle.orbitRunner:
        return _orbitRunner(c);
    }
  }

  bool get isOn => widget.state == RyConnectState.on;
  bool get isConnecting => widget.state == RyConnectState.connecting;

  Widget _bolt(RyButtonColors c, {double size = 42, Color? color, bool filled = false}) {
    final boltColor = color ?? (isOn ? Colors.white : c.a);
    return CustomPaint(
      size: Size(size, size),
      painter: _BoltPainter(
        color: boltColor,
        filled: filled || isOn,
      ),
    );
  }

  Widget _baseCircle(
    RyButtonColors c, {
    required Widget child,
    bool glow = false,
    Border? border,
    Gradient? gradient,
    Color? color,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: gradient,
        color: gradient == null ? (color ?? c.surface) : null,
        border: border,
        boxShadow: glow ? [BoxShadow(color: c.glow, blurRadius: 38, spreadRadius: 2)] : null,
      ),
      child: Center(child: child),
    );
  }

  Widget _ripple(RyButtonColors c) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (isConnecting)
            for (int i = 0; i < 3; i++)
              AnimatedBuilder(
                animation: pulse,
                builder: (_, _) {
                  final t = (pulse.value + i / 3) % 1;
                  return Transform.scale(
                    scale: .82 + t * .96,
                    child: Opacity(
                      opacity: (1 - t) * .58,
                      child: Container(
                        width: widget.size,
                        height: widget.size,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: c.a, width: 2),
                        ),
                      ),
                    ),
                  );
                },
              ),
          _baseCircle(
            c,
            gradient: isOn ? c.gradient : null,
            border: isOn ? null : Border.all(color: c.line),
            glow: isOn,
            child: _bolt(c, filled: isOn),
          ),
        ],
      ),
    );
  }

  Widget _arc(RyButtonColors c, {bool ring = false}) {
    return AnimatedBuilder(
      animation: spin,
      builder: (_, _) {
        return CustomPaint(
          painter: _ArcPainter(
            c: c,
            progress: isOn ? 1 : (isConnecting ? .32 : 0),
            rotation: isConnecting ? spin.value * math.pi * 2 : 0,
            fill: isOn,
            ringBase: ring,
          ),
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Center(child: _bolt(c, filled: isOn)),
          ),
        );
      },
    );
  }

  Widget _pill(RyButtonColors c) {
    final alignment = isOn
        ? Alignment.centerRight
        : isConnecting
            ? Alignment.center
            : Alignment.centerLeft;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      width: 202,
      height: 67,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: isOn ? c.gradient : null,
        color: isOn ? null : c.surface,
        border: isOn ? null : Border.all(color: c.line),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // While connecting the knob rests in the middle, over the
          // word, so the word steps aside until the knob moves on.
          AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: isConnecting ? 0 : 1,
            child: Text(
              _buttonText(),
              style: TextStyle(
                color: isOn ? Colors.white : c.muted,
                fontSize: 11,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.1,
              ),
            ),
          ),
          AnimatedAlign(
            duration: const Duration(milliseconds: 480),
            curve: Curves.easeOutCubic,
            alignment: alignment,
            child: Container(
              width: 51,
              height: 51,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isOn ? Colors.white.withValues(alpha: .2) : c.bg,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .12), blurRadius: 12)],
              ),
              child: Center(child: _bolt(c, size: 25, filled: isOn)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _orbitDashed(RyButtonColors c) {
    return AnimatedBuilder(
      animation: isConnecting ? spin : slowSpin,
      builder: (_, _) {
        return CustomPaint(
          painter: _DashedOrbitPainter(
            c: c,
            rotation: (isConnecting || isOn) ? (isConnecting ? spin.value : slowSpin.value) * math.pi * 2 : 0,
            active: isConnecting || isOn,
          ),
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Center(child: _bolt(c, color: isOn ? c.a : c.a, filled: isOn)),
          ),
        );
      },
    );
  }

  Widget _glass(RyButtonColors c) {
    return AnimatedBuilder(
      animation: spin,
      builder: (_, _) {
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: isOn
                ? c.gradient
                : LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withValues(alpha: .55),
                      c.a.withValues(alpha: .07),
                    ],
                  ),
            border: Border.all(color: c.a.withValues(alpha: .4)),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .08), blurRadius: 26)],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                top: 14,
                left: 30,
                child: Container(
                  width: 86,
                  height: 32,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: Colors.white.withValues(alpha: .23),
                  ),
                ),
              ),
              if (isConnecting)
                Transform.rotate(
                  angle: spin.value * math.pi * 2,
                  child: CustomPaint(
                    size: Size(widget.size, widget.size),
                    painter: _SweepPainter(c.a),
                  ),
                ),
              _bolt(c, filled: isOn),
            ],
          ),
        );
      },
    );
  }

  Widget _thinHalo(RyButtonColors c) {
    return _arc(c);
  }

  Widget _neumorphic(RyButtonColors c) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(isOn || isConnecting ? 999 : 40),
        gradient: isOn ? c.gradient : null,
        color: isOn ? null : c.bg,
        boxShadow: isConnecting
            ? [
                BoxShadow(color: Colors.black.withValues(alpha: .12), blurRadius: 18, offset: const Offset(7, 7)),
              ]
            : [
                BoxShadow(color: Colors.black.withValues(alpha: .13), blurRadius: 27, offset: const Offset(12, 12)),
                BoxShadow(color: Colors.white.withValues(alpha: .35), blurRadius: 27, offset: const Offset(-12, -12)),
              ],
      ),
      child: Center(child: _bolt(c, filled: isOn)),
    );
  }

  Widget _liquid(RyButtonColors c) {
    final level = isOn ? .86 : (isConnecting ? .52 : .12);
    return ClipOval(
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: c.surface,
          shape: BoxShape.circle,
          border: Border.all(color: c.line),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedBuilder(
              animation: spin,
              builder: (_, _) {
                return Align(
                  alignment: Alignment.bottomCenter,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 750),
                    curve: Curves.easeOutCubic,
                    width: widget.size * 1.4,
                    height: widget.size * level,
                    transform: Matrix4.rotationZ((isConnecting || isOn) ? spin.value * math.pi * 2 : 0),
                    decoration: BoxDecoration(
                      gradient: c.gradient,
                      borderRadius: BorderRadius.circular(widget.size * .4),
                    ),
                  ),
                );
              },
            ),
            _bolt(c, color: (isOn || isConnecting) ? Colors.white : c.a, filled: isOn),
          ],
        ),
      ),
    );
  }

  Widget _tile(RyButtonColors c) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35),
        gradient: isOn ? c.gradient : null,
        color: isOn ? null : c.surface,
        border: isOn ? null : Border.all(color: c.line),
        boxShadow: isOn ? [BoxShadow(color: c.glow, blurRadius: 36)] : null,
      ),
      child: AnimatedBuilder(
        animation: spin,
        builder: (_, _) {
          return CustomPaint(
            painter: _RoundedTileInnerPainter(
              c: c,
              rotation: isConnecting ? spin.value * math.pi * 2 : 0,
              active: isConnecting || isOn,
              on: isOn,
            ),
            child: Center(child: _bolt(c, filled: isOn)),
          );
        },
      ),
    );
  }

  Widget _floatingChip(RyButtonColors c) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      width: 197,
      height: 72,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: isOn ? c.gradient : null,
        color: isOn ? null : c.surface,
        border: isOn ? null : Border.all(color: c.line),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .08), blurRadius: 22)],
      ),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isOn ? Colors.white.withValues(alpha: .2) : c.soft,
            ),
            child: Center(child: _bolt(c, size: 25, filled: isOn)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _buttonText(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isOn ? Colors.white : c.text,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _splitToggle(RyButtonColors c) {
    final left = isOn ? 101.0 : (isConnecting ? 50.0 : 5.0);
    return Container(
      width: 202,
      height: 68,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: c.surface,
        border: Border.all(color: c.line),
      ),
      child: Stack(
        children: [
          AnimatedPositioned(
            duration: const Duration(milliseconds: 400),
            top: 0,
            bottom: 0,
            left: left,
            width: 96,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(17),
                gradient: isOn ? c.gradient : null,
                color: isOn ? null : c.soft,
              ),
            ),
          ),
          Row(
            children: [
              Expanded(child: Center(child: Text('OFF', style: TextStyle(color: c.muted, fontWeight: FontWeight.w900, fontSize: 11)))),
              Expanded(child: Center(child: Text('ON', style: TextStyle(color: isOn ? Colors.white : c.muted, fontWeight: FontWeight.w900, fontSize: 11)))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _progressArc(RyButtonColors c) => _arc(c);

  Widget _power(RyButtonColors c) {
    return AnimatedBuilder(
      animation: spin,
      builder: (_, _) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(isOn ? 999 : 44),
            gradient: isOn ? c.gradient : null,
            color: isOn ? null : c.surface,
            border: isOn ? null : Border.all(color: c.line),
            boxShadow: isOn ? [BoxShadow(color: c.glow, blurRadius: 38)] : null,
          ),
          child: Transform.rotate(
            angle: isConnecting ? spin.value * math.pi * 2 : 0,
            child: CustomPaint(
              painter: _PowerPainter(color: isOn ? Colors.white : c.a),
            ),
          ),
        );
      },
    );
  }

  Widget _orbitDot(RyButtonColors c) {
    return AnimatedBuilder(
      animation: isConnecting ? spin : slowSpin,
      builder: (_, _) {
        final angle = (isConnecting || isOn) ? (isConnecting ? spin.value : slowSpin.value) * math.pi * 2 : 0.0;
        return CustomPaint(
          painter: _OrbitDotPainter(c: c, angle: angle, active: isConnecting || isOn),
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Center(child: _bolt(c, color: c.a, filled: isOn)),
          ),
        );
      },
    );
  }

  Widget _radar(RyButtonColors c) {
    return AnimatedBuilder(
      animation: spin,
      builder: (_, _) {
        return CustomPaint(
          painter: _RadarPainter(
            c: c,
            angle: isConnecting ? spin.value * math.pi * 2 : 0,
            sweep: isConnecting,
            on: isOn,
          ),
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Center(child: _bolt(c, color: c.a)),
          ),
        );
      },
    );
  }

  Widget _magnetic(RyButtonColors c) {
    return AnimatedBuilder(
      animation: spin,
      builder: (_, _) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Transform.rotate(
              angle: isConnecting ? spin.value * math.pi * 2 : 0,
              child: CustomPaint(
                size: Size(widget.size, widget.size),
                painter: _MagneticPainter(c: c, inner: false),
              ),
            ),
            Transform.rotate(
              angle: isConnecting ? -spin.value * math.pi * 2 : .8,
              child: CustomPaint(
                size: Size(widget.size * .7, widget.size * .7),
                painter: _MagneticPainter(c: c, inner: true),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isOn ? c.gradient : null,
                color: isOn ? null : c.soft,
                boxShadow: isOn ? [BoxShadow(color: c.glow, blurRadius: 36)] : null,
              ),
            ),
            _bolt(c, filled: isOn),
          ],
        );
      },
    );
  }

  Widget _triplePulse(RyButtonColors c) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (int i = 0; i < 3; i++)
            AnimatedBuilder(
              animation: pulse,
              builder: (_, _) {
                final t = isConnecting ? ((pulse.value + i * .22) % 1) : 0.0;
                final inset = 8.0 + i * 18;
                return Transform.scale(
                  scale: isConnecting ? 1 + t * .18 : 1,
                  child: Container(
                    margin: EdgeInsets.all(inset),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isOn && i == 2 ? c.a : c.soft,
                      border: Border.all(color: c.a.withValues(alpha: isOn ? .55 : .2)),
                    ),
                  ),
                );
              },
            ),
          _bolt(c, filled: isOn),
        ],
      ),
    );
  }

  Widget _hex(RyButtonColors c) {
    return AnimatedBuilder(
      animation: spin,
      builder: (_, _) {
        return ClipPath(
          clipper: _HexClipper(),
          child: Container(
            width: widget.size,
            height: widget.size * .9,
            color: isOn ? c.a : c.line,
            padding: const EdgeInsets.all(2),
            child: ClipPath(
              clipper: _HexClipper(),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                decoration: BoxDecoration(
                  gradient: isOn ? c.gradient : null,
                  color: isOn ? null : c.surface,
                ),
                child: Center(child: _bolt(c, filled: isOn)),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _shield(RyButtonColors c) {
    return AnimatedBuilder(
      animation: spin,
      builder: (_, _) {
        return CustomPaint(
          painter: _ShieldPainter(
            c: c,
            on: isOn,
            scanner: isConnecting ? spin.value : null,
          ),
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Center(child: _bolt(c, color: isOn ? Colors.white : c.a, filled: isOn)),
          ),
        );
      },
    );
  }

  Widget _waveform(RyButtonColors c) {
    return Container(
      width: 205,
      height: 78,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: c.surface,
        border: Border.all(color: isOn ? c.a : c.line),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (int i = 0; i < 3; i++) _bar(c, i),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: _bolt(c, size: 34, color: isOn ? c.a : c.a, filled: isOn),
          ),
          for (int i = 0; i < 3; i++) _bar(c, i + 3),
        ],
      ),
    );
  }

  Widget _segmentedDial(RyButtonColors c) {
    return AnimatedBuilder(
      animation: spin,
      builder: (_, _) {
        return CustomPaint(
          painter: _SegmentedDialPainter(
            c: c,
            angle: isConnecting ? spin.value * math.pi * 2 : 0,
            active: isConnecting || isOn,
          ),
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: Center(child: _bolt(c, color: c.a, filled: isOn)),
          ),
        );
      },
    );
  }

  Widget _tunnel(RyButtonColors c) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _baseCircle(c, child: const SizedBox(), border: Border.all(color: isOn ? c.a : c.line), color: c.surface),
          if (isConnecting)
            for (int i = 0; i < 3; i++)
              AnimatedBuilder(
                animation: pulse,
                builder: (_, _) {
                  final t = (pulse.value + i * .28) % 1;
                  return Transform.scale(
                    scale: .3 + t * 1.25,
                    child: Opacity(
                      opacity: (1 - t) * .65,
                      child: Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.a, width: 2)),
                      ),
                    ),
                  );
                },
              ),
          if (isOn)
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(shape: BoxShape.circle, color: c.soft),
            ),
          _bolt(c, color: isOn ? c.a : c.a, filled: isOn),
        ],
      ),
    );
  }

  Widget _signalBars(RyButtonColors c) {
    return Container(
      width: 196,
      height: 78,
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isOn ? c.soft : c.surface,
        border: Border.all(color: isOn ? c.a : c.line),
      ),
      child: Row(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _signal(c, 12, 0),
              _signal(c, 21, 1),
              _signal(c, 31, 2),
              _signal(c, 41, 3),
            ],
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Text(
              _buttonText(),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isOn ? c.a3 : c.muted,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _slidingBolt(RyButtonColors c) {
    final left = isOn ? 152.0 : (isConnecting ? 79.0 : 6.0);
    return Container(
      width: 210,
      height: 64,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: isOn ? c.gradient : null,
        color: isOn ? null : c.surface,
        border: isOn ? null : Border.all(color: c.line),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            _buttonText(),
            style: TextStyle(
              color: isOn ? Colors.white : c.muted,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 480),
            curve: Curves.easeOutCubic,
            left: left,
            top: 6,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(isConnecting ? 999 : 14),
                color: isOn ? Colors.white.withValues(alpha: .2) : c.soft,
              ),
              child: Center(child: _bolt(c, size: 25, filled: isOn)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _crosshair(RyButtonColors c) {
    return CustomPaint(
      painter: _CrosshairPainter(c: c, active: isConnecting || isOn, angle: spin.value * math.pi * 2),
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: Center(
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(shape: BoxShape.circle, color: c.a, boxShadow: [BoxShadow(color: c.a, blurRadius: 12)]),
          ),
        ),
      ),
    );
  }

  Widget _textOnly(RyButtonColors c) {
    return SizedBox(
      width: 206,
      height: 74,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(height: 2, color: c.line),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 700),
            bottom: 0,
            left: 0,
            width: isOn ? 206 : (isConnecting ? 120 : 0),
            child: Container(height: 2, color: c.a),
          ),
          Text(
            _buttonText(),
            style: TextStyle(
              color: isOn ? c.a : c.text,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              letterSpacing: 3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _satellite(RyButtonColors c) {
    return AnimatedBuilder(
      animation: isConnecting ? spin : slowSpin,
      builder: (_, _) {
        final angle = isConnecting || isOn ? (isConnecting ? spin.value : slowSpin.value) * math.pi * 2 : 0.0;

        return SizedBox(
          width: 155,
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Transform.rotate(
                angle: angle - .33,
                child: CustomPaint(
                  size: const Size(148, 75),
                  painter: _SatelliteOrbitPainter(c),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isOn ? c.gradient : null,
                  color: isOn ? null : c.surface,
                  border: Border.all(color: isOn ? c.a : c.line),
                  boxShadow: isOn ? [BoxShadow(color: c.glow, blurRadius: 28)] : null,
                ),
                child: Center(child: _bolt(c, size: 30, filled: isOn)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _morphingSquare(RyButtonColors c) {
    return AnimatedBuilder(
      animation: spin,
      builder: (_, _) {
        return Transform.rotate(
          angle: isConnecting ? spin.value * math.pi * 2 : 0,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            width: widget.size * .92,
            height: widget.size * .92,
            decoration: BoxDecoration(
              gradient: isOn ? c.gradient : null,
              color: isOn ? null : c.soft,
              border: Border.all(color: isOn ? Colors.transparent : c.a),
              borderRadius: BorderRadius.circular(isOn ? 999 : (isConnecting ? 52 : 32)),
              boxShadow: isOn ? [BoxShadow(color: c.glow, blurRadius: 38)] : null,
            ),
            child: Transform.rotate(
              angle: isConnecting ? -spin.value * math.pi * 2 : 0,
              child: Center(child: _bolt(c, filled: isOn)),
            ),
          ),
        );
      },
    );
  }

  Widget _energy(RyButtonColors c) {
    final level = isOn ? 1.0 : (isConnecting ? .53 : .13);

    return Container(
      width: 82,
      height: 154,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: c.surface,
        border: Border.all(color: c.line),
        boxShadow: isOn ? [BoxShadow(color: c.glow, blurRadius: 32)] : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: AnimatedFractionallySizedBox(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutCubic,
                heightFactor: level,
                widthFactor: .86,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [c.a2, c.a1],
                    ),
                  ),
                ),
              ),
            ),
            _bolt(c, color: isOn ? Colors.white : c.a, filled: isOn),
          ],
        ),
      ),
    );
  }

  Widget _equalizer(RyButtonColors c) {
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: c.surface,
        border: Border.all(color: isOn ? c.a : c.line),
        boxShadow: isOn ? [BoxShadow(color: c.glow, blurRadius: 34)] : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(5, (i) {
          final heights = [50.0, 72.0, 94.0, 72.0, 50.0];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2.5),
            child: AnimatedBuilder(
              animation: pulse,
              builder: (_, _) {
                final t = isConnecting ? ((pulse.value + i * .12) % 1) : 1.0;
                final scale = isConnecting ? (.25 + math.sin(t * math.pi) * .75) : (isOn ? 1.0 : .25);

                return Transform.scale(
                  scaleY: scale,
                  alignment: Alignment.center,
                  child: Container(
                    width: 5,
                    height: heights[i],
                    decoration: BoxDecoration(
                      color: c.a.withValues(alpha: isOn ? 1 : .55),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }

  Widget _boltRunner(RyButtonColors c) {
    const w = 220.0;
    const h = 142.0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      width: w,
      height: h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        color: c.surface,
        border: Border.all(color: isOn ? c.a : c.line),
        boxShadow: isOn ? [BoxShadow(color: c.glow, blurRadius: 36)] : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            Positioned(
              left: 14,
              right: 14,
              bottom: 30,
              child: Container(height: 2, color: c.line),
            ),
            AnimatedBuilder(
              animation: Listenable.merge([runner, step, jump]),
              builder: (_, _) {
                double dx;
                double dy = 0;

                if (isConnecting) {
                  dx = -70 + runner.value * (w + 90);
                } else {
                  dx = w / 2 - 29;
                  if (isOn) {
                    final j = jump.value;
                    dy = -(j < .5 ? j * 30 : (1 - j) * 30);
                  }
                }

                return Positioned(
                  left: dx,
                  bottom: 31 + dy,
                  child: _mascot(c, swing: isConnecting ? (step.value - .5) * 2 : 0, small: false),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _orbitRunner(RyButtonColors c) {
    return AnimatedBuilder(
      animation: Listenable.merge([slowSpin, spin, step]),
      builder: (_, _) {
        final orbitAngle = isConnecting ? spin.value * math.pi * 2 : (isOn ? slowSpin.value * math.pi * 2 : 0.0);
        final radius = widget.size * .44;
        final center = Offset(widget.size / 2, widget.size / 2);
        final pos = Offset(center.dx + math.cos(orbitAngle - math.pi / 2) * radius, center.dy + math.sin(orbitAngle - math.pi / 2) * radius);

        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              CustomPaint(
                size: Size(widget.size, widget.size),
                painter: _OrbitRunnerPainter(c: c, on: isOn),
              ),
              Positioned(
                left: center.dx - 26,
                top: center.dy - 26,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 350),
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: isOn ? c.gradient : null,
                    color: isOn ? null : c.surface,
                    border: Border.all(color: c.a.withValues(alpha: .35)),
                    boxShadow: isOn ? [BoxShadow(color: c.glow, blurRadius: 24)] : null,
                  ),
                ),
              ),
              Positioned(
                left: pos.dx - 21,
                top: pos.dy - 32,
                child: _mascot(
                  c,
                  swing: isConnecting ? (step.value - .5) * 2 : 0,
                  small: true,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _bar(RyButtonColors c, int i) {
    final heights = [30.0, 38.0, 30.0, 30.0, 38.0, 30.0];

    return AnimatedBuilder(
      animation: pulse,
      builder: (_, _) {
        final t = isConnecting ? ((pulse.value + i * .12) % 1) : 1.0;
        final scale = isConnecting ? (.4 + math.sin(t * math.pi) * .6) : (isOn ? 1.0 : .4);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2.5),
          child: Transform.scale(
            scaleY: scale,
            child: Container(
              width: 3,
              height: heights[i],
              decoration: BoxDecoration(
                color: c.a.withValues(alpha: isOn ? 1 : .45),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _signal(RyButtonColors c, double h, int i) {
    return AnimatedBuilder(
      animation: pulse,
      builder: (_, _) {
        final t = isConnecting ? ((pulse.value + i * .12) % 1) : 1.0;
        final scale = isConnecting ? (.35 + math.sin(t * math.pi) * .65) : 1.0;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Transform.scale(
            scaleY: scale,
            alignment: Alignment.bottomCenter,
            child: Container(
              width: 6,
              height: h,
              decoration: BoxDecoration(
                color: isOn || isConnecting ? c.a : c.line,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        );
      },
    );
  }

  String _buttonText() {
    final labels = widget.labels;
    switch (widget.state) {
      case RyConnectState.off:
        return widget.textLabel ?? labels?.off ?? 'CONNECT';
      case RyConnectState.connecting:
        return labels?.connecting ?? 'WAIT…';
      case RyConnectState.on:
        return labels?.on ?? 'CONNECTED';
    }
  }

  Widget _mascot(RyButtonColors c, {required double swing, required bool small}) {
    final scale = small ? .72 : 1.0;
    final body = 58.0 * scale;

    Widget limb({
      required bool arm,
      required bool left,
    }) {
      final width = 7.0 * scale;
      final height = (arm ? 27.0 : 30.0) * scale;
      final baseAngle = arm
          ? (left ? -1 : 1) * swing * .9
          : (left ? 1 : -1) * swing * .75;

      return Transform.rotate(
        angle: isOn && arm ? (left ? 2.45 : -2.45) : baseAngle,
        alignment: Alignment.topCenter,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: c.a3,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      );
    }

    return SizedBox(
      width: 58 * scale,
      height: 92 * scale,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(left: 4 * scale, top: 27 * scale, child: limb(arm: true, left: true)),
          Positioned(right: 4 * scale, top: 27 * scale, child: limb(arm: true, left: false)),
          Positioned(left: 16 * scale, top: 54 * scale, child: limb(arm: false, left: true)),
          Positioned(right: 16 * scale, top: 54 * scale, child: limb(arm: false, left: false)),
          Container(
            width: body,
            height: body,
            decoration: BoxDecoration(
              gradient: c.gradient,
              borderRadius: BorderRadius.circular(18 * scale),
              border: Border.all(color: Colors.white.withValues(alpha: .65), width: 2 * scale),
              boxShadow: [BoxShadow(color: c.a2.withValues(alpha: .35), blurRadius: 18 * scale, offset: Offset(0, 8 * scale))],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(top: 11 * scale, left: 15 * scale, child: _eye(scale)),
                Positioned(top: 11 * scale, right: 15 * scale, child: _eye(scale)),
                Padding(
                  padding: EdgeInsets.only(top: 7 * scale),
                  child: CustomPaint(
                    size: Size(23 * scale, 23 * scale),
                    painter: _BoltPainter(color: Colors.white, filled: true),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _eye(double scale) {
    return Container(
      width: 7 * scale,
      height: 8 * scale,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.bottomRight,
      child: Container(
        width: 3 * scale,
        height: 4 * scale,
        decoration: const BoxDecoration(
          color: Color(0xFF075D69),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _BoltPainter extends CustomPainter {
  final Color color;
  final bool filled;

  _BoltPainter({
    required this.color,
    required this.filled,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final kx = size.width / 24;
    final ky = size.height / 24;

    final path = Path()
      ..moveTo(13.25 * kx, 2.4 * ky)
      ..lineTo(4.8 * kx, 13.35 * ky)
      ..lineTo(11.25 * kx, 13.35 * ky)
      ..lineTo(10.53 * kx, 21.6 * ky)
      ..lineTo(19.2 * kx, 10.32 * ky)
      ..lineTo(12.75 * kx, 10.32 * ky)
      ..close();

    if (filled) {
      canvas.drawPath(path, Paint()..color = color);
    } else {
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..strokeWidth = size.width * .055
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BoltPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.filled != filled;
  }
}

class _ArcPainter extends CustomPainter {
  final RyButtonColors c;
  final double progress;
  final double rotation;
  final bool fill;
  final bool ringBase;

  _ArcPainter({
    required this.c,
    required this.progress,
    required this.rotation,
    required this.fill,
    required this.ringBase,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 3;

    if (fill) {
      canvas.drawCircle(
        center,
        size.width / 2,
        Paint()..shader = c.gradient.createShader(Offset.zero & size),
      );
      return;
    }

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = ringBase ? c.a : c.line
        ..style = PaintingStyle.stroke
        ..strokeWidth = ringBase ? 3 : 2,
    );

    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        rotation - math.pi / 2,
        progress * math.pi * 2,
        false,
        Paint()
          ..color = c.a
          ..strokeWidth = 4
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ArcPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.rotation != rotation ||
        oldDelegate.fill != fill ||
        oldDelegate.ringBase != ringBase;
  }
}

class _DashedOrbitPainter extends CustomPainter {
  final RyButtonColors c;
  final double rotation;
  final bool active;

  _DashedOrbitPainter({
    required this.c,
    required this.rotation,
    required this.active,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 10;

    canvas.drawCircle(
      center,
      size.width / 2 - 1,
      Paint()
        ..color = c.line
        ..style = PaintingStyle.stroke,
    );

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    canvas.translate(-center.dx, -center.dy);

    final paint = Paint()
      ..color = c.a.withValues(alpha: active ? .85 : .18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 28; i += 2) {
      final start = i * math.pi / 14;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        math.pi / 22,
        false,
        paint,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _DashedOrbitPainter oldDelegate) {
    return oldDelegate.rotation != rotation || oldDelegate.active != active;
  }
}

class _SweepPainter extends CustomPainter {
  final Color color;

  _SweepPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height),
      0,
      math.pi * .65,
      true,
      Paint()..color = color.withValues(alpha: .28),
    );
  }

  @override
  bool shouldRepaint(covariant _SweepPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _RoundedTileInnerPainter extends CustomPainter {
  final RyButtonColors c;
  final double rotation;
  final bool active;
  final bool on;

  _RoundedTileInnerPainter({
    required this.c,
    required this.rotation,
    required this.active,
    required this.on,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(12, 12, size.width - 24, size.height - 24);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(28));

    final paint = Paint()
      ..color = on ? Colors.white.withValues(alpha: .4) : c.a.withValues(alpha: .32)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    if (!active || on) {
      canvas.drawRRect(rrect, paint);
      return;
    }

    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(rotation);
    canvas.translate(-size.width / 2, -size.height / 2);
    canvas.drawRRect(rrect, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _RoundedTileInnerPainter oldDelegate) {
    return oldDelegate.rotation != rotation ||
        oldDelegate.active != active ||
        oldDelegate.on != on;
  }
}

class _PowerPainter extends CustomPainter {
  final Color color;

  _PowerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(center.dx, center.dy - 39),
      Offset(center.dx, center.dy - 15),
      p,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: 35),
      math.pi * .72,
      math.pi * 1.56,
      false,
      p,
    );
  }

  @override
  bool shouldRepaint(covariant _PowerPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _OrbitDotPainter extends CustomPainter {
  final RyButtonColors c;
  final double angle;
  final bool active;

  _OrbitDotPainter({
    required this.c,
    required this.angle,
    required this.active,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 12;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = c.a.withValues(alpha: active ? .55 : .25)
        ..style = PaintingStyle.stroke,
    );

    if (active) {
      final dot = Offset(
        center.dx + math.cos(angle - math.pi / 2) * radius,
        center.dy + math.sin(angle - math.pi / 2) * radius,
      );

      canvas.drawCircle(dot, 5, Paint()..color = c.a);
      canvas.drawCircle(dot, 14, Paint()..color = c.a.withValues(alpha: .14));
    }
  }

  @override
  bool shouldRepaint(covariant _OrbitDotPainter oldDelegate) {
    return oldDelegate.angle != angle || oldDelegate.active != active;
  }
}

class _RadarPainter extends CustomPainter {
  final RyButtonColors c;
  final double angle;
  final bool sweep;
  final bool on;

  _RadarPainter({
    required this.c,
    required this.angle,
    required this.sweep,
    required this.on,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 1;
    final grid = Paint()
      ..color = c.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawCircle(center, radius * .5, grid);
    canvas.drawCircle(center, radius, grid);
    canvas.drawLine(Offset(0, center.dy), Offset(size.width, center.dy), grid);
    canvas.drawLine(Offset(center.dx, 0), Offset(center.dx, size.height), grid);

    if (sweep) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        angle,
        1.25,
        true,
        Paint()..color = c.a.withValues(alpha: .26),
      );
    }

    if (on) {
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = c.a
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }

    if (sweep || on) {
      final dot = Offset(center.dx + radius * .45, center.dy - radius * .35);
      canvas.drawCircle(dot, 4, Paint()..color = c.a);
    }
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) {
    return oldDelegate.angle != angle ||
        oldDelegate.sweep != sweep ||
        oldDelegate.on != on;
  }
}

class _MagneticPainter extends CustomPainter {
  final RyButtonColors c;
  final bool inner;

  _MagneticPainter({
    required this.c,
    required this.inner,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 5;
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = inner ? 2.4 : 3.2
      ..strokeCap = StrokeCap.round
      ..color = inner ? c.a.withValues(alpha: .55) : c.a;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * .9,
      false,
      p,
    );

    p.color = c.a2;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi / 2,
      math.pi * .9,
      false,
      p,
    );
  }

  @override
  bool shouldRepaint(covariant _MagneticPainter oldDelegate) {
    return oldDelegate.c != c || oldDelegate.inner != inner;
  }
}

class _HexClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(size.width * .25, 0)
      ..lineTo(size.width * .75, 0)
      ..lineTo(size.width, size.height * .5)
      ..lineTo(size.width * .75, size.height)
      ..lineTo(size.width * .25, size.height)
      ..lineTo(0, size.height * .5)
      ..close();
  }

  @override
  bool shouldReclip(covariant _HexClipper oldClipper) => false;
}

class _ShieldPainter extends CustomPainter {
  final RyButtonColors c;
  final bool on;
  final double? scanner;

  _ShieldPainter({
    required this.c,
    required this.on,
    required this.scanner,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * .5, h * .05)
      ..lineTo(w * .82, h * .18)
      ..lineTo(w * .82, h * .46)
      ..quadraticBezierTo(w * .82, h * .72, w * .5, h * .92)
      ..quadraticBezierTo(w * .18, h * .72, w * .18, h * .46)
      ..lineTo(w * .18, h * .18)
      ..close();

    canvas.drawPath(
      path,
      Paint()
        ..color = on ? c.a : c.surface
        ..style = PaintingStyle.fill,
    );

    canvas.drawPath(
      path,
      Paint()
        ..color = on ? c.a : c.line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    if (scanner != null) {
      final y = h * .24 + scanner! * h * .42;
      canvas.drawLine(
        Offset(w * .28, y),
        Offset(w * .72, y),
        Paint()
          ..color = c.a
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ShieldPainter oldDelegate) {
    return oldDelegate.on != on || oldDelegate.scanner != scanner;
  }
}

class _SegmentedDialPainter extends CustomPainter {
  final RyButtonColors c;
  final double angle;
  final bool active;

  _SegmentedDialPainter({
    required this.c,
    required this.angle,
    required this.active,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 7;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    canvas.translate(-center.dx, -center.dy);

    for (int i = 0; i < 24; i++) {
      final a = i * math.pi * 2 / 24;
      final p1 = Offset(center.dx + math.cos(a) * (radius - 8), center.dy + math.sin(a) * (radius - 8));
      final p2 = Offset(center.dx + math.cos(a) * radius, center.dy + math.sin(a) * radius);

      canvas.drawLine(
        p1,
        p2,
        Paint()
          ..color = active ? c.a : c.line
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SegmentedDialPainter oldDelegate) {
    return oldDelegate.angle != angle || oldDelegate.active != active;
  }
}

class _SatelliteOrbitPainter extends CustomPainter {
  final RyButtonColors c;

  _SatelliteOrbitPainter(this.c);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);

    canvas.drawOval(
      rect,
      Paint()
        ..color = c.line
        ..style = PaintingStyle.stroke,
    );

    canvas.drawCircle(
      Offset(size.width * .82, size.height * .18),
      5,
      Paint()..color = c.a,
    );
  }

  @override
  bool shouldRepaint(covariant _SatelliteOrbitPainter oldDelegate) => false;
}

class _CrosshairPainter extends CustomPainter {
  final RyButtonColors c;
  final bool active;
  final double angle;

  _CrosshairPainter({
    required this.c,
    required this.active,
    required this.angle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    canvas.drawCircle(
      center,
      size.width / 2 - 1,
      Paint()
        ..color = active ? c.a : c.line
        ..style = PaintingStyle.stroke,
    );

    canvas.drawLine(Offset(0, center.dy), Offset(size.width, center.dy), Paint()..color = c.line);
    canvas.drawLine(Offset(center.dx, 0), Offset(center.dx, size.height), Paint()..color = c.line);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    canvas.translate(-center.dx, -center.dy);

    canvas.drawCircle(
      center,
      size.width * .29,
      Paint()
        ..color = c.a
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CrosshairPainter oldDelegate) {
    return oldDelegate.active != active || oldDelegate.angle != angle;
  }
}

class _OrbitRunnerPainter extends CustomPainter {
  final RyButtonColors c;
  final bool on;

  _OrbitRunnerPainter({
    required this.c,
    required this.on,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);

    canvas.drawCircle(
      center,
      size.width * .44,
      Paint()
        ..color = on ? c.a : c.a.withValues(alpha: .55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = on ? 2 : 1,
    );

    canvas.drawCircle(
      center,
      size.width * .18,
      Paint()
        ..color = on ? c.a.withValues(alpha: .2) : c.surface
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _OrbitRunnerPainter oldDelegate) {
    return oldDelegate.on != on;
  }
}
