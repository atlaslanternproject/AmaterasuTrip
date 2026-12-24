// "La tua situazione" in cima alle Spese come la tavola SpeseHome (giro 2
// del 16/12): due riquadri grandi, Ti devono (verde) e Devi restituire
// (ambra), oppure "Sei in pari", e il pulsante Conti che apre la pagina
// dei conti. Solo lettura: i numeri vengono dagli stessi calcoli dei conti.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_user_balances.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class SpeseV2SituationTiles extends StatelessWidget {
  const SpeseV2SituationTiles({
    super.key,
    required this.balances,
    required this.onConti,
    this.alone = false,
  });

  final BudgetUserBalances balances;
  final VoidCallback onConti;

  /// Giro 14 (punto 11): un solo viaggiatore, niente "Tra voi siete in pari".
  final bool alone;

  static String _total(Map<String, Map<String, int>> byCurrency) {
    final parts = <String>[];
    for (final c in byCurrency.keys.toList()..sort()) {
      final sum = byCurrency[c]!.values.fold(0, (a, b) => a + b);
      if (sum > 0) parts.add(BudgetMoneyFormatter.format(sum, c));
    }
    return parts.join(' + ');
  }

  /// "0 €" in the currency of the other tile (quinto giro, blocco G: a bare
  /// "0" without the currency read like a missing number).
  static String _zero(Map<String, Map<String, int>> other) {
    final currencies = other.keys.toList()..sort();
    return currencies.isEmpty
        ? '0'
        : BudgetMoneyFormatter.format(0, currencies.first);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final incoming = _total(balances.incoming);
    final outgoing = _total(balances.outgoing);
    final even = incoming.isEmpty && outgoing.isEmpty;
    return Container(
      key: const Key('spese-situation-tiles'),
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceCard,
        borderRadius: BorderRadius.circular(AmaterasuRadius.lg),
        border: Border.all(color: AmaterasuColors.borderWarm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.speseSituationTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.section,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          if (even && alone)
            const SizedBox.shrink()
          else if (even)
            _Tile(
              label: amaterasuBugStatiEnabled
                  ? l10n.speseEvenGroupV2
                  : l10n.speseEven,
              amount: '',
              color: AmaterasuColors.success,
            )
          else
            Row(
              children: [
                Expanded(
                  child: _Tile(
                    label: l10n.speseOweYouLabel,
                    amount: incoming.isEmpty
                        ? (amaterasuSpeseTavoleEnabled
                              ? _zero(balances.outgoing)
                              : '0')
                        : incoming,
                    color: AmaterasuColors.success,
                  ),
                ),
                const SizedBox(width: AmaterasuSpacing.sm2),
                Expanded(
                  child: _Tile(
                    label: l10n.speseYouOweLabel,
                    amount: outgoing.isEmpty
                        ? (amaterasuSpeseTavoleEnabled
                              ? _zero(balances.incoming)
                              : '0')
                        : outgoing,
                    color: AmaterasuColors.accentAmber,
                  ),
                ),
              ],
            ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          Align(
            alignment: Alignment.centerRight,
            child: AmaterasuButton.secondary(
              key: const Key('spese-open-conti'),
              icon: Icons.swap_horiz_rounded,
              label: l10n.speseContiOpen,
              onPressed: onConti,
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.label, required this.amount, required this.color});

  final String label;
  final String amount;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(AmaterasuRadius.md),
      border: Border.all(color: color.withValues(alpha: 0.5)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: color)),
        if (amount.isNotEmpty)
          Text(
            amount,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
      ],
    ),
  );
}
