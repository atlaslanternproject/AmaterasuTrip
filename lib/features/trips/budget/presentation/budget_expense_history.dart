// Storico delle operazioni di una spesa nel dialogo dei dettagli.

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../calculations/budget_money_formatter.dart';
import '../data/budget_fx_service.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'budget_api.dart';
import 'budget_dialog_chrome.dart';
import 'budget_history_view.dart';
import 'budget_people.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_l10n.dart';

class BudgetExpenseHistory extends StatelessWidget {
  const BudgetExpenseHistory({
    super.key,
    required this.api,
    required this.expenseId,
    required this.private,
    this.expense,
    this.displayCurrency,
  });

  final BudgetApi api;
  final String expenseId;
  final bool private;

  /// The expense document, used for names recorded in it (B8.6).
  final Map<String, dynamic>? expense;

  /// Currency of the page (1.110.1): recorded amounts in another currency
  /// are labelled "Originale".
  final String? displayCurrency;

  String money(dynamic raw, [String? originalLabel]) {
    if (raw is! Map ||
        raw['currency'] is! String ||
        raw['minorUnits'] is! int) {
      return '—';
    }
    try {
      final text = BudgetMoneyFormatter.format(
        raw['minorUnits'] as int,
        raw['currency'] as String,
      );
      final shown = displayCurrency;
      return originalLabel == null || shown == null || shown == raw['currency']
          ? text
          : '$originalLabel: $text';
    } on ArgumentError {
      return "${raw['minorUnits']} · ${raw['currency']}";
    }
  }

  @override
  Widget build(BuildContext context) {
    final it = Localizations.localeOf(context).languageCode == 'it';
    final l10n = AppLocalizations.of(context)!;
    // Quinto giro, blocco G: in the same box as the other sections.
    Widget frame(List<Widget> children) => amaterasuSpeseTavoleEnabled
        ? BudgetDialogChrome.section(
            title: l10n.b86ExpenseHistory,
            icon: Icons.history_rounded,
            children: children,
          )
        : ExpansionTile(
            title: Text(l10n.b86ExpenseHistory),
            children: children,
          );
    return frame([
      // B8.6: every operation, including reimbursements, decisions,
      // debt closures and cancellations.
      BudgetHistoryList(api: api, expenseId: expenseId, private: private),
      const Divider(),
      FutureBuilder<Map<String, String>>(
        future: api.travelerNameMap.catchError(
          (Object _) => <String, String>{},
        ),
        builder: (context, namesResult) {
          final live = namesResult.data ?? const <String, String>{};
          String person(Object? uid) => uid is String
              ? BudgetPeople.name(
                  uid,
                  live: live,
                  expense: expense,
                  fallback: l10n.b86FormerTraveler,
                )
              : '—';
          return Column(
            children: [
              for (final collection in ['revisions', 'fxRateChanges'])
                StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                  stream: api.expenseRecords(
                    expenseId,
                    private: private,
                    collection: collection,
                  ),
                  builder: (context, result) {
                    if (result.hasError) {
                      return Text(budgetL10n(it).btHistHistoryUnavailable);
                    }
                    if (!result.hasData) {
                      return const AmaterasuLoader();
                    }
                    return Column(
                      children: [
                        for (final doc in result.data!.docs)
                          Builder(
                            builder: (context) {
                              final entry = doc.data();
                              final timestamp = entry['createdAt'];
                              final date = timestamp is Timestamp
                                  ? timestamp.toDate()
                                  : null;
                              final local = MaterialLocalizations.of(context);
                              final actor = person(entry['actorUid']);
                              final stamp = date == null
                                  ? '—'
                                  : '${AmaterasuDates.day(context, date)} ${local.formatTimeOfDay(TimeOfDay.fromDateTime(date))}';
                              if (collection == 'fxRateChanges') {
                                final before = BudgetFxQuote.fromLocked(
                                  entry['previous'],
                                );
                                final next = BudgetFxQuote.fromLocked(
                                  entry['next'],
                                );
                                return ListTile(
                                  title: Text(
                                    '${next?.base}/${next?.quote} · ${before?.rate ?? "—"} → ${next?.rate ?? "—"}',
                                  ),
                                  subtitle: Text(
                                    '$stamp · $actor\n${entry['reason'] ?? ""}',
                                  ),
                                );
                              }
                              final snapshot = entry['snapshot'];
                              if (snapshot is! Map) {
                                return const SizedBox.shrink();
                              }
                              final details = <String>['$stamp · $actor'];
                              for (final key in ['shares', 'advances']) {
                                final values = snapshot[key];
                                if (values is! Map) continue;
                                final label = key == 'shares'
                                    ? (budgetL10n(it).btHistShare)
                                    : (budgetL10n(it).btHistAdvance);
                                for (final value in values.entries) {
                                  details.add(
                                    '$label · ${person(value.key)} · ${money(value.value, budgetL10n(it).btAmountOriginal)}',
                                  );
                                }
                              }
                              final accounts = entry['accountPayments'];
                              if (accounts is List) {
                                for (final payment
                                    in accounts.whereType<Map>()) {
                                  final currency = payment['accountCurrency'];
                                  final debit = payment['accountDebitMinor'];
                                  details.add(
                                    '${budgetL10n(it).btHistAccount} · ${person(payment['payerUid'])} · ${debit == null ? currency : money({'currency': currency, 'minorUnits': debit})}',
                                  );
                                }
                              }
                              return ListTile(
                                title: Text(
                                  '${budgetL10n(it).btHistRevision} ${entry['number']} · ${money(snapshot['total'], budgetL10n(it).btAmountOriginal)}',
                                ),
                                subtitle: Text(details.join('\n')),
                              );
                            },
                          ),
                      ],
                    );
                  },
                ),
            ],
          );
        },
      ),
    ]);
  }
}
