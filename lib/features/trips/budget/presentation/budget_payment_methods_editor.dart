// Editor dei metodi di pagamento di una spesa o di un rimborso
// (contanti, carta, bonifico, altro).

import 'package:flutter/material.dart';

import '../models/budget_payment_allocation.dart';
import 'budget_money_input.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_l10n.dart';

class BudgetPaymentMethodsEditor extends StatefulWidget {
  const BudgetPaymentMethodsEditor({
    super.key,
    required this.currency,
    required this.payerUid,
    required this.enabled,
    required this.onChanged,
    this.showAccount = false,
  });

  final bool showAccount;
  final String currency;
  final String payerUid;
  final bool enabled;
  final ValueChanged<List<BudgetPaymentAllocation>> onChanged;

  @override
  State<BudgetPaymentMethodsEditor> createState() =>
      _BudgetPaymentMethodsEditorState();
}

class _PaymentRow {
  final account = TextEditingController();
  final debit = TextEditingController();
  final amount = TextEditingController();
  final other = TextEditingController();
  BudgetPaymentMethod method = BudgetPaymentMethod.cash;

  void dispose() {
    account.dispose();
    debit.dispose();
    amount.dispose();
    other.dispose();
  }
}

class _BudgetPaymentMethodsEditorState
    extends State<BudgetPaymentMethodsEditor> {
  final List<_PaymentRow> _rows = [];

  void _notify() {
    final values = <BudgetPaymentAllocation>[];
    for (final row in _rows) {
      int minorUnits;
      try {
        minorUnits = BudgetMoneyInput.parse(row.amount.text, widget.currency);
      } catch (_) {
        minorUnits = 0;
      }
      final account = row.account.text.trim().toUpperCase();
      int? debit;
      if (row.debit.text.trim().isNotEmpty) {
        try {
          debit = BudgetMoneyInput.parse(row.debit.text, account);
        } on ArgumentError {
          debit = 0;
        } on FormatException {
          debit = 0;
        }
      }
      values.add(
        BudgetPaymentAllocation(
          payerUid: widget.payerUid,
          method: row.method,
          accountCurrency: account.isEmpty ? null : account,
          accountDebitMinor: debit,
          minorUnits: minorUnits,
          otherLabel: row.method == BudgetPaymentMethod.other
              ? row.other.text
              : null,
        ),
      );
    }
    widget.onChanged(values);
  }

  void _add() {
    setState(() => _rows.add(_PaymentRow()));
    _notify();
  }

  void _remove(_PaymentRow row) {
    setState(() => _rows.remove(row));
    row.dispose();
    _notify();
  }

  @override
  void dispose() {
    for (final row in _rows) {
      row.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final it = Localizations.localeOf(context).languageCode == 'it';
    final labels = <BudgetPaymentMethod, String>{
      BudgetPaymentMethod.cash: budgetL10n(it).btMethodsCash,
      BudgetPaymentMethod.card: budgetL10n(it).btMethodsCard,
      BudgetPaymentMethod.bankTransfer: budgetL10n(it).btMethodsBankTransfer,
      BudgetPaymentMethod.paypal: 'PayPal',
      BudgetPaymentMethod.satispay: 'Satispay',
      BudgetPaymentMethod.other: budgetL10n(it).btMethodsOther,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          budgetL10n(it).btMethodsPaymentMethods,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        Text(
          budgetL10n(it).btMethodsRecordHowYouPaid,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        for (final row in _rows)
          Padding(
            padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
            child: Container(
              padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
              decoration: BoxDecoration(
                color: const Color(0xFF2C211C),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AmaterasuColors.borderStrong),
              ),
              child: Column(
                children: [
                  DropdownButtonFormField<BudgetPaymentMethod>(
                    initialValue: row.method,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: budgetL10n(it).btMethodsMethod,
                      border: const OutlineInputBorder(),
                    ),
                    items: [
                      for (final item in labels.entries)
                        DropdownMenuItem(
                          value: item.key,
                          child: Text(item.value),
                        ),
                    ],
                    onChanged: widget.enabled
                        ? (value) {
                            if (value == null) return;
                            setState(() => row.method = value);
                            _notify();
                          }
                        : null,
                  ),
                  const SizedBox(height: AmaterasuSpacing.legacy10),
                  TextField(
                    controller: row.amount,
                    enabled: widget.enabled,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: budgetL10n(it).btMethodsAmountPaid,
                      suffixText: widget.currency,
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (_) => _notify(),
                  ),
                  if (widget.showAccount) ...[
                    TextField(
                      controller: row.account,
                      enabled: widget.enabled,
                      maxLength: 3,
                      textCapitalization: TextCapitalization.characters,
                      decoration: InputDecoration(
                        labelText: budgetL10n(it).btMethodsAccountCurrencyEG,
                      ),
                      onChanged: (_) => _notify(),
                    ),
                    TextField(
                      controller: row.debit,
                      enabled: widget.enabled,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: budgetL10n(it).btMethodsActualAccountDebitIf,
                      ),
                      onChanged: (_) => _notify(),
                    ),
                  ],
                  if (row.method == BudgetPaymentMethod.other) ...[
                    const SizedBox(height: AmaterasuSpacing.legacy10),
                    TextField(
                      controller: row.other,
                      enabled: widget.enabled,
                      maxLength: 40,
                      decoration: InputDecoration(
                        labelText: budgetL10n(it).btMethodsMethodDescription,
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (_) => _notify(),
                    ),
                  ],
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: widget.enabled ? () => _remove(row) : null,
                      icon: const Icon(Icons.delete_outline_rounded),
                      label: Text(budgetL10n(it).btActionRemove),
                    ),
                  ),
                ],
              ),
            ),
          ),
        OutlinedButton.icon(
          onPressed: widget.enabled ? _add : null,
          icon: const Icon(Icons.add_rounded),
          label: Text(budgetL10n(it).btMethodsAddMethod),
        ),
      ],
    );
  }
}
