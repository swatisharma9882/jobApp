import 'package:flutter/material.dart';

class DottedLine extends StatelessWidget {
  final double height;
  final Color color;
  final double dotHeight;
  final double spacing;

  const DottedLine({
    super.key,
    this.height = 40,
    this.color = Colors.red,
    this.dotHeight = 4,
    this.spacing = 4,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(1, height),
      painter: _DottedLinePainter(
        color: color,
        dotHeight: dotHeight,
        spacing: spacing,
      ),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  final Color color;
  final double dotHeight;
  final double spacing;

  _DottedLinePainter({
    required this.color,
    required this.dotHeight,
    required this.spacing,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;

    double y = 0;
    while (y < size.height) {
      canvas.drawLine(Offset(0, y), Offset(0, y + dotHeight), paint);
      y += dotHeight + spacing;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
