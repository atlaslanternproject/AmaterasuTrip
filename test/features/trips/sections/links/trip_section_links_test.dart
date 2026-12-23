// Test dei collegamenti tra sezioni: criterio bucket list -> Ristoranti o
// Luoghi salvati, schede precompilate con l'origine, origine salvata e
// riletta dai codec, voce di checklist -> articolo di Shopping.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_item_type.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_list_item.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_shopping_link.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant_codec.dart';
import 'package:amaterasutrip/features/trips/sections/bucket/trip_bucket_transform.dart';
import 'package:flutter_test/flutter_test.dart';

final _at = DateTime.utc(2026, 12, 14);

BucketListItem _item(String name, BucketItemType type, {String? custom}) =>
    BucketListItem(
      id: 'act1',
      tripId: 'japan',
      name: name,
      city: 'Kyoto',
      country: 'Japan',
      type: type,
      createdByUid: 'owner',
      createdAt: _at,
      updatedAt: _at,
      customCategory: custom,
      address: 'Kyoto, Japan',
      googlePlaceId: 'place-id',
      latitude: 35,
      longitude: 135.7,
    );

void main() {
  test('criterio: cibo -> Ristoranti, luoghi -> Luoghi salvati', () {
    expect(
      tripBucketTargetOf(_item('Ichiran Ramen', BucketItemType.other)),
      TripBucketTarget.restaurants,
    );
    expect(
      tripBucketTargetOf(_item('% Arabica caffè', BucketItemType.experience)),
      TripBucketTarget.restaurants,
    );
    expect(
      tripBucketTargetOf(_item('Fushimi Inari', BucketItemType.attraction)),
      TripBucketTarget.savedPlaces,
    );
    expect(
      tripBucketTargetOf(_item('Gion', BucketItemType.area)),
      TripBucketTarget.savedPlaces,
    );
    expect(
      tripBucketTargetOf(_item('Cerimonia del tè', BucketItemType.event)),
      isNull,
    );
  });

  test('ristorante precompilato con origine, salvata e riletta', () {
    final r = tripRestaurantFromBucket(
      _item('Ichiran', BucketItemType.other),
      'u1',
    );
    expect(r.name, 'Ichiran');
    expect(r.place.placeId, 'place-id');
    expect(r.origin?.isFrom('bucketList', 'act1'), isTrue);
    const codec = TripRestaurantCodec();
    final map = codec.toMap(r);
    expect(map['originSection'], 'bucketList');
    expect(map['originId'], 'act1');
    expect(map.containsKey('originParentId'), isFalse);
    final back = codec.fromMap('r1', map);
    expect(back.origin?.isFrom('bucketList', 'act1'), isTrue);
  });

  test('luogo precompilato con zona e origine', () {
    final p = tripSavedPlaceFromBucket(
      _item('Inari', BucketItemType.attraction),
      'u1',
    );
    expect(p.area, 'Kyoto');
    expect(p.origin?.section, 'bucketList');
  });

  test('voce di checklist -> articolo di Shopping collegato', () {
    const list = TripChecklist(
      id: 'list1',
      tripId: 'japan',
      createdByUid: 'u1',
      title: 'Da comprare',
    );
    const entry = TripChecklistEntry(
      id: 'e1',
      text: 'Adattatore',
      category: 'x',
      quantity: 2,
    );
    final s = tripShoppingFromEntry(list, entry, 'u1');
    expect(s.name, 'Adattatore (x2)');
    expect(s.origin?.isFrom('checklists', 'e1'), isTrue);
    expect(s.origin?.parentId, 'list1');
  });

  test('collegamenti spenti finché non arriva l\'ok', () {
    expect(amaterasuSectionLinksEnabled, amaterasu210);
  });
}
