// Riquadro "Al volo" di Converti (tavola Converti, blocco F): tre cambi
// pronti con lo stesso tasso già mostrato (nessuna chiamata in più), due
// dalla valuta di partenza e uno al contrario. Solo da vedere.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/currency_minor_units.dart';
import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// A round amount (in minor units) for [code]: 1.000 for currencies
/// without decimals (yen), 10 otherwise.
int tripConvertRoundAmount(String code) {
  if (!CurrencyMinorUnits.supportedCodes.contains(code)) return 1000;
  return CurrencyMinorUnits.decimals(code) == 0
      ? 1000
      : 10 * CurrencyMinorUnits.factor(code);
}

/// The quick rows (amount from, amount to), the last one reversed.
List<(String, String)> tripConvertQuickRows(
  String from,
  String to,
  BudgetFxQuote? quote,
) {
  if (quote == null || quote.rate <= 0) return const [];
  final back = BudgetFxQuote(
    base: to,
    quote: from,
    rate: 1 / quote.rate,
    observedDate: quote.observedDate,
    requestedDate: quote.requestedDate,
    source: quote.source,
  );
  (String, String)? row(int minor, String a, String b, BudgetFxQuote q) {
    final c = BudgetFxService.convertMinor(minor, a, b, q);
    return c == null
        ? null
        : (
            BudgetMoneyFormatter.format(minor, a),
            BudgetMoneyFormatter.format(c, b),
          );
  }

  final base = tripConvertRoundAmount(from);
  return [
    ?row(base, from, to, quote),
    ?row(base * 5, from, to, quote),
    ?row(tripConvertRoundAmount(to), to, from, back),
  ];
}

class TripConvertQuick extends StatelessWidget {
  const TripConvertQuick({super.key, required this.rows});

  final List<(String, String)> rows;

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: AmaterasuSpacing.md),
      child: Column(
        key: const Key('convert-quick'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.convertQuick,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          for (final (a, b) in rows)
            Padding(
              padding: const EdgeInsets.only(top: AmaterasuSpacing.xs),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      a,
                      style: const TextStyle(
                        color: AmaterasuColors.textSecondary,
                      ),
                    ),
                  ),
                  Text(
                    b,
                    style: const TextStyle(color: AmaterasuColors.accentGold),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
