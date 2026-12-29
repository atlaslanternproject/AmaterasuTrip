// Giro 20 (punti 33-38): pulsanti mai spezzati, ricerca che parte da sola
// dal link, volo incollato con arrivo e fusi, "altra città" con cursore e
// solo città, Destinazione aperta sul posto, ritorno che tiene la durata.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/places/widgets/amaterasu_place_search_field.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_search_first.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_action_row.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/models/trip_destination.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/trip_destination_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/widgets/trip_destination_inline.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/information/trip_dates_shift.dart';
import 'package:amaterasutrip/features/trips/tools/paste/trip_confirmation_parser.dart';
import 'package:amaterasutrip/features/trips/tools/paste/trip_paste_confirmation_flow.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../stays/support/fake_places.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

class _Cities extends FakePlaces {
  final asked = <bool>[];

  @override
  Future<List<DestinationPrediction>> search(
    String query, {
    required String languageCode,
    bool citiesOnly = false,
  }) {
    asked.add(citiesOnly);
    return super.search(query, languageCode: languageCode);
  }
}

void main() {
  // The giro 20 changes are behind the 2.1.0 and preview switches: with
  // them off (check_all) these tests have nothing to check.
  group('giro 20', () {
    for (final width in [360.0, 390.0, 1280.0]) {
      testWidgets('point 33: button labels never break ($width px)', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          _app(
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: AmaterasuActionRow(
                children: [
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.delete_rounded),
                    label: const Text('Elimina'),
                  ),
                  TextButton(onPressed: () {}, child: const Text('Annulla')),
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.check_rounded),
                    label: const Text('Salva'),
                  ),
                ],
              ),
            ),
          ),
        );
        final line = tester.getSize(find.text('Annulla')).height;
        for (final label in ['Elimina', 'Annulla', 'Salva']) {
          expect(tester.getSize(find.text(label)).height, line);
        }
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('point 34: the name from a link is searched at once', (
      tester,
    ) async {
      amaterasuPlaceSearchFirst(query: 'Hotel Granvia');
      await tester.pumpWidget(
        _app(
          AmaterasuPlaceSearchField(
            places: FakePlaces(),
            onPicked: (_) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Kyoto, Giappone'), findsOneWidget);
    });

    test('point 35: a pasted flight has arrival day and time zones', () {
      final c = parseTripConfirmation(
        'PNR ABC123 12/03/2027\nAZ 784 FCO 21:30 -> NRT 17:10',
        DateTime(2027, 1, 1),
      );
      final leg = tripTransportsFromConfirmation(
        c,
        tripId: 't',
        uid: 'u',
        today: DateTime(2027, 1, 1),
      ).single;
      expect(leg.extras.departureZone, 'Europe/Rome');
      expect(leg.extras.arrivalZone, 'Asia/Tokyo');
      expect(leg.extras.arrivalCity, 'Tokyo');
      expect(leg.arrivalDate, DateTime(2027, 3, 13));
      final short = parseTripConfirmation(
        'AY1772 VCE 10:40 → HEL 14:45 12/03/2027',
        DateTime(2027, 1, 1),
      );
      final same = tripTransportsFromConfirmation(
        short,
        tripId: 't',
        uid: 'u',
        today: DateTime(2027, 1, 1),
      ).single;
      expect(same.arrivalDate, DateTime(2027, 3, 12));
    });

    testWidgets('point 36: another city: cursor in the field, only cities', (
      tester,
    ) async {
      final places = _Cities();
      await tester.pumpWidget(
        _app(
          TripDestinationInline(
            keyPrefix: 'city',
            service: places,
            citiesOnly: true,
            onPicked: (_) {},
          ),
        ),
      );
      await tester.pump();
      final field = tester.widget<EditableText>(find.byType(EditableText));
      expect(field.focusNode.hasFocus, isTrue);
      await tester.enterText(find.byType(TextField), 'Porto');
      await tester.pump(const Duration(milliseconds: 700));
      await tester.pumpAndSettle();
      expect(places.asked, [true]);
    });

    test('point 38: the return keeps the length of the trip', () {
      // 3-6 January, departure moved to the 7th: return on the 10th.
      expect(
        tripShiftedEnd(
          DateTime(2027, 1, 3),
          DateTime(2027, 1, 6),
          DateTime(2027, 1, 7),
        ),
        DateTime(2027, 1, 10),
      );
      expect(
        tripShiftedEnd(
          DateTime(2027, 1, 3),
          DateTime(2027, 1, 3),
          DateTime(2027, 1, 7),
        ),
        DateTime(2027, 1, 7),
      );
    });

    testWidgets('point 37: Destinazione opens on the current place', (
      tester,
    ) async {
      const place = TripDestination(
        placeId: 'p',
        displayName: 'Lisbona',
        formattedAddress: 'Lisbona, Portogallo',
        latitude: 38.7,
        longitude: -9.1,
      );
      await tester.pumpWidget(
        _app(
          const TripDestinationPage(
            initialDestination: 'Lisbona, Portogallo',
            initial: place,
          ),
        ),
      );
      await tester.pump();
      final l10n = await AppLocalizations.delegate.load(const Locale('it'));
      expect(find.text(l10n.destinationPickerNoResults), findsNothing);
      expect(find.text('Lisbona'), findsWidgets);
    });
  }, skip: !(amaterasu210 && amaterasuPreview));
}
