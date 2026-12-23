// Piccola fiamma disegnata sopra la voce attiva della navigazione (passo 6i,
// amaterasuNavFlameEnabled). È ferma (nessuna animazione), quindi va bene
// anche con "Riduci animazioni"; nessuna immagine da caricare.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';

class AmaterasuNavFlame extends StatelessWidget {
  const AmaterasuNavFlame({super.key});

  /// Size of the flame.
  static const size = Size(10, 12);

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(size: size, painter: _FlamePainter()),
  );
}

class _FlamePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    Path flame(double scale) {
      final dx = w * (1 - scale) / 2;
      final top = h * (1 - scale);
      return Path()
        ..moveTo(w / 2, top)
        ..cubicTo(
          dx + w * scale,
          top + h * scale * .45,
          dx + w * scale,
          h,
          w / 2,
          h,
        )
        ..cubicTo(dx, h, dx, top + h * scale * .45, w / 2, top)
        ..close();
    }

    canvas.drawPath(flame(1), Paint()..color = AmaterasuColors.accentBudget);
    canvas.drawPath(flame(.55), Paint()..color = AmaterasuColors.accentAmber);
  }

  @override
  bool shouldRepaint(_FlamePainter oldDelegate) => false;
}
