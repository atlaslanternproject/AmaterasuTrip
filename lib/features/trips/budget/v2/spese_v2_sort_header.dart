// Spese v2, blocco H: l'intestazione toccabile di una colonna della tabella
// delle spese, con la freccia sulla colonna che decide l'ordine.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class SpeseV2SortHeader extends StatelessWidget {
  const SpeseV2SortHeader({
    super.key,
    required this.label,
    required this.on,
    required this.ascending,
    required this.onTap,
    this.end = false,
  });

  /// The header text, already padded and styled.
  final Widget label;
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
        Flexible(child: label),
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
