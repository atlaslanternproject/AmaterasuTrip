// Spese v2, passo 4b (computer): le spese in tabella (giorno, spesa,
// categoria, pagato da, stato, totale), con gli stessi filtri e lo stesso
// ordine dell'elenco a schede. Solo lettura: modifiche e rimborsi restano
// nelle schede. Blocco H: toccando un'intestazione la tabella si ordina per
// quella colonna (di nuovo: al contrario). I nomi sono quelli già letti per
// i conti (nessuna lettura in più).

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_api.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_picker.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_filters.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_l10n.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_sort_header.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_table_sort.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';

class SpeseV2ExpenseTable extends StatefulWidget {
  const SpeseV2ExpenseTable({
    super.key,
    required this.api,
    required this.private,
    required this.filters,
    this.categoryNames = const {},
    this.onPick,
    this.pickedId,
  });

  final BudgetApi api;
  final bool private;
  final BudgetExpenseFilters filters;
  final Map<String, String> categoryNames;

  /// Giro 2 (computer): a tap on a row shows the expense in the info
  /// panel; with nothing chosen yet the first row is chosen.
  final void Function(String id, Map<String, dynamic> data)? onPick;
  final String? pickedId;

  @override
  State<SpeseV2ExpenseTable> createState() => _TableState();
}

class _TableState extends State<SpeseV2ExpenseTable> {
  // null = the order of the filters, as in the card list.
  SpeseV2Column? _sort;
  bool _ascending = true;
  late final Future<Map<String, String>> _names = widget.api.travelerNameMap
      .catchError((Object _) => const <String, String>{});

  void _tap(SpeseV2Column column) => setState(() {
    _ascending = _sort == column ? !_ascending : true;
    _sort = column;
  });

  String _label(
    SpeseV2Column c,
    Map<String, dynamic> data,
    bool it,
    Map<String, String> names,
  ) => switch (c) {
    SpeseV2Column.title => amaterasuShownName(
      (data['title']?.toString() ?? '').trim(),
    ),
    SpeseV2Column.category => _category(data['category']?.toString(), it),
    SpeseV2Column.payer => speseV2PayersOf(data, names),
    SpeseV2Column.status => speseV2StatusLabel(data, it),
    _ => '',
  };

  String _category(String? id, bool it) =>
      widget.categoryNames[id ?? 'other'] ??
      BudgetCategoryPicker.label(id ?? 'other', it);

  Widget _header(String text, SpeseV2Column column, {bool end = false}) =>
      SpeseV2SortHeader(
        key: Key('spese-v2-sort-${column.name}'),
        text: text,
        on: _sort == column,
        ascending: _ascending,
        onTap: () => _tap(column),
        end: end,
      );

  @override
  Widget build(BuildContext context) {
    final it = Localizations.localeOf(context).languageCode == 'it';
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: widget.private
          ? widget.api.privateExpenses()
          : widget.api.sharedExpenses(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return speseV2Cell(
            budgetL10n(it).btUnableToLoadExpenses,
            speseV2HeadStyle,
          );
        }
        if (!snapshot.hasData) return const Center(child: AmaterasuLoader());
        return FutureBuilder<Map<String, String>>(
          future: _names,
          builder: (context, names) =>
              _table(context, snapshot.data!.docs, it, names.data ?? const {}),
        );
      },
    );
  }

  Widget _table(
    BuildContext context,
    List<QueryDocumentSnapshot<Map<String, dynamic>>> all,
    bool it,
    Map<String, String> names,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final filters = widget.filters;
    final docs =
        all.where((d) => filters.matches(d.data(), DateTime.now())).toList()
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
          labelOf: (col, d) => _label(col, d, it, names),
        );
        return c != 0 ? c : at[a.id]!.compareTo(at[b.id]!);
      });
    }
    if (docs.isEmpty) {
      return speseV2Cell(
        budgetL10n(it).btListNoExpensesToDisplay,
        speseV2HeadStyle,
      );
    }
    final line = speseV2RowLine();
    final pick = widget.onPick;
    // Giro 20 (punto 7): never a cancelled expense by itself (its detail
    // closes), only the first one still standing.
    final first = docs
        .where((d) => d.data()['lifecycle'] != 'cancelled')
        .firstOrNull;
    if (pick != null && widget.pickedId == null && first != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.pickedId == null) pick(first.id, first.data());
      });
    }
    String cell(SpeseV2Column c, Map<String, dynamic> d) =>
        _label(c, d, it, names);
    return Table(
      key: const Key('spese-v2-table'),
      columnWidths: const {
        0: IntrinsicColumnWidth(),
        1: FlexColumnWidth(3),
        2: FlexColumnWidth(2),
        3: FlexColumnWidth(2),
        4: IntrinsicColumnWidth(),
        5: IntrinsicColumnWidth(),
      },
      children: [
        TableRow(
          decoration: line,
          children: [
            _header(l10n.speseTableDate, SpeseV2Column.date),
            _header(l10n.speseName, SpeseV2Column.title),
            _header(l10n.speseCategory, SpeseV2Column.category),
            _header(l10n.speseTablePaidBy, SpeseV2Column.payer),
            _header(l10n.speseTableStatus, SpeseV2Column.status),
            _header(l10n.speseAmount, SpeseV2Column.amount, end: true),
          ],
        ),
        for (final doc in docs)
          TableRow(
            key: ValueKey('spese-v2-row-${doc.id}'),
            decoration: speseV2RowLine(picked: doc.id == widget.pickedId),
            children: [
              for (final c in SpeseV2Column.values)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: pick == null ? null : () => pick(doc.id, doc.data()),
                  child: speseV2Cell(
                    speseV2Shown(
                      context,
                      c,
                      doc.data(),
                      cell(c, doc.data()),
                      it,
                    ),
                    speseV2CellStyle,
                    end: c == SpeseV2Column.amount,
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
