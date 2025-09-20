import 'package:flutter/material.dart';

class WinningLinePainter extends CustomPainter {
  final List<int> indices;
  WinningLinePainter(this.indices);

  @override
  void paint(Canvas canvas, Size size) {
    if (indices.length != 3) return;

    final paintGlow = Paint()
      ..color = Colors.yellowAccent.withOpacity(0.18)
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final paintLine = Paint()
      ..color = Colors.yellowAccent
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final cellW = size.width / 3;
    final cellH = size.height / 3;

    Offset centerOf(int idx) {
      final row = idx ~/ 3;
      final col = idx % 3;
      final x = col * cellW + cellW / 2;
      final y = row * cellH + cellH / 2;
      return Offset(x, y);
    }

    final p1 = centerOf(indices.first);
    final p3 = centerOf(indices.last);

    canvas.drawLine(p1, p3, paintGlow);
    canvas.drawLine(p1, p3, paintLine);
  }

  @override
  bool shouldRepaint(covariant WinningLinePainter oldDelegate) => oldDelegate.indices != indices;
}
