// Test di "Aggiungi al calendario" (blocco F): conteggi per categoria,
// download del file .ics con lo stesso nome di Esporta, nulla se vuoto.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/features/trips/tools/export/trip_calendar_page.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_export_data.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_ics_build.dart';
import '../../sections/support/fake_section_store.dart';
import '../../stays/support/fake_trip_stays.dart' show testStay;

void main() {
  test('nome del file', () {
    expect(tripIcsFileName('Giappone 2027'), 'amaterasu-giappone-2027.ics');
    expect(tripIcsFileName('東京'), 'amaterasu-viaggio.ics');
  });

  testWidgets('conteggi e download', (tester) async {
    SharedPreferences.setMockInitialValues({});
    bigWindow(tester);
    final files = <String>[];
    final data = TripExportData(stays: [testStay('s1', day: 11, nights: 3)]);
    await tester.pumpWidget(
      sectionsTestApp(
        TripCalendarPage(
          tripId: 't1',
          download: (name, mime, text) {
            files.add(name);
            return true;
          },
        ),
        overrides: [
          tripExportLoaderProvider.overrideWithValue((id) async => data),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('calendar-stays')), findsOneWidget);
    expect(find.text('nessun evento'), findsNWidgets(3));
    await tapKey(tester, 'calendar-download');
    expect(files, hasLength(1));
    expect(files.single, endsWith('.ics'));
  });
}
