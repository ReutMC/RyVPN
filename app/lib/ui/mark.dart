import 'package:material_ui/material_ui.dart';

/// The app's mark: a white lightning bolt, the same shape as the launcher
/// icon and the Windows executable's icon.
class BoltMark extends StatelessWidget {
  const BoltMark({super.key, this.size = 96, this.color = Colors.white});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: CustomPaint(painter: _BoltPainter(color)),
  );
}

/// The bolt's outline, measured from the app's icon (a 100x100 tile).
const List<Offset> boltOutline = [
  Offset(52.0, 15.6),
  Offset(64.9, 15.7),
  Offset(65.8, 16.5),
  Offset(65.8, 18.5),
  Offset(56.4, 37.9),
  Offset(71.7, 38.3),
  Offset(72.7, 39.2),
  Offset(72.7, 40.4),
  Offset(39.0, 80.1),
  Offset(36.7, 82.0),
  Offset(35.3, 81.4),
  Offset(35.3, 79.9),
  Offset(45.3, 52.6),
  Offset(32.4, 52.5),
  Offset(31.2, 51.1),
  Offset(31.6, 49.1),
  Offset(49.8, 16.7),
];

class _BoltPainter extends CustomPainter {
  const _BoltPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..moveTo(boltOutline.first.dx, boltOutline.first.dy);
    for (final p in boltOutline.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    path.close();

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.save();
    canvas.scale(size.width / 100, size.height / 100);
    // A round-joined stroke of the same colour keeps the corners soft.
    canvas.drawPath(
      path,
      paint
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 1.2,
    );
    canvas.drawPath(
      path,
      paint
        ..style = PaintingStyle.fill
        ..strokeWidth = 0,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BoltPainter oldDelegate) => oldDelegate.color != color;
}

/// The bolt on a cyan-to-blue tile, the app's logo.
class BoltTile extends StatelessWidget {
  const BoltTile({super.key, this.size = 96, this.radius});

  final double size;

  /// The tile's corner radius; 20% of the size when left out.
  final double? radius;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(radius ?? size * 0.2),
      gradient: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF44EDD2),
          Color(0xFF18DCD0),
          Color(0xFF03C3C8),
          Color(0xFF02AABF),
          Color(0xFF0290B6),
        ],
        stops: [0, 0.25, 0.5, 0.75, 1],
      ),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF02AABF).withValues(alpha: 0.35),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Center(child: BoltMark(size: size * 0.95)),
  );
}
