import 'package:material_ui/material_ui.dart';

/// The app's mark: a white lightning bolt with slightly rounded corners,
/// the same shape as the launcher icon and the Windows executable's icon.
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

class _BoltPainter extends CustomPainter {
  const _BoltPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const points = [
      Offset(57, 4),
      Offset(16, 57),
      Offset(45, 57),
      Offset(39, 96),
      Offset(84, 41),
      Offset(54, 41),
    ];
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final p in points.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    path.close();

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.save();
    canvas.scale(size.width / 100, size.height / 100);
    // A round-joined stroke of the same colour softens the corners.
    canvas.drawPath(
      path,
      paint
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 9,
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

/// The bolt on a turquoise tile, the app's logo.
class BoltTile extends StatelessWidget {
  const BoltTile({super.key, this.size = 96, this.radius = 24});

  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF19D3E3), Color(0xFF0A8FA3)],
      ),
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF14C4D6).withValues(alpha: 0.35),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Center(child: BoltMark(size: size * 0.66)),
  );
}
