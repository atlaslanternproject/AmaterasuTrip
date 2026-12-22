// Dati delle Statistiche (tappa 3b), letti una volta all'apertura della
// pagina con le letture esistenti: alloggi, trasporti, ristoranti, luoghi
// e spese condivise in cui partecipo, con i totali del modulo condiviso
// del budget (stessi tassi, stessi filtri predefiniti del cruscotto) e
// nella stessa valuta del budget: quella di Aspetto, altrimenti del viaggio.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/budget/data/budget_fresh_snapshot.dart';
import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_category_totals.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_filters.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'trip_stats_planned.dart';
import 'package:amaterasutrip/features/trips/restaurants/providers/trip_restaurants_provider.dart';
import 'package:amaterasutrip/features/trips/saved_places/models/trip_saved_place.dart';
import 'package:amaterasutrip/features/trips/saved_places/providers/trip_saved_places_provider.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';

/// Shared expenses of the budget, already converted to [currency].
class TripStatsExpenses {
  const TripStatsExpenses({
    required this.currency,
    required this.totals,
    required this.customCategories,
    required this.names,
    this.spentById = const {},
    this.unconvertedIds = const {},
  });

  final String currency;
  final BudgetCategoryTotals totals;
  final Map<String, String> customCategories;

  /// Username of each traveler (the budget's shared name list).
  final Map<String, String> names;

  /// Total of each expense in [currency] (Previsto e speso).
  final Map<String, int> spentById;

  /// Expenses whose total has no rate to [currency].
  final Set<String> unconvertedIds;
}

class TripStatsData {
  const TripStatsData({
    this.stays = const [],
    this.transports = const [],
    this.restaurants = const [],
    this.places = const [],
    this.reservations = const [],
    this.expenses,
    this.estimateRates = const {},
  });

  final List<TripStay> stays;
  final List<TripTransport> transports;
  final List<TripRestaurant> restaurants;
  final List<TripSavedPlace> places;
  final List<TripReservation> reservations;

  /// Rate of each estimate currency to the budget one (latest).
  final Map<String, BudgetFxQuote?> estimateRates;

  /// Null when the budget cannot be read now (the rest still shows).
  final TripStatsExpenses? expenses;
}

typedef TripStatsExpensesLoader =
    Future<TripStatsExpenses?> Function(String tripId);

/// Shared expenses with the totals of the budget module, or null when
/// the budget cannot be read now (Statistics and the trip home).
final tripStatsExpensesLoaderProvider = Provider<TripStatsExpensesLoader>(
  (ref) => (tripId) async {
    try {
      final api = ref.read(tripStaysBudgetApiProvider(tripId));
      // Same currency as the budget page (Appearance, else the trip one).
      final currency =
          ref.read(amaterasuAppearanceProvider).shownCurrency ??
          await api.tripCurrency();
      final now = DateTime.now();
      const filters = BudgetExpenseFilters();
      // Nono giro, blocco A (G14, G15): the server answer, not the copy
      // on the device (it misses the expense just created).
      final docs =
          (amaterasuDatiGiustiEnabled
                  ? await budgetFreshSnapshot(api.sharedExpenses())
                  : await api.sharedExpenses().first)
              .docs
              .where((doc) => filters.matches(doc.data(), now))
              .toList();
      final quotes = await budgetCategoryQuotes(
        docs,
        currency,
        BudgetFxService(),
      );
      final spentById = <String, int>{};
      final unconverted = <String>{};
      for (final doc in docs) {
        final total = doc.data()['snapshot'] is Map
            ? (doc.data()['snapshot'] as Map)['total']
            : null;
        final minor = total is Map ? total['minorUnits'] : null;
        final from = total is Map ? total['currency']?.toString() : null;
        if (minor is! int || from == null) continue;
        final v = BudgetFxService.convertMinor(
          minor,
          from,
          currency,
          quotes[doc.id],
        );
        v == null ? unconverted.add(doc.id) : spentById[doc.id] = v;
      }
      return TripStatsExpenses(
        spentById: spentById,
        unconvertedIds: unconverted,
        currency: currency,
        totals: BudgetCategoryTotals.compute(
          docs,
          currency,
          quotes,
          api.currentUid,
        ),
        customCategories: await api.budgetCategories().first,
        names: await api.travelerNameMap,
      );
    } catch (_) {
      return null;
    }
  },
);

typedef TripStatsLoader = Future<TripStatsData> Function(String tripId);

final tripStatsLoaderProvider = Provider<TripStatsLoader>(
  (ref) => (tripId) async {
    final stays = ref.read(tripStaysRepositoryProvider).watch(tripId).first;
    final transports = ref
        .read(tripTransportsStoreProvider)
        .watch(tripId)
        .first;
    final restaurants = ref
        .read(tripRestaurantsStoreProvider)
        .watch(tripId)
        .first;
    final places = ref.read(tripSavedPlacesStoreProvider).watch(tripId).first;
    // Optional (Previsto e speso): the rest shows without it.
    final reservations = Future(
      () => ref.read(tripReservationsStoreProvider).watch(tripId).first,
    ).catchError((Object _) => <TripReservation>[]);
    final expenses = await ref.read(tripStatsExpensesLoaderProvider)(tripId);
    final base = TripStatsData(
      stays: await stays,
      transports: await transports,
      restaurants: await restaurants,
      places: await places,
      reservations: await reservations,
      expenses: expenses,
    );
    return base.withEstimateRates(
      await tripStatsEstimateRates(base, BudgetFxService()),
    );
  },
);

/// Read once when the page opens; kept while it is open.
final tripStatsProvider = FutureProvider.autoDispose
    .family<TripStatsData, String>(
      (ref, tripId) => ref.watch(tripStatsLoaderProvider)(tripId),
    );
