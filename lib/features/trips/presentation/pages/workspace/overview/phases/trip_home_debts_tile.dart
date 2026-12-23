// Riquadro "Debiti aperti" (Prima, Durante) e "Conti da saldare" (Dopo)
// della Home del viaggio (1.101.0): saldi personali calcolati con
// BudgetUserBalances, lo stesso calcolo del riepilogo dei conti del budget,
// letti una volta all'apertura; importi con BudgetDisplayAmount nella
// valuta di Aspetto (altrimenti del viaggio), nomi con lo username.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_user_balances.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_display_amount.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_people.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_home_tile.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/budget/data/budget_fresh_snapshot.dart';

class TripHomeDebts {
  const TripHomeDebts({
    required this.balances,
    required this.currency,
    required this.names,
    required this.recorded,
  });

  final BudgetUserBalances balances;

  /// Display currency (Appearance, else the trip one).
  final String currency;
  final Map<String, String> names, recorded;
}

typedef TripHomeDebtsLoader = Future<TripHomeDebts?> Function(String tripId);

final tripHomeDebtsLoaderProvider = Provider<TripHomeDebtsLoader>(
  (ref) => (tripId) async {
    try {
      final api = ref.read(tripStaysBudgetApiProvider(tripId));
      final currency =
          ref.read(amaterasuAppearanceProvider).shownCurrency ??
          await api.tripCurrency();
      // Same expenses as the budget summary: shared, not cancelled.
      final expenses = <String, Map<String, dynamic>>{
        // Nono giro, blocco A: the server answer, like the totals.
        for (final doc
            in (amaterasuDatiGiustiEnabled
                    ? await budgetFreshSnapshot(api.sharedExpenses())
                    : await api.sharedExpenses().first)
                .docs)
          if (doc.data()['lifecycle'] != 'cancelled') doc.id: doc.data(),
      };
      final refunds = <String, List<Map<String, dynamic>>>{
        for (final id in expenses.keys)
          id: [
            for (final r in (await api.reimbursements(id).first).docs) r.data(),
          ],
      };
      return TripHomeDebts(
        balances: BudgetUserBalances.compute(
          expenses: expenses,
          refunds: refunds,
          uid: api.currentUid,
        ),
        currency: currency,
        names: await api.travelerNameMap,
        recorded: BudgetPeople.recordedAll(expenses.values),
      );
    } catch (_) {
      return null;
    }
  },
);

/// Read once when the home opens; kept while it is open.
final tripHomeDebtsProvider = FutureProvider.autoDispose
    .family<TripHomeDebts?, String>(
      (ref, tripId) => ref.watch(tripHomeDebtsLoaderProvider)(tripId),
    );

class TripHomeDebtsTile extends ConsumerWidget {
  const TripHomeDebtsTile({
    super.key,
    required this.tripId,
    required this.after,
  });

  final String tripId;

  /// After the trip the title is "Conti da saldare".
  final bool after;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final d = ref.watch(tripHomeDebtsProvider(tripId)).asData?.value;
    if (d == null) return const SizedBox.shrink();
    final owe = BudgetUserBalances.rows(d.balances.outgoing);
    final owed = BudgetUserBalances.rows(d.balances.incoming);
    String person(String uid) => BudgetPeople.name(
      uid,
      live: d.names,
      recordedNames: d.recorded,
      fallback: l10n.b86FormerTraveler,
    );
    Widget row(String key, String text, String currency, int value) => Padding(
      key: Key(key),
      padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AmaterasuColors.textPrimary),
            ),
          ),
          const SizedBox(width: AmaterasuSpacing.sm),
          Flexible(
            child: BudgetDisplayAmount(
              minorUnits: value,
              originalCurrency: currency,
              displayCurrency: d.currency,
              fontSize: AmaterasuTextSize.body,
            ),
          ),
        ],
      ),
    );
    return TripHomeTile(
      key: const Key('trip-home-debts'),
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.handshake_rounded
          : Icons.handshake_outlined),
      title: after
          // Nono giro, blocco E: one name for the accounts everywhere.
          ? (amaterasuDoppioniEnabled
                ? l10n.speseContiTitle
                : l10n.tripHomeDebtsAfter)
          : (amaterasuFormattatoriEnabled
                ? (amaterasuDoppioniEnabled
                      ? l10n.speseContiTitle
                      : l10n.glossDebtsTitle)
                : l10n.tripHomeDebtsTitle),
      onTap: () => context.go('/trips/$tripId/more/expenses'),
      children: [
        if (owe.isEmpty && owed.isEmpty)
          Text(
            l10n.tripHomeDebtsNone,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        for (final r in owe)
          row(
            'trip-home-owe-${r.person}',
            l10n.tripHomeYouOwe(person(r.person)),
            r.currency,
            r.value,
          ),
        for (final r in owed)
          row(
            'trip-home-owed-${r.person}',
            l10n.tripHomeOwesYou(person(r.person)),
            r.currency,
            r.value,
          ),
      ],
    );
  }
}
