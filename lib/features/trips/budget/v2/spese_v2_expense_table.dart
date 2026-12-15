// Spese v2, passo 4b (computer): le spese in tabella (data, spesa,
// categoria, importo, stato), con gli stessi filtri e lo stesso ordine
// dell'elenco a schede. Solo lettura: modifiche e rimborsi restano nelle
// schede.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_picker.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_day.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_filters.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_l10n.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class SpeseV2ExpenseTable extends StatelessWidget {
  const SpeseV2ExpenseTable({
    super.key,
    required this.api,
    required this.private,
    required this.filters,
    this.categoryNames = const {},
  });

  final BudgetApi api;
  final bool private;
  final BudgetExpenseFilters filters;
  final Map<String, String> categoryNames;

  static const _head = TextStyle(
    color: AmaterasuColors.textSecondary,
    fontSize: AmaterasuTextSize.label,
    fontWeight: FontWeight.w700,
  );
  static const _cell = TextStyle(
    color: AmaterasuColors.textPrimary,
    fontSize: AmaterasuTextSize.bodySmall,
  );

  static Widget _pad(String text, TextStyle style, {bool end = false}) =>
      Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AmaterasuSpacing.sm,
          horizontal: AmaterasuSpacing.sm,
        ),
        child: Text(
          text,
          style: style,
          textAlign: end ? TextAlign.end : TextAlign.start,
          overflow: TextOverflow.ellipsis,
        ),
      );

  static String _status(String status, bool it) => switch (status) {
    'paid' => budgetL10n(it).btListPaid,
    'planned' => budgetL10n(it).btStatusPlanned,
    'outstanding' => budgetL10n(it).btStatusOutstanding,
    _ => budgetL10n(it).btListStatusUnavailable,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final it = Localizations.localeOf(context).languageCode == 'it';
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: private ? api.privateExpenses() : api.sharedExpenses(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _pad(budgetL10n(it).btUnableToLoadExpenses, _head);
        }
        if (!snapshot.hasData) return const Center(child: AmaterasuLoader());
        final docs =
            snapshot.data!.docs
                .where((d) => filters.matches(d.data(), DateTime.now()))
                .toList()
              ..sort((a, b) => filters.compare(a.data(), b.data()));
        if (docs.isEmpty) {
          return _pad(budgetL10n(it).btListNoExpensesToDisplay, _head);
        }
        const line = BoxDecoration(
          border: Border(bottom: BorderSide(color: AmaterasuColors.border)),
        );
        return Table(
          key: const Key('spese-v2-table'),
          columnWidths: const {
            0: IntrinsicColumnWidth(),
            1: FlexColumnWidth(3),
            2: FlexColumnWidth(2),
            3: IntrinsicColumnWidth(),
            4: IntrinsicColumnWidth(),
          },
          children: [
            TableRow(
              decoration: line,
              children: [
                _pad(l10n.speseTableDate, _head),
                _pad(l10n.speseName, _head),
                _pad(l10n.speseCategory, _head),
                _pad(l10n.speseAmount, _head, end: true),
                _pad(l10n.speseTableStatus, _head),
              ],
            ),
            for (final doc in docs) _row(context, doc.data(), it, line),
          ],
        );
      },
    );
  }

  TableRow _row(
    BuildContext context,
    Map<String, dynamic> data,
    bool it,
    BoxDecoration line,
  ) {
    final snap = data['snapshot'] is Map
        ? Map<String, dynamic>.from(data['snapshot'] as Map)
        : const <String, dynamic>{};
    final total = snap['total'] is Map
        ? Map<String, dynamic>.from(snap['total'] as Map)
        : const <String, dynamic>{};
    final units = total['minorUnits'];
    final currency = total['currency']?.toString() ?? '';
    final day = budgetExpenseDay(data);
    final category = data['category']?.toString() ?? 'other';
    final title = (data['title']?.toString() ?? '').trim();
    return TableRow(
      decoration: line,
      children: [
        _pad(day == null ? '—' : AmaterasuDates.day(context, day), _cell),
        _pad(title.isEmpty ? budgetL10n(it).btUntitledExpense : title, _cell),
        _pad(
          categoryNames[category] ?? BudgetCategoryPicker.label(category, it),
          _cell,
        ),
        _pad(
          units is int ? BudgetMoneyFormatter.format(units, currency) : '—',
          _cell,
          end: true,
        ),
        _pad(_status(snap['status']?.toString() ?? '', it), _cell),
      ],
    );
  }
}
