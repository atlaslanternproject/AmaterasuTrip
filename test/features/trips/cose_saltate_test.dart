// Blocco K (2.1.0, cose saltate): Bucket list, Checklist e Note nel PDF
// (solo con l'interruttore), frase del taxi e "Frasi utili in giapponese"
// nei viaggi in Giappone, a 390 px con testo al 100% e al 200%.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_item_type.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_list_item.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/notes/models/trip_note.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/widgets/trip_note_auto_cards.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/tools/country_info/trip_country_info_data.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_export_data.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_pdf_lists.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_pdf_parts.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../screenshots/screenshot_kit.dart';

final _data = TripExportData(
  bucket: [
    BucketListItem(
      id: 'b1',
      tripId: 't',
      name: 'Fushimi Inari',
      city: 'Kyoto',
      country: 'Giappone',
      type: BucketItemType.attraction,
      createdByUid: 'u',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  ],
  checklists: const [
    TripChecklist(
      tripId: 't',
      createdByUid: 'u',
      title: 'Valigia',
      entries: {
        'e1': TripChecklistEntry(
          id: 'e1',
          text: 'Passaporto',
          category: 'x',
          done: true,
        ),
      },
    ),
  ],
  notes: const [
    TripNote(tripId: 't', createdByUid: 'u', title: 'Wi-Fi', body: 'rete'),
  ],
);

void main() {
  test('PDF: new parts only with the switch, rendered when chosen', () {
    final visible = tripPdfVisibleParts;
    expect(visible.contains(TripPdfPart.notes), amaterasuCoseSaltateEnabled);
    expect(tripPdfPackOf(TripPdfPack.all).$1, visible.toSet());
    final html = tripPdfLists(_data, AppLocalizationsIt(), (_) => true);
    expect(html, contains('Fushimi Inari'));
    expect(html, contains('✓ Passaporto'));
    expect(html, contains('Wi-Fi'));
    expect(tripPdfLists(_data, AppLocalizationsIt(), (_) => false), isEmpty);
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('Giappone: taxi phrase and phrases at 390 px, x$scale', (
      tester,
    ) async {
      await screenshotFonts();
      tester.view.physicalSize = const Size(390, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            tripStaysProvider.overrideWith(
              (ref, id) => Stream.value([
                TripStay(
                  tripId: 't',
                  name: 'Ryokan',
                  address: '2-3-11 Yanaka',
                  checkInDate: DateTime(2027, 4, 12),
                  checkOutDate: DateTime(2027, 4, 16),
                  createdByUid: 'u',
                  status: TripStayStatus.booked,
                ),
              ]),
            ),
            tripCountryCodeProvider.overrideWith((ref, id) => 'JP'),
            tripCountryInfoBookProvider.overrideWith(
              (ref) => Future.error('no book in this test'),
            ),
          ],
          child: MaterialApp(
            locale: const Locale('it'),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(scale)),
              child: child!,
            ),
            home: const Scaffold(
              body: SingleChildScrollView(
                child: TripNoteAutoCards(tripId: 't'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      final on = amaterasuCoseSaltateEnabled;
      expect(
        find.byKey(const Key('note-auto-phrases-jp')),
        on ? findsOneWidget : findsNothing,
      );
      expect(
        find.textContaining('この住所までお願いします'),
        on ? findsOneWidget : findsNothing,
      );
      expect(find.textContaining('Ryokan: 2-3-11 Yanaka'), findsOneWidget);
    });
  }
}
