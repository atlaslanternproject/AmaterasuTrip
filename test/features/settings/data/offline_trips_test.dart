// Test dei viaggi scaricati (terzo giro, blocco F): "Scarica" legge il
// viaggio come l'export e lo mette in elenco con la sua misura; "Togli"
// lo toglie e fa riscaricare gli altri; l'uscita svuota tutto.

import 'package:amaterasutrip/features/settings/data/services/offline_trips.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'personal_data_export_test.dart' show reader;

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('scarica: legge il viaggio e lo mette in elenco', () async {
    final r = reader();
    final item = await OfflineTrips.download(
      r,
      'yato',
      't1',
      now: DateTime(2026, 12, 16),
    );
    expect(item.bytes, greaterThan(0));
    expect(r.asked, contains('trips/t1/itinerary'));
    final saved = await OfflineTrips.load();
    expect(saved.keys, ['t1']);
    expect(saved['t1']!.at, DateTime(2026, 12, 16));
  });

  test('togli: resta solo l\'altro e si riscarica una volta', () async {
    final r = reader();
    await OfflineTrips.download(r, 'yato', 't1');
    await OfflineTrips.download(r, 'yato', 't2');
    await OfflineTrips.remove('t1');
    expect((await OfflineTrips.load()).keys, ['t2']);

    final again = reader();
    await OfflineTrips.refillIfNeeded(again, 'yato');
    expect(again.asked, contains('trips/t2/itinerary'));
    expect(again.asked, isNot(contains('trips/t1/itinerary')));

    final third = reader();
    await OfflineTrips.refillIfNeeded(third, 'yato');
    expect(third.asked, isEmpty);
  });

  test('uscita: elenco vuoto', () async {
    await OfflineTrips.download(reader(), 'yato', 't1');
    await OfflineTrips.clear();
    expect(await OfflineTrips.load(), isEmpty);
  });
}
