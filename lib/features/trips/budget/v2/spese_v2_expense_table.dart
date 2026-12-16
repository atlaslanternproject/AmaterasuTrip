// Spese v2, passo 4b (computer): le spese in tabella (data, spesa,
// categoria, importo, stato), con gli stessi filtri e lo stesso ordine
// dell'elenco a schede. Solo lettura: modifiche e rimborsi restano nelle
// schede. Blocco H: toccando un'intestazione la tabella si ordina per quella
// colonna (di nuovo: al contrario).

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
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_sort_header.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_table_sort.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class SpeseV2ExpenseTable extends StatefulWidget {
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

  @override
  State<SpeseV2ExpenseTable> createState() => _TableState();
}

class _TableState extends State<SpeseV2ExpenseTable> {
  // null = the order of the filters, as in the card list.
  SpeseV2Column? _sort;
  bool _ascending = true;

  void _tap(SpeseV2Column column) => setState(() {
    _ascending = _sort == column ? !_ascending : true;
    _sort = column;
  });

  static const _head = TextStyle(
    color: AmaterasuColors.textSecondary,
    fontSize: AmaterasuTextSize.label,
    fontWeight: FontWeight.w700,
  );
  static final _headOn = _head.copyWith(color: AmaterasuColors.textPrimary);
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

  String _label(SpeseV2Column c, Map<String, dynamic> data, bool it) {
    return switch (c) {
      SpeseV2Column.title => (data['title']?.toString() ?? '').trim(),
      SpeseV2Column.category => _category(data, it),
      SpeseV2Column.status => speseV2StatusLabel(data, it),
      _ => '',
    };
  }

  String _category(Map<String, dynamic> data, bool it) {
    final category = data['category']?.toString() ?? 'other';
    return widget.categoryNames[category] ??
        BudgetCategoryPicker.label(category, it);
  }

  Widget _header(String text, SpeseV2Column column, {bool end = false}) =>
      SpeseV2SortHeader(
        key: Key('spese-v2-sort-${column.name}'),
        label: _pad(text, _sort == column ? _headOn : _head, end: end),
        on: _sort == column,
        ascending: _ascending,
        onTap: () => _tap(column),
        end: end,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final it = Localizations.localeOf(context).languageCode == 'it';
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: widget.private
          ? widget.api.privateExpenses()
          : widget.api.sharedExpenses(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _pad(budgetL10n(it).btUnableToLoadExpenses, _head);
        }
        if (!snapshot.hasData) return const Center(child: AmaterasuLoader());
        final filters = widget.filters;
        final docs =
            snapshot.data!.docs
                .where((d) => filters.matches(d.data(), DateTime.now()))
                .toList()
              ..sort((a, b) => filters.compare(a.data(), b.data()));
        final sort = _sort;
        if (sort != null) {
          // Ties keep the order of the filters.
          final at = {for (var i = 0; i < docs.length; i++) docs[i].id: i};
          docs.sort((a, b) {
            final c = speseV2CompareBy(
              sort,
              a.data(),
              b.data(),
              ascending: _ascending,
              labelOf: (col, d) => _label(col, d, it),
            );
            return c != 0 ? c : at[a.id]!.compareTo(at[b.id]!);
          });
        }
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
                _header(l10n.speseTableDate, SpeseV2Column.date),
                _header(l10n.speseName, SpeseV2Column.title),
                _header(l10n.speseCategory, SpeseV2Column.category),
                _header(l10n.speseAmount, SpeseV2Column.amount, end: true),
                _header(l10n.speseTableStatus, SpeseV2Column.status),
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
    final (currency, units) = speseV2TotalOf(data);
    final day = budgetExpenseDay(data);
    final title = (data['title']?.toString() ?? '').trim();
    return TableRow(
      decoration: line,
      children: [
        _pad(day == null ? '—' : AmaterasuDates.day(context, day), _cell),
        _pad(title.isEmpty ? budgetL10n(it).btUntitledExpense : title, _cell),
        _pad(_category(data, it), _cell),
        _pad(
          units != null ? BudgetMoneyFormatter.format(units, currency) : '—',
          _cell,
          end: true,
        ),
        _pad(_label(SpeseV2Column.status, data, it), _cell),
      ],
    );
  }
}
