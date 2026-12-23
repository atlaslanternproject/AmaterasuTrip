// Spese v2: l'elenco raggruppato per giorno solo con l'ordine per data.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_day_groups.dart';

Map<String, dynamic> _at(DateTime d) => {'createdAt': Timestamp.fromDate(d)};

void main() {
  final rows = [
    _at(DateTime(2027, 4, 14, 20)),
    _at(DateTime(2027, 4, 14, 9)),
    _at(DateTime(2027, 4, 13, 12)),
  ];

  test('una intestazione per ogni giorno nuovo', () {
    expect(
      [for (var i = 0; i < 3; i++) speseV2NewDay(rows, i, 'newest')],
      [true, false, true],
    );
  });

  test('ordinate per importo: nessuna intestazione', () {
    expect(speseV2NewDay(rows, 0, 'amount-desc'), isFalse);
    expect(speseV2NewDay(rows, 2, 'amount-asc'), isFalse);
  });
}
