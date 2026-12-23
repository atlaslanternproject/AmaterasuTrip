// Test della scelta a spunte del PDF (blocco F): pacchetti pronti, parti
// escluse dal report e colonna dei codici spenta.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/tools/export/trip_export_data.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_pdf_parts.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_pdf_summary.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import '../../stays/support/fake_trip_stays.dart' show testStay;

String _html({Set<TripPdfPart>? parts, bool codes = true}) =>
    TripPdfSummary.html(
      trip: TripPdfTrip(
        name: 'Giappone',
        destination: 'Tokyo',
        start: DateTime(2027, 4, 10),
        end: DateTime(2027, 4, 20),
        folderUrl: 'https://drive.google.com/drive/folders/f1',
      ),
      data: TripExportData(stays: [testStay('s1', name: 'Ryokan', day: 11)]),
      l10n: AppLocalizationsIt(),
      dayOf: (d) => '${d.day}/${d.month}',
      timeOf: (t) => t,
      now: DateTime(2027, 4, 1),
      parts: parts,
      codes: codes,
    );

void main() {
  test('pacchetti', () {
    expect(tripPdfPackOf(TripPdfPack.all).$1, tripPdfVisibleParts.toSet());
    final (parts, expenses) = tripPdfPackOf(TripPdfPack.expenses);
    expect(parts, isEmpty);
    expect(expenses, isTrue);
    expect(tripPdfPackOf(TripPdfPack.departure).$2, isFalse);
  });

  test('parti e codici', () {
    expect(_html(), contains('Ryokan'));
    expect(_html(), contains('Codice'));
    expect(_html(codes: false), isNot(contains('Codice')));
    final noStays = _html(parts: {TripPdfPart.memories});
    expect(noStays, isNot(contains('Ryokan')));
    expect(noStays, contains('drive.google.com'));
    expect(_html(parts: {}), isNot(contains('drive.google.com/drive')));
  });

  test('giorni e Contiene', () {
    expect(tripPdfDays(DateTime(2027, 3, 20), DateTime(2027, 4, 2)), 14);
    final intro = tripPdfIntro(
      AppLocalizationsIt(),
      days: 15,
      parts: {TripPdfPart.stays},
      expenses: false,
      escape: (s) => s,
    );
    expect(intro, contains('15 giorni'));
    expect(
      intro,
      contains(
        amaterasuPiccoli210Enabled
            ? 'Contiene: Alloggi'
            : 'Contiene: Hotel e alloggi',
      ),
    );
  });
}
