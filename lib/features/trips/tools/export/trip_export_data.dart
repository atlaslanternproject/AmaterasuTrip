// Dati di "Esporta" (tappa 3): alloggi, trasporti, prenotazioni,
// ristoranti e ricordi (album) letti una volta, solo quando si preme
// "Scarica" o "PDF", con gli stessi store delle sezioni (sola lettura).
// Giro 11, K: anche Bucket list, Checklist e Note CONDIVISE (le private no).

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';

import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_list_item.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/checklists/providers/trip_checklists_provider.dart';
import 'package:amaterasutrip/features/trips/notes/models/trip_note.dart';
import 'package:amaterasutrip/features/trips/notes/providers/trip_notes_provider.dart';
import 'package:amaterasutrip/features/trips/sections/data/trip_bucket_reader.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/memories/providers/trip_memories_provider.dart';
import 'package:amaterasutrip/features/trips/reservations/models/trip_reservation.dart';
import 'package:amaterasutrip/features/trips/reservations/providers/trip_reservations_provider.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'package:amaterasutrip/features/trips/restaurants/providers/trip_restaurants_provider.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/providers/trip_transports_provider.dart';

class TripExportData {
  const TripExportData({
    this.stays = const [],
    this.transports = const [],
    this.reservations = const [],
    this.restaurants = const [],
    this.memories = const [],
    this.shopping = const [],
    this.bucket = const [],
    this.checklists = const [],
    this.notes = const [],
  });

  final List<TripStay> stays;
  final List<TripTransport> transports;
  final List<TripReservation> reservations;
  final List<TripRestaurant> restaurants;
  final List<TripMemory> memories;

  /// Shopping, read only with the costs of the report (blocco C).
  final List<TripShoppingItem> shopping;

  /// Giro 11, K: only with amaterasuCoseSaltateEnabled; shared only.
  final List<BucketListItem> bucket;
  final List<TripChecklist> checklists;
  final List<TripNote> notes;
}

typedef TripExportLoader = Future<TripExportData> Function(String tripId);

final tripExportLoaderProvider = Provider<TripExportLoader>(
  (ref) => (tripId) async {
    final stays = ref.read(tripStaysRepositoryProvider).watch(tripId).first;
    final transports = ref
        .read(tripTransportsStoreProvider)
        .watch(tripId)
        .first;
    final reservations = ref
        .read(tripReservationsStoreProvider)
        .watch(tripId)
        .first;
    final restaurants = ref
        .read(tripRestaurantsStoreProvider)
        .watch(tripId)
        .first;
    final memories = ref.read(tripMemoriesStoreProvider).watch(tripId).first;
    final shopping = amaterasuReportCostiEnabled
        ? ref.read(tripShoppingStoreProvider).watch(tripId).first
        : Future.value(const <TripShoppingItem>[]);
    const k = amaterasuCoseSaltateEnabled;
    final bucket = k
        ? ref.read(tripBucketReaderProvider)(tripId)
        : Future.value(const <BucketListItem>[]);
    final checklists = k
        ? ref.read(tripChecklistsStoreProvider).watch(tripId).first
        : Future.value(const <TripChecklist>[]);
    final notes = k
        ? ref.read(tripNotesStoreProvider).watch(tripId).first
        : Future.value(const <TripNote>[]);
    return TripExportData(
      stays: await stays,
      transports: await transports,
      reservations: await reservations,
      restaurants: await restaurants,
      memories: await memories,
      shopping: await shopping,
      bucket: await bucket,
      checklists: [
        for (final c in await checklists)
          if (!c.isPrivate) c,
      ],
      notes: [
        for (final n in await notes)
          if (!n.isPrivate) n,
      ],
    );
  },
);
