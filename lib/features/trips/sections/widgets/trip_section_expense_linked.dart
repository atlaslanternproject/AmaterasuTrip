// Spesa collegata nella riga "Dettagli" (giro 11, F3): sotto il titolo una
// riga piccola con icona e parole ("Spesa collegata"), anche sul telefono.
// L'icona tra le azioni rapide resta e apre la spesa come prima; la riga si
// accorcia con i puntini se lo spazio non basta.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripSectionExpenseLinkedLine extends StatelessWidget {
  const TripSectionExpenseLinkedLine({
    super.key,
    required this.keyPrefix,
    required this.id,
  });

  final String keyPrefix;
  final String id;

  @override
  Widget build(BuildContext context) => Row(
    key: Key('$keyPrefix-expense-linked-$id'),
    mainAxisSize: MainAxisSize.min,
    children: [
      const Icon(
        Icons.receipt_long_rounded,
        size: 14,
        color: AmaterasuColors.accentBudget,
      ),
      const SizedBox(width: AmaterasuSpacing.xs),
      Flexible(
        child: Text(
          AppLocalizations.of(context)!.sectionsExpenseLinkedShort,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: AmaterasuColors.accentBudget,
            fontSize: AmaterasuTextSize.label,
          ),
        ),
      ),
    ],
  );
}
