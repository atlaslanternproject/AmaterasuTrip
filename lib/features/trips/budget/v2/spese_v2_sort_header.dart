// Spese v2, blocco H: i pezzi della tabella delle spese, cioè la cella con
// il suo stile e l'intestazione toccabile, con la freccia sulla colonna che
// decide l'ordine.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

const speseV2HeadStyle = TextStyle(
  color: AmaterasuColors.textSecondary,
  fontSize: AmaterasuTextSize.label,
  fontWeight: FontWeight.w700,
);
const speseV2CellStyle = TextStyle(
  color: AmaterasuColors.textPrimary,
  fontSize: AmaterasuTextSize.bodySmall,
);

/// One padded, single-line cell of the table.
Widget speseV2Cell(String text, TextStyle style, {bool end = false}) => Padding(
  padding: const EdgeInsets.symmetric(
    vertical: AmaterasuSpacing.sm,
    horizontal: AmaterasuSpacing.sm,
  ),
  child: Text(
    text,
    style: style,
    textAlign: end ? TextAlign.end : TextAlign.start,
    overflow: TextOverflow.ellipsis,
  ),
);

class SpeseV2SortHeader extends StatelessWidget {
  const SpeseV2SortHeader({
    super.key,
    required this.text,
    required this.on,
    required this.ascending,
    required this.onTap,
    this.end = false,
  });

  final String text;
  final bool on;
  final bool ascending;
  final VoidCallback onTap;
  final bool end;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Row(
      mainAxisAlignment: end ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        Flexible(
          child: speseV2Cell(
            text,
            on
                ? speseV2HeadStyle.copyWith(color: AmaterasuColors.textPrimary)
                : speseV2HeadStyle,
            end: end,
          ),
        ),
        if (on)
          Icon(
            ascending
                ? Icons.arrow_upward_rounded
                : Icons.arrow_downward_rounded,
            size: AmaterasuTextSize.label,
            color: AmaterasuColors.accentBudget,
          ),
      ],
    ),
  );
}

/// Bottom line of a table row; the expense in the info panel (giro 2) is
/// lit with the accent line.
BoxDecoration speseV2RowLine({bool picked = false}) => BoxDecoration(
  color: picked ? AmaterasuColors.surfaceRaised : null,
  border: Border(
    bottom: BorderSide(
      color: picked ? AmaterasuColors.primary : AmaterasuColors.border,
    ),
  ),
);
