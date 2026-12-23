// Test del ricordo della sera (blocco D): si aggiorna solo la pagina di
// oggi dell'utente se è corta; le altre restano intatte. Viste Diario/Foto.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/memories/widgets/trip_evening_memory_sheet.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/memories/widgets/trip_memories_v2.dart';

TripMemory _m(
  String id,
  String uid,
  DateTime? date, {
  String? text,
  TripMemoryKind kind = TripMemoryKind.day,
}) => TripMemory(
  id: id,
  tripId: 't',
  createdByUid: uid,
  kind: kind,
  date: date,
  text: text,
);

void main() {
  final today = DateTime(2027, 4, 14, 21);

  test('pagina di oggi da aggiornare', () {
    final items = [
      _m('altro', 'kenji', DateTime(2027, 4, 14), text: 'ciao'),
      _m('ieri', 'yato', DateTime(2027, 4, 13), text: 'ieri'),
      _m('oggi', 'yato', DateTime(2027, 4, 14), text: 'pioggia'),
    ];
    expect(tripEveningMemoryOf(items, 'yato', today)?.id, 'oggi');
    expect(tripEveningMemoryOf(items, 'mara', today), isNull);
  });

  test('una pagina lunga non si tocca', () {
    final long = _m('lunga', 'yato', DateTime(2027, 4, 14), text: 'x' * 501);
    expect(tripEveningMemoryOf([long], 'yato', today), isNull);
  });

  test('Diario e Foto', () {
    final items = [
      _m('d', 'yato', DateTime(2027, 4, 14)),
      _m('a', 'yato', null, kind: TripMemoryKind.album),
    ];
    expect(tripMemoriesOfView(items, false).single.id, 'd');
    expect(tripMemoriesOfView(items, true).single.id, 'a');
  });
}
