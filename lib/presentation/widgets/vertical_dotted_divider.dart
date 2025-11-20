import 'package:flutter/material.dart';

class VerticalDottedLine extends StatelessWidget {
  final double height;
  final Color color;
  final double dashHeight;
  final double spaceBetween;

  const VerticalDottedLine({
    super.key,
    this.height = 100,
    this.color = Colors.black,
    this.dashHeight = 4,
    this.spaceBetween = 4,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 2, // thickness of the line
      height: height,
      child: CustomPaint(
        painter: _VerticalDottedLinePainter(color, dashHeight, spaceBetween),
      ),
    );
  }
}

class _VerticalDottedLinePainter extends CustomPainter {
  final Color color;
  final double dashHeight;
  final double spaceBetween;

  _VerticalDottedLinePainter(this.color, this.dashHeight, this.spaceBetween);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2; // line thickness
    double y = 0;

    while (y < size.height) {
      canvas.drawLine(
        Offset(size.width / 2, y),
        Offset(size.width / 2, y + dashHeight),
        paint,
      );
      y += dashHeight + spaceBetween;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
