// Etichetta di un totale del budget con la spiegazione al tocco (A4): un
// piccolo "i" accanto al nome, il testo appare toccando o passando sopra.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';

Widget budgetInfoLabel(String label, String? info, TextStyle style) {
  final text = Text(label, style: style);
  if (info == null) return text;
  return Tooltip(
    message: info,
    triggerMode: TooltipTriggerMode.tap,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: text),
        const SizedBox(width: AmaterasuSpacing.xs),
        const Icon(
          Icons.info_outline_rounded,
          size: 14,
          color: AmaterasuColors.textMuted,
        ),
      ],
    ),
  );
}
