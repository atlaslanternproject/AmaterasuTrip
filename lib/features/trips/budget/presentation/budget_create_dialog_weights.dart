// Parte di budget_create_dialog.dart: quote personalizzate come importi,
// percentuali o parti (Budget 2, punto 4, 1.110.0). Percentuali e parti
// diventano importi per persona prima dell'invio
// (WeightedSplitCalculator); il server riceve importi come prima.

// ignore_for_file: invalid_use_of_protected_member
part of 'budget_create_dialog.dart';

extension _BudgetCreateDialogWeights on _BudgetCreateDialogState {
  /// Amounts per person of the custom split, from the inputs.
  Map<String, int> _customShares(int total) {
    final l10n = AppLocalizations.of(context)!;
    String text(String uid) => _shareInputs[uid]?.text ?? '';
    switch (_shareKind) {
      case 'percent':
        try {
          return WeightedSplitCalculator.fromPercent(total, {
            // Two decimals: 33,33 % = 3333 basis points.
            for (final uid in _selected)
              uid: BudgetMoneyInput.parse(text(uid), 'EUR', allowZero: true),
          });
        } on FormatException {
          throw FormatException(l10n.budgetSplitPercentSum);
        }
      case 'parts':
        final parts = {
          for (final uid in _selected)
            uid: int.tryParse(text(uid).trim()) ?? -1,
        };
        if (parts.values.any((p) => p < 0) ||
            parts.values.every((p) => p == 0)) {
          throw FormatException(l10n.budgetSplitPartsInvalid);
        }
        return WeightedSplitCalculator.split(total, parts);
      default:
        return {
          for (final uid in _selected)
            uid: BudgetMoneyInput.parse(
              text(uid),
              _selectedCurrency,
              allowZero: true,
            ),
        };
    }
  }

  String _shareSuffix() => switch (_shareKind) {
    'percent' => '%',
    'parts' => AppLocalizations.of(context)!.budgetSplitPartsSuffix,
    _ => _selectedCurrency,
  };

  Widget _shareKindSelector(_ModeButton modeButton) {
    final l10n = AppLocalizations.of(context)!;
    Widget button(String kind, String label, IconData icon) => modeButton(
      label: label,
      icon: icon,
      selected: _shareKind == kind,
      onTap: () => setState(() => _shareKind = kind),
    );
    return Padding(
      padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
      child: Row(
        children: [
          button(
            'amounts',
            l10n.budgetSplitAmounts,
            (amaterasuRoundedIconsEnabled
                ? Icons.payments_rounded
                : Icons.payments_outlined),
          ),
          const SizedBox(width: AmaterasuSpacing.sm),
          button('percent', l10n.budgetSplitPercent, Icons.percent_rounded),
          const SizedBox(width: AmaterasuSpacing.sm),
          button(
            'parts',
            l10n.budgetSplitParts,
            (amaterasuRoundedIconsEnabled
                ? Icons.pie_chart_rounded
                : Icons.pie_chart_outline),
          ),
        ],
      ),
    );
  }
}
