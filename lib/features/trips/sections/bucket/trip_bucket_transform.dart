// Richiamo dalla bucket list (1.124.0): le attività che sono bar,
// ristoranti o caffè vanno in Ristoranti, quelle che sono luoghi (attrazioni,
// zone, città) in Luoghi salvati, come RIFERIMENTI letti dall'attività. Al
// clic "Trasforma in ..." apre l'editor della sezione già compilato (nome,
// luogo, link, categoria) e salva l'elemento con la sua origine; l'attività
// della bucket list non cambia. Nessun inserimento automatico.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_item_type.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_list_item.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/restaurants/editor/trip_restaurant_editor.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/saved_places/editor/trip_saved_place_editor.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'package:amaterasutrip/features/trips/restaurants/providers/trip_restaurants_provider.dart';
import 'package:amaterasutrip/features/trips/saved_places/models/trip_saved_place.dart';
import 'package:amaterasutrip/features/trips/saved_places/models/trip_saved_place_category.dart';
import 'package:amaterasutrip/features/trips/saved_places/providers/trip_saved_places_provider.dart';
import 'package:amaterasutrip/features/trips/sections/data/trip_bucket_reader.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_origin.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';

/// Where a bucket list activity can go.
enum TripBucketTarget { restaurants, savedPlaces }

final _food = RegExp(
  r'ristorant|restaurant|trattori|osteri|pizzeri|bistr|\bbar\b|caff[eè]|'
  r'caf[eé]|coffee|\btea\b|izakaya|ramen|sushi|udon|soba|yakitori|tempura|'
  r'okonomiyaki|takoyaki|gelat|pasticc|bakery|panetteri|pub\b|brewery|'
  r'birreri|enotec|wine bar|kissaten|shokudo|food',
  caseSensitive: false,
);

/// The section an activity belongs to: food words in the name or in its
/// own category -> Ristoranti; attraction, area or city -> Luoghi salvati;
/// otherwise null (the user chooses with the button).
TripBucketTarget? tripBucketTargetOf(BucketListItem item) {
  final text = '${item.name} ${item.customCategory ?? ''}';
  if (_food.hasMatch(text)) return TripBucketTarget.restaurants;
  return switch (item.type) {
    BucketItemType.attraction ||
    BucketItemType.area ||
    BucketItemType.city => TripBucketTarget.savedPlaces,
    _ => null,
  };
}

TripSectionOrigin _origin(BucketListItem item) =>
    TripSectionOrigin(section: 'bucketList', id: item.id);

TripSectionPlace _place(BucketListItem item) => TripSectionPlace(
  name: item.name,
  address: item.address,
  placeId: item.googlePlaceId,
  latitude: item.latitude,
  longitude: item.longitude,
);

/// A new restaurant filled from the activity (not saved yet).
TripRestaurant tripRestaurantFromBucket(BucketListItem item, String uid) =>
    TripRestaurant(
      tripId: item.tripId,
      createdByUid: uid,
      name: item.name,
      place: _place(item),
      notes: item.notes.trim().isEmpty ? null : item.notes.trim(),
      usefulLinks: item.usefulLinks,
      origin: _origin(item),
    );

/// A new saved place filled from the activity (not saved yet).
TripSavedPlace tripSavedPlaceFromBucket(BucketListItem item, String uid) =>
    TripSavedPlace(
      tripId: item.tripId,
      createdByUid: uid,
      name: item.name,
      category: TripSavedPlaceCategory.sight,
      place: _place(item),
      area: item.city.trim().isEmpty ? null : item.city.trim(),
      notes: item.notes.trim().isEmpty ? null : item.notes.trim(),
      usefulLinks: item.usefulLinks,
      origin: _origin(item),
    );

/// Bucket list activities, read once per page.
final tripBucketItemsProvider = FutureProvider.autoDispose
    .family<List<BucketListItem>, String>(
      (ref, tripId) => ref.read(tripBucketReaderProvider)(tripId),
    );

/// Activity id -> (section, element id) of what was made from it.
final tripBucketTransformsProvider = FutureProvider.autoDispose
    .family<Map<String, (TripSearchSection, String)>, String>((
      ref,
      tripId,
    ) async {
      final restaurants = await ref
          .read(tripRestaurantsStoreProvider)
          .watch(tripId)
          .first;
      final places = await ref
          .read(tripSavedPlacesStoreProvider)
          .watch(tripId)
          .first;
      return {
        for (final r in restaurants)
          if (r.origin case final o? when o.section == 'bucketList')
            o.id: (TripSearchSection.restaurants, r.id),
        for (final p in places)
          if (p.origin case final o? when o.section == 'bucketList')
            o.id: (TripSearchSection.savedPlaces, p.id),
      };
    });

/// Opens the editor of [target] filled from [item]; true when saved.
Future<bool> transformBucketItem(
  BuildContext context,
  WidgetRef ref, {
  required String tripId,
  required String uid,
  required BucketListItem item,
  required TripBucketTarget target,
}) async {
  final places = ref.read(amaterasuPlaceSearchProvider);
  final placeInfo = ref.read(amaterasuPlaceInfoProvider);
  final currency =
      amaterasuDefaultEntryCurrency(context) ??
      ref.read(tripStaysTripInfoProvider(tripId))?.currency ??
      'EUR';
  final Widget editor = switch (target) {
    TripBucketTarget.restaurants => TripRestaurantEditor(
      tripId: tripId,
      authorUid: uid,
      places: places,
      placeInfo: placeInfo,
      defaultCurrency: currency,
      initial: tripRestaurantFromBucket(item, uid),
      onSave: (r) => ref.read(tripRestaurantsStoreProvider).create(r),
    ),
    TripBucketTarget.savedPlaces => TripSavedPlaceEditor(
      tripId: tripId,
      authorUid: uid,
      places: places,
      placeInfo: placeInfo,
      currency: currency,
      initial: tripSavedPlaceFromBucket(item, uid),
      onSave: (p) => ref.read(tripSavedPlacesStoreProvider).create(p),
    ),
  };
  final saved = await showTripSectionEditor(context, editor);
  if (saved) ref.invalidate(tripBucketTransformsProvider(tripId));
  return saved;
}
