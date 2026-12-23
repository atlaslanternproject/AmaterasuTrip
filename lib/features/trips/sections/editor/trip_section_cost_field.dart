// Costo previsto negli editor delle sezioni: valuta con lo stesso pulsante
// e pannello del budget, e importo nello stesso formato. Diventa il valore di partenza di
// "Crea spesa"; vuoto = nessun costo.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_block_stack.dart';

import 'package:amaterasutrip/features/trips/budget/presentation/budget_currency_choice.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_money_input.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Text and currency of an expected cost while editing.
class TripSectionCostDraft {
  TripSectionCostDraft({int? minorUnits, String? currency, String? fallback})
    : currency = currency ?? fallback ?? 'EUR',
      text = TextEditingController(text: _text(minorUnits, currency));

  final TextEditingController text;
  String currency;

  static String _text(int? minor, String? currency) {
    if (minor == null || currency == null) return '';
    try {
      return BudgetMoneyInput.plainText(minor, currency);
    } catch (_) {
      return '';
    }
  }

  /// Minor units; null when empty, -1 when it is not an amount (the
  /// validators then report it).
  int? get minorUnits {
    final value = text.text.trim();
    if (value.isEmpty) return null;
    try {
      return BudgetMoneyInput.parse(value, currency);
    } catch (_) {
      return -1;
    }
  }

  /// Currency to save: only when there is an amount.
  String? get savedCurrency => minorUnits == null ? null : currency;

  void dispose() => text.dispose();
}

class TripSectionCostField extends StatelessWidget {
  const TripSectionCostField({
    super.key,
    required this.keyPrefix,
    required this.draft,
    required this.onChanged,
    this.label,
  });

  final String keyPrefix;
  final TripSectionCostDraft draft;
  final VoidCallback onChanged;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AmaterasuBlockStack(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BudgetCurrencyButton(
          key: Key('$keyPrefix-cost-currency'),
          currency: draft.currency,
          label: l10n.sectionsCostCurrency,
          onPressed: () async {
            final code = await pickBudgetCurrency(
              context,
              selected: draft.currency,
              title: l10n.sectionsCostCurrency,
            );
            if (code == null) return;
            draft.currency = code;
            onChanged();
          },
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        TextField(
          key: Key('$keyPrefix-cost'),
          controller: draft.text,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => onChanged(),
          decoration: InputDecoration(
            labelText: label ?? l10n.sectionsCost,
            suffixText: draft.currency,
            helperText: l10n.sectionsCostHint,
            helperMaxLines: 2,
          ),
        ),
      ],
    );
  }
}
