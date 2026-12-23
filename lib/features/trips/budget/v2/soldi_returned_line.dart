// "di cui già restituito X" sotto "Ho pagato" (quinto giro, blocco A): il
// numero lo calcola il server (updateBudgetSpending, returnedMinor) nella
// valuta del viaggio. Compare solo se il cruscotto mostra quella stessa
// valuta e il riepilogo c'è: mai un errore, nessuna somma nell'app.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class SoldiReturnedLine extends StatefulWidget {
  const SoldiReturnedLine({
    super.key,
    required this.summary,
    required this.currency,
  });

  /// Opens the server summary of the current traveler (null: not there).
  final Stream<Map<String, dynamic>?> Function() summary;

  /// Currency shown by the dashboard.
  final String currency;

  @override
  State<SoldiReturnedLine> createState() => _SoldiReturnedLineState();
}

class _SoldiReturnedLineState extends State<SoldiReturnedLine> {
  late final Stream<Map<String, dynamic>?> _summary = widget.summary();

  @override
  Widget build(BuildContext context) => StreamBuilder<Map<String, dynamic>?>(
    stream: _summary,
    builder: (context, snap) {
      final data = snap.data;
      final returned = data?['returnedMinor'];
      if (returned is! int ||
          returned <= 0 ||
          data?['currency'] != widget.currency) {
        return const SizedBox.shrink();
      }
      final String value;
      try {
        value = BudgetMoneyFormatter.format(returned, widget.currency);
      } catch (_) {
        return const SizedBox.shrink();
      }
      return Padding(
        key: const Key('soldi-returned-line'),
        padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
        child: Text(
          AppLocalizations.of(context)!.soldiReturned(value),
          style: const TextStyle(
            color: AmaterasuColors.textSecondary,
            fontSize: AmaterasuTextSize.label,
          ),
        ),
      );
    },
  );
}
