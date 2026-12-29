// "Aggiungi all'itinerario" dalle card (1.84.0): sezioni nuove (trasporti,
// prenotazioni, ristoranti, luoghi salvati) e bucket list (ok del
// proprietario). Stessa logica del "+" dell'Itinerario: se l'elemento ha le
// sue date le voci nascono subito (un trasporto: una per parte), altrimenti
// lo stesso editor con giorno e ora facoltativa; sempre in fondo al giorno.
// Una sola lettura, al tocco.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/features/trips/map/trip_map_sources.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../data/trip_itinerary_repository.dart';
import '../models/trip_itinerary_logic.dart';
import '../models/trip_itinerary_day_memory.dart';
import 'trip_itinerary_editor.dart';

Future<void> addElementToTripItinerary(
  BuildContext context, {
  required String tripId,
  required TripSearchSection section,
  required String refId,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final router = GoRouter.maybeOf(context);
  final container = ProviderScope.containerOf(context, listen: false);
  void say(String text, {bool open = false}) => showAmaterasuMessageOn(
    messenger,
    text,
    actionLabel: open && router != null ? l10n.itineraryOpen : null,
    onAction: open && router != null
        ? () => router.go('/trips/$tripId/itinerary')
        : null,
  );
  try {
    // A short listening while reading: unlistened providers stay paused.
    final sub = container.listen(tripProvider(tripId).future, (_, _) {});
    final trip = await sub.read();
    sub.close();
    if (trip == null ||
        TripItineraryLogic.undated(trip.startDate, trip.endDate)) {
      return say(l10n.itineraryNoDates);
    }
    final days = TripItineraryLogic.days(trip.startDate, trip.endDate);
    final data = await container.read(tripMapLoaderProvider)(tripId);
    final element = data.catalog
        .where((c) => c.section == section && c.refId == refId)
        .firstOrNull;
    if (element == null) return say(l10n.sectionsSaveError);
    final store = container.read(tripItineraryStoreProvider);
    final existing = await store.watch(tripId).first;
    if (existing.any((i) => i.section == section && i.refId == refId)) {
      return say(l10n.itineraryAlreadyIn, open: true);
    }
    var items = element.newItems(
      tripId: tripId,
      uid: container.read(tripSearchUidProvider) ?? '',
      fallbackDay: TripItineraryDayMemory.pick(tripId, days, DateTime.now()),
    );
    if (!element.dated) {
      if (!context.mounted) return;
      final edited = await editTripItineraryItem(
        context,
        item: items.single,
        days: days,
      );
      if (edited == null) return;
      items = [edited];
    }
    final repo = container.read(tripItineraryRepositoryProvider);
    for (final i in TripItineraryLogic.atEnd(existing, items)) {
      await repo.save(i);
    }
    TripItineraryDayMemory.rememberAdded(tripId, [
      for (final i in items) i.day,
    ]);
    say(l10n.itineraryAdded, open: true);
  } catch (_) {
    say(l10n.sectionsSaveError);
  }
}
