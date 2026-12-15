// Test dei risultati di Cerca raggruppati per sezione (blocco F): ordine
// delle sezioni, ordine originale dentro ogni sezione.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/tools/search/trip_search_results.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';

TripSearchDoc _d(TripSearchSection s, String id) =>
    TripSearchDoc(section: s, id: id, title: id, texts: [id]);

void main() {
  test('per sezione, ordine stabile', () {
    final r = [
      (_d(TripSearchSection.notes, 'n1'), 'a'),
      (_d(TripSearchSection.stays, 's1'), 'b'),
      (_d(TripSearchSection.notes, 'n2'), 'c'),
      (_d(TripSearchSection.stays, 's2'), 'd'),
    ];
    tripSearchByGroup(r);
    final notesFirst =
        TripSearchSection.notes.index < TripSearchSection.stays.index;
    expect(
      r.map((e) => e.$1.id),
      notesFirst ? ['n1', 'n2', 's1', 's2'] : ['s1', 's2', 'n1', 'n2'],
    );
  });
}
