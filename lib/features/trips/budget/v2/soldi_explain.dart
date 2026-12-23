// "Come si arriva a questo numero" (quinto giro, blocco A): toccando una
// cifra del cruscotto delle Spese si apre il popup comune con le voci e la
// somma. Solo lettura dei totali già calcolati: nessun conto nuovo.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Opens the items ([title], value) behind [label]; [total] is the number
/// shown on the page (the items add up to it).
Future<void> showSoldiExplain(
  BuildContext context, {
  required String label,
  required List<(String, int)> items,
  required int total,
  required String currency,
}) => showAmaterasuSheet<void>(
  context,
  mood: HikariMoods.tip,
  builder: (sheet) => SoldiExplain(
    label: label,
    items: items,
    total: total,
    currency: currency,
  ),
);

class SoldiExplain extends StatelessWidget {
  const SoldiExplain({
    super.key,
    required this.label,
    required this.items,
    required this.total,
    required this.currency,
  });

  final String label;
  final List<(String, int)> items;
  final int total;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String money(int v) => BudgetMoneyFormatter.format(v, currency);
    Widget row(String name, String value, {bool strong = false}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                color: strong
                    ? AmaterasuColors.textPrimary
                    : AmaterasuColors.textSecondary,
                fontWeight: strong ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: AmaterasuColors.textPrimary,
              fontWeight: strong ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
    return Padding(
      key: const Key('soldi-explain'),
      padding: const EdgeInsets.all(AmaterasuSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.soldiExplainTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.legacy18,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(label, style: const TextStyle(color: AmaterasuColors.textMuted)),
          const SizedBox(height: AmaterasuSpacing.md),
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if (items.isEmpty)
                    row(l10n.soldiExplainNone, '')
                  else
                    for (final (name, value) in items)
                      row(
                        name.isEmpty ? l10n.soldiExplainUntitled : name,
                        money(value),
                      ),
                ],
              ),
            ),
          ),
          const Divider(height: AmaterasuSpacing.lg),
          row(l10n.soldiExplainTotal, money(total), strong: true),
          const SizedBox(height: AmaterasuSpacing.md),
          Align(
            alignment: Alignment.centerRight,
            child: AmaterasuButton.secondary(
              key: const Key('soldi-explain-close'),
              label: l10n.soldiClose,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
