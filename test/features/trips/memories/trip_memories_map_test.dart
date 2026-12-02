// Test della mappa dei ricordi (1.115.0): il luogo facoltativo di una
// pagina di diario si salva e si rilegge; i pin solo per i ricordi con una
// posizione, in ordine di giorno.

import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory_codec.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/memories/widgets/trip_memories_map.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:flutter_test/flutter_test.dart';

TripMemory memory(String id, int day, {TripSectionPlace? place}) => TripMemory(
  id: id,
  tripId: 't1',
  createdByUid: 'yato',
  kind: TripMemoryKind.day,
  date: DateTime(2027, 4, day),
  moment: 'Momento $id',
  place: place ?? const TripSectionPlace(),
);

void main() {
  test('the place is saved and read back', () {
    const codec = TripMemoryCodec();
    final m = memory(
      'a',
      12,
      place: const TripSectionPlace(
        name: 'Nara Park',
        latitude: 34.68,
        longitude: 135.84,
      ),
    );
    final back = codec.fromMap('a', codec.toMap(m));
    expect(back.place.name, 'Nara Park');
    expect(back.place.latitude, 34.68);
    expect(codec.toMap(memory('b', 12)).containsKey('placeName'), isFalse);
  });

  test('pins only for pages with a position, by day', () {
    final points = tripMemoryPoints([
      memory(
        'late',
        14,
        place: const TripSectionPlace(
          name: 'Kyoto',
          latitude: 35.0,
          longitude: 135.7,
        ),
      ),
      memory('none', 13),
      memory(
        'early',
        12,
        place: const TripSectionPlace(
          name: 'Nara',
          latitude: 34.6,
          longitude: 135.8,
        ),
      ),
    ]);
    expect([for (final p in points) p.refId], ['early', 'late']);
    expect(points.first.title, 'Nara');
  });
}
