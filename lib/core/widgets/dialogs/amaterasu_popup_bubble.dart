// Fumetto di Hikari dentro la card dei popup (blocco B, tavola PopElimina):
// riquadro caldo con la punta verso Hikari in alto, il nome "Hikari" e la
// frase (sempre da lib/l10n, scritta a mano), centrati.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Side of the little square that makes the tip (tavola: 12).
const double _tip = 12;

class AmaterasuPopupBubble extends StatelessWidget {
  const AmaterasuPopupBubble({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: const _TipPainter(),
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.sm2,
        vertical: AmaterasuSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AmaterasuColors.popupBubble,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
        border: Border.all(color: AmaterasuColors.popupBubbleBorder),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            AppLocalizations.of(context)!.mascotLabel,
            style: const TextStyle(
              color: AmaterasuColors.accentGold,
              fontSize: AmaterasuTextSize.label,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.body,
              height: 1.45,
            ),
          ),
        ],
      ),
    ),
  );
}

/// The tip on the top edge, pointing up at Hikari.
class _TipPainter extends CustomPainter {
  const _TipPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    const h = _tip * 0.6;
    final path = Path()
      ..moveTo(x - _tip * 0.7, 1)
      ..lineTo(x, -h)
      ..lineTo(x + _tip * 0.7, 1);
    canvas
      ..drawPath(path, Paint()..color = AmaterasuColors.popupBubble)
      ..drawPath(
        path,
        Paint()
          ..color = AmaterasuColors.popupBubbleBorder
          ..style = PaintingStyle.stroke,
      );
  }

  @override
  bool shouldRepaint(_TipPainter oldDelegate) => false;
}
