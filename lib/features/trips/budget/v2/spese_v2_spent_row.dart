// Riga "Hai speso X · gruppo Y" sotto la situazione (terzo giro, blocco E,
// tavola SpeseHome): i numeri li calcola il server nella valuta del viaggio
// (updateBudgetSpending); qui si mostrano soltanto. Senza riepilogo la riga
// non compare: mai un errore e nessuna somma fatta nell'app.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class SpeseV2SpentRow extends StatefulWidget {
  const SpeseV2SpentRow({super.key, required this.summary});

  /// Opens the server summary of the current traveler (null: not there).
  final Stream<Map<String, dynamic>?> Function() summary;

  @override
  State<SpeseV2SpentRow> createState() => _SpeseV2SpentRowState();
}

class _SpeseV2SpentRowState extends State<SpeseV2SpentRow> {
  /// Opened once, not at every rebuild.
  late final Stream<Map<String, dynamic>?> _summary = widget.summary();

  static String? _money(Object? minor, Object? currency) {
    if (minor is! int || currency is! String || currency.isEmpty) return null;
    try {
      return BudgetMoneyFormatter.format(minor, currency);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<Map<String, dynamic>?>(
    stream: _summary,
    builder: (context, snap) {
      final data = snap.data;
      final mine = _money(data?['mineMinor'], data?['currency']);
      final group = _money(data?['groupMinor'], data?['currency']);
      if (mine == null || group == null) return const SizedBox.shrink();
      final l10n = AppLocalizations.of(context)!;
      final missing = data?['missingFx'];
      return Padding(
        key: const Key('spese-spent-row'),
        padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.speseSpentLine(mine, group),
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (missing is int && missing > 0)
              Text(
                l10n.speseSpentMissing(missing),
                style: const TextStyle(
                  color: AmaterasuColors.textSecondary,
                  fontSize: AmaterasuTextSize.bodySmall,
                ),
              ),
          ],
        ),
      );
    },
  );
}
