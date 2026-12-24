// Riepilogo personale dei conti: quanto devi, quanto ti devono
// e i movimenti tra viaggiatori.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import 'budget_api.dart';
import 'budget_display_amount.dart';
import 'budget_people.dart';
import '../calculations/budget_snapshot_debts.dart';
import '../calculations/budget_user_balances.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_settle_up.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_situation.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_situation_tiles.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

part 'budget_user_settlement_summary_models.dart';
part 'budget_user_settlement_summary_data.dart';

class BudgetUserSettlementSummary extends StatefulWidget {
  const BudgetUserSettlementSummary({
    super.key,
    required this.api,
    required this.displayCurrency,
    this.onConti,
  });

  final BudgetApi api;
  final String displayCurrency;

  /// Giro 2 (tavola SpeseHome): when set, only the two tiles of "La tua
  /// situazione" and the Conti button, which calls it.
  final VoidCallback? onConti;

  @override
  State<BudgetUserSettlementSummary> createState() =>
      _BudgetUserSettlementSummaryState();
}

class _BudgetUserSettlementSummaryState
    extends State<BudgetUserSettlementSummary> {
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _expensesSub;

  final _refundSubs =
      <String, StreamSubscription<QuerySnapshot<Map<String, dynamic>>>>{};

  final _expenses = <String, Map<String, dynamic>>{};
  final _refunds = <String, List<Map<String, dynamic>>>{};
  final _loadedRefundIds = <String>{};

  late Future<Map<String, String>> _names;

  bool _loading = true;
  bool _showMovements = false;
  String? _error;

  static const _cream = AmaterasuColors.textPrimary;
  static const _muted = AmaterasuColors.textSecondary;
  static const _gold = AmaterasuColors.accentGold;

  @override
  void initState() {
    super.initState();
    _names = widget.api.travelerNameMap;
    _listen();
  }

  @override
  void didUpdateWidget(covariant BudgetUserSettlementSummary oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.api.tripId != widget.api.tripId) {
      _expensesSub?.cancel();
      for (final sub in _refundSubs.values) {
        sub.cancel();
      }
      _refundSubs.clear();
      _refunds.clear();
      _expenses.clear();
      _loadedRefundIds.clear();
      _loading = true;
      _error = null;
      _names = widget.api.travelerNameMap;
      _listen();
    }
  }

  @override
  void dispose() {
    _expensesSub?.cancel();
    for (final sub in _refundSubs.values) {
      sub.cancel();
    }
    super.dispose();
  }

  // TODO(audit): build di ~421 righe: estrarre sezioni in widget dedicati (stesso aspetto).
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_error != null) {
      return Text(
        l10n.budgetBalanceLoadError,
        style: const TextStyle(color: _muted),
      );
    }

    if (_loading || !_expenses.keys.every(_loadedRefundIds.contains)) {
      return const Padding(
        padding: EdgeInsets.all(AmaterasuSpacing.legacy14),
        child: AmaterasuLoader(),
      );
    }

    return FutureBuilder<Map<String, String>>(
      future: _names,
      builder: (context, namesResult) {
        if (namesResult.hasError) {
          return Text(
            l10n.budgetNamesUnavailable,
            style: const TextStyle(color: _muted),
          );
        }

        if (!namesResult.hasData) {
          return const AmaterasuLoader();
        }

        final names = namesResult.data!;
        final uid = widget.api.currentUid;

        final balances = BudgetUserBalances.compute(
          expenses: _expenses,
          refunds: _refunds,
          uid: uid,
        );
        final onConti = widget.onConti;
        if (onConti != null) {
          return SpeseV2SituationTiles(
            balances: balances,
            onConti: onConti,
            alone: names.length <= 1,
          );
        }
        final incoming = balances.incoming;
        final outgoing = balances.outgoing;
        final incomingPending = balances.incomingPending;
        final outgoingPending = balances.outgoingPending;
        final movements = <_Movement>[];

        for (final expense in _expenses.entries) {
          final data = expense.value;
          final snapshot = _asMap(data['snapshot']);
          final currency =
              _asMap(snapshot['total'])['currency']?.toString() ?? 'EUR';
          final refunds = _refunds[expense.key] ?? [];

          for (final refund in refunds) {
            final debtor = refund['debtorUid']?.toString() ?? '';
            final creditor = refund['creditorUid']?.toString() ?? '';
            final amount = refund['minorUnits'];

            if (debtor != uid && creditor != uid) continue;
            if (amount is! int || amount <= 0) continue;

            final timestamp = refund['createdAt'];
            movements.add(
              _Movement(
                debtor: debtor,
                creditor: creditor,
                amount: amount,
                currency: currency,
                status: refund['status']?.toString() ?? 'pending',
                date: timestamp is Timestamp ? timestamp.toDate() : null,
                expense: data,
                expenseTitle: data['title']?.toString() ?? '',
              ),
            );
          }
        }

        movements.sort((a, b) {
          final aDate = a.date;
          final bDate = b.date;
          if (aDate == null && bDate == null) return 0;
          if (aDate == null) return 1;
          if (bDate == null) return -1;
          return bDate.compareTo(aDate);
        });

        Widget balanceGroup(
          String title,
          String emptyText,
          Map<String, Map<String, int>> amounts,
          Map<String, Map<String, int>> pending, {
          required IconData icon,
          required bool incomingBalance,
        }) {
          final rows = BudgetUserBalances.rows(amounts);

          final accent = incomingBalance
              ? AmaterasuColors.accentGold
              : AmaterasuColors.accentOrange;

          return Container(
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            decoration: BoxDecoration(
              color: AmaterasuColors.surfaceTooltip,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF543A2E)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFF442D23),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(icon, color: accent, size: 21),
                    ),
                    const SizedBox(width: AmaterasuSpacing.legacy11),
                    Expanded(child: _heading(title)),
                    Text(
                      '${rows.length}',
                      style: const TextStyle(color: _muted, fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: AmaterasuSpacing.legacy15),
                if (rows.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AmaterasuSpacing.sm2,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle_outline_rounded,
                          color: _muted,
                          size: 18,
                        ),
                        const SizedBox(width: AmaterasuSpacing.sm),
                        Expanded(
                          child: Text(
                            emptyText,
                            style: const TextStyle(color: _muted),
                          ),
                        ),
                      ],
                    ),
                  ),
                for (final row in rows) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AmaterasuSpacing.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                _person(row.person, names),
                                style: const TextStyle(
                                  color: _cream,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: AmaterasuSpacing.sm),
                            Flexible(
                              child: BudgetDisplayAmount(
                                minorUnits: row.value,
                                originalCurrency: row.currency,
                                displayCurrency: widget.displayCurrency,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        if ((pending[row.currency]?[row.person] ?? 0) > 0)
                          Padding(
                            padding: const EdgeInsets.only(
                              top: AmaterasuSpacing.legacy5,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.budgetPendingConfirmation,
                                  style: const TextStyle(
                                    color: _muted,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: AmaterasuSpacing.xs),
                                BudgetDisplayAmount(
                                  minorUnits:
                                      pending[row.currency]![row.person]!,
                                  originalCurrency: row.currency,
                                  displayCurrency: widget.displayCurrency,
                                  fontSize: 13,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const Divider(color: AmaterasuColors.borderStrong, height: 1),
                ],
              ],
            ),
          );
        }

        String statusText(String status) {
          switch (status) {
            case 'confirmed':
              return l10n.budgetMovementConfirmed;
            case 'rejected':
              return l10n.budgetMovementRejected;
            case BudgetSnapshotDebts.writtenOff:
              return l10n.b86Closed;
            case BudgetSnapshotDebts.voided:
              return l10n.btPaidVoided;
            default:
              return l10n.budgetMovementPending;
          }
        }

        return Card(
          color: AmaterasuColors.surfaceRaised,
          elevation: 0,
          margin: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.sm),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: AmaterasuColors.borderStrong),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AmaterasuSpacing.legacy18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Spese v2, passo 3: situazione e Conti più corti in cima.
                if (amaterasuSpeseV2Enabled) ...[
                  SpeseV2Situation(
                    balances: balances,
                    transfers: speseV2SettleUp(
                      expenses: _expenses,
                      refunds: _refunds,
                    ),
                    names: names,
                    tripId: widget.api.tripId,
                  ),
                  const Divider(
                    color: AmaterasuColors.borderStrong,
                    height: 30,
                  ),
                ],
                // Settimo giro (SpeseConti): no second "La tua situazione"
                // under the one of the summary above.
                if (!(amaterasuModuliAllineatiEnabled &&
                    amaterasuSpeseV2Enabled)) ...[
                  Text(
                    l10n.budgetYourBalance,
                    style: const TextStyle(
                      color: _cream,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AmaterasuSpacing.legacy20),
                ],
                if (BudgetUserBalances.rows(incoming).isEmpty &&
                    BudgetUserBalances.rows(outgoing).isEmpty)
                  Row(
                    key: const Key('budget-even'),
                    children: [
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        color: _gold,
                        size: 20,
                      ),
                      const SizedBox(width: AmaterasuSpacing.sm),
                      Expanded(
                        child: Text(
                          l10n.budgetEven,
                          style: const TextStyle(color: _cream),
                        ),
                      ),
                    ],
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final wide = constraints.maxWidth >= 680;
                      final cardWidth = wide
                          ? (constraints.maxWidth - 12) / 2
                          : constraints.maxWidth;

                      return Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          SizedBox(
                            width: cardWidth,
                            child: balanceGroup(
                              l10n.budgetOthersOweYou,
                              l10n.budgetNothingToReceive,
                              incoming,
                              incomingPending,
                              icon: Icons.south_west_rounded,
                              incomingBalance: true,
                            ),
                          ),
                          SizedBox(
                            width: cardWidth,
                            child: balanceGroup(
                              l10n.budgetYouOwe,
                              l10n.budgetNothingToPay,
                              outgoing,
                              outgoingPending,
                              icon: Icons.north_east_rounded,
                              incomingBalance: false,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                // Spese v2: niente storico qui, resta nell'Audit Trail.
                if (!amaterasuSpeseV2Enabled) ...[
                  const Divider(
                    color: AmaterasuColors.borderStrong,
                    height: 30,
                  ),
                  InkWell(
                    onTap: () {
                      setState(() => _showMovements = !_showMovements);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AmaterasuSpacing.xs,
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.history_rounded,
                            color: _gold,
                            size: 22,
                          ),
                          const SizedBox(width: AmaterasuSpacing.legacy10),
                          Expanded(
                            child: Text(
                              l10n.budgetMovementHistory,
                              style: const TextStyle(
                                color: _cream,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Icon(
                            _showMovements
                                ? (amaterasuRoundedIconsEnabled
                                      ? Icons.expand_less_rounded
                                      : Icons.expand_less)
                                : (amaterasuRoundedIconsEnabled
                                      ? Icons.expand_more_rounded
                                      : Icons.expand_more),
                            color: _gold,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (_showMovements) ...[
                    const SizedBox(height: AmaterasuSpacing.sm2),
                    if (movements.isEmpty)
                      Text(
                        l10n.budgetNoMovements,
                        style: const TextStyle(color: _muted),
                      ),
                    for (final movement in movements) ...[
                      Text(
                        '${_person(movement.debtor, names)} → '
                        '${_person(movement.creditor, names)}',
                        style: const TextStyle(
                          color: _cream,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.xs),
                      Text(
                        movement.expenseTitle,
                        style: const TextStyle(color: _muted),
                      ),
                      const SizedBox(height: AmaterasuSpacing.xs),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              statusText(movement.status),
                              style: const TextStyle(color: _muted),
                            ),
                          ),
                          Flexible(
                            child: BudgetDisplayAmount(
                              expense: movement.expense,
                              minorUnits: movement.amount,
                              originalCurrency: movement.currency,
                              displayCurrency: widget.displayCurrency,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const Divider(
                        color: AmaterasuColors.borderStrong,
                        height: 22,
                      ),
                    ],
                  ],
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
