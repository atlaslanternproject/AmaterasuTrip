// Finestra "Imposta budget per categoria" (Budget 2, punti 1-2, 1.109.0):
// un importo facoltativo per categoria nella valuta del viaggio, con lo
// stesso inserimento degli importi del budget (BudgetMoneyInput) e lo
// stile dei suoi dialoghi. Vuoto: nessun previsto per quella categoria.
// Spese v2 (blocco H): sotto il suggerimento il totale previsto, che si
// aggiorna mentre si scrive (somma dei soli importi scritti, in unità
// minime intere).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../calculations/budget_money_formatter.dart';
import '../models/budget_plan.dart';
import 'budget_api.dart';
import 'budget_money_input.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_dialog_frame.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';

Future<void> showBudgetPlanDialog(
  BuildContext context, {
  required BudgetApi api,
  required bool personal,
  required BudgetPlan? initial,
  required List<String> categories,
  required String Function(String category) labelOf,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final currency = initial?.currency ?? await api.tripCurrency();
  if (!context.mounted) return;
  final saved = await showDialog<bool>(
    context: context,
    builder: (_) => _BudgetPlanDialog(
      api: api,
      personal: personal,
      initial: initial,
      currency: currency,
      categories: categories,
      labelOf: labelOf,
    ),
  );
  if (saved == true) {
    showAmaterasuMessageOn(messenger, l10n.sectionsSaved);
  }
}

class _BudgetPlanDialog extends StatefulWidget {
  const _BudgetPlanDialog({
    required this.api,
    required this.personal,
    required this.initial,
    required this.currency,
    required this.categories,
    required this.labelOf,
  });

  final BudgetApi api;
  final bool personal;
  final BudgetPlan? initial;
  final String currency;
  final List<String> categories;
  final String Function(String category) labelOf;

  @override
  State<_BudgetPlanDialog> createState() => _BudgetPlanDialogState();
}

class _BudgetPlanDialogState extends State<_BudgetPlanDialog> {
  late final _fields = {
    for (final c in widget.categories)
      c: TextEditingController(
        text: switch (widget.initial?.categories[c]) {
          final v? => BudgetMoneyInput.plainText(v, widget.currency),
          null => '',
        },
      ),
  };
  String? _error;

  /// Sum of the amounts written so far; the ones not yet valid are skipped.
  int get _total {
    var sum = 0;
    for (final field in _fields.values) {
      if (field.text.trim().isEmpty) continue;
      try {
        sum += BudgetMoneyInput.parse(field.text, widget.currency);
      } on FormatException {
        // Not a valid amount yet: it does not count.
      }
    }
    return sum;
  }

  @override
  void dispose() {
    for (final c in _fields.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final plan = BudgetPlan(
        currency: widget.currency,
        categories: {
          for (final e in _fields.entries)
            if (e.value.text.trim().isNotEmpty)
              e.key: BudgetMoneyInput.parse(e.value.text, widget.currency),
        },
      );
      await widget.api.saveBudgetPlan(plan, personal: widget.personal);
      if (mounted) Navigator.pop(context, true);
    } on FormatException catch (e) {
      setState(() => _error = e.message);
    } catch (_) {
      setState(() => _error = l10n.sectionsSaveError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AmaterasuDialogFrame(
      mood: HikariMoods.form,
      title: Text(
        widget.personal
            ? l10n.budgetPlanPersonalTitle
            : l10n.budgetPlanGroupTitle,
      ),
      content: SizedBox(
        width: 420,
        child: ListView(
          shrinkWrap: true,
          children: [
            Text(l10n.budgetPlanHint(widget.currency)),
            if (amaterasuSpeseV2Enabled)
              Padding(
                padding: const EdgeInsets.only(top: AmaterasuSpacing.legacy10),
                child: Text(
                  l10n.budgetPlanTotal(
                    BudgetMoneyFormatter.format(_total, widget.currency),
                  ),
                  key: const Key('budget-plan-total'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            for (final c in widget.categories)
              Padding(
                padding: const EdgeInsets.only(top: AmaterasuSpacing.legacy10),
                child: TextField(
                  key: Key('budget-plan-field-$c'),
                  controller: _fields[c],
                  onChanged: amaterasuSpeseV2Enabled
                      ? (_) => setState(() {})
                      : null,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: widget.labelOf(c),
                    suffixText: widget.currency,
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: AmaterasuSpacing.legacy10),
                child: Text(_error!),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.sectionsCancel),
        ),
        FilledButton(
          key: const Key('budget-plan-save'),
          onPressed: _save,
          child: Text(l10n.budgetPlanSave),
        ),
      ],
    );
  }
}
