// Giro 20 (gruppo E, punti 56-74): i punti minori di VERIFICA-168.
// Margini uguali, date senza a capo, barre senza parole tagliate, niente
// frecce o Aggiorna nelle pagine della barra e i doppioni nelle sezioni.

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_nav_destinations.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_side_bar.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_timeline.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_before_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_display_name.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_extras.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_draft.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_place_section.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/editor/trip_stay_type_section.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../stays/support/fake_places.dart';
import '../stays/support/fake_trip_stays.dart' show FakePlaceInfo;

import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';

Future<void> _size(WidgetTester tester, double width) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Widget _framed(AmaterasuPageKind kind) => MaterialApp(
  home: Scaffold(
    body: AmaterasuPageFrame(
      kind: kind,
      enabled: true,
      child: const SizedBox(
        width: double.infinity,
        child: Text('Titolo', key: Key('title')),
      ),
    ),
  ),
);

Future<String> _say(
  WidgetTester tester,
  String Function(BuildContext context) say,
) async {
  late String text;
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('it'),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          text = say(context);
          return const SizedBox();
        },
      ),
    ),
  );
  return text;
}

void main() {
  group('giro 20 E', () {
    group('56 margini', () {
      for (final width in [1280.0, 1600.0, 1920.0]) {
        testWidgets('list and wide pages share the left edge at $width', (
          tester,
        ) async {
          await _size(tester, width);
          await tester.pumpWidget(_framed(AmaterasuPageKind.list));
          final list = tester.getTopLeft(find.byKey(const Key('title'))).dx;
          await tester.pumpWidget(_framed(AmaterasuPageKind.wide));
          final wide = tester.getTopLeft(find.byKey(const Key('title'))).dx;
          expect(list, wide);
        });
      }
    });

    testWidgets('57 date: a period never breaks and has one form', (
      tester,
    ) async {
      final period = await _say(
        tester,
        (c) => AmaterasuDates.period(
          c,
          DateTime(2027, 9, 4),
          DateTime(2027, 9, 9),
        ),
      );
      expect(period, isNot(contains(' ')));
      final day = await _say(
        tester,
        (c) => AmaterasuDates.day(c, DateTime(2027, 9, 4)),
      );
      expect(day, isNot(contains(' ')));
    });

    testWidgets('57 itinerary: the day title does not repeat the date', (
      tester,
    ) async {
      final days = [DateTime(2027, 9, 4), DateTime(2027, 9, 5)];
      final title = await _say(
        tester,
        (c) => tripItineraryDayTitle(c, days, days[1], withDate: false),
      );
      expect(title, 'Giorno 2');
    });

    for (final width in [360.0, 390.0, 1280.0]) {
      testWidgets('58 bars: whole words in the narrow bar at 130% ($width)', (
        tester,
      ) async {
        await _size(tester, width);
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Row(
                children: [
                  AmaterasuSideBar(
                    destinations: const [
                      AmaterasuNavDestination(
                        icon: Icons.settings_outlined,
                        selectedIcon: Icons.settings_rounded,
                        label: 'Impostazioni',
                      ),
                      AmaterasuNavDestination(
                        icon: Icons.route_outlined,
                        selectedIcon: Icons.route_rounded,
                        label: 'Itinerario',
                      ),
                    ],
                    selectedIndex: 0,
                    onSelected: (_) {},
                    wide: false,
                  ),
                  const Expanded(child: SizedBox()),
                ],
              ),
            ),
          ),
        );
        for (final word in ['Impostazioni', 'Itinerario']) {
          final text = tester.widget<Text>(find.text(word));
          expect(text.overflow, isNot(TextOverflow.ellipsis), reason: word);
          final box = tester.renderObject<RenderParagraph>(find.text(word));
          expect(box.didExceedMaxLines, isFalse, reason: word);
        }
      });
    }

    test(
      '60 home: the same flight has the same name in Prontezza and Scadenze',
      () {
        final flight = TripTransport(
          tripId: 't1',
          createdByUid: 'anna',
          type: TripTransportType.flight,
          departureDate: DateTime(2027, 9, 4),
          departureTime: '10:00',
          from: const TripSectionPlace(name: 'Aeroporto di Venezia Marco Polo'),
          to: const TripSectionPlace(name: 'Narita International Airport'),
          extras: const TripTransportExtras(
            departureCity: 'Venezia',
            arrivalCity: 'Tokyo',
          ),
        );
        final data = TripHomeBefore(
          stays: const [],
          transports: [flight],
          reservations: const [],
          checklists: const [],
          hasPersonalBudget: false,
        );
        final deadline = data.deadlines(DateTime(2027, 9, 1)).single;
        expect(deadline.name, tripHomeLegName(flight));
        expect(deadline.name, 'Venezia → Tokyo');
      },
    );

    testWidgets('60 home: Hikari is in view, no name above her text', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('it'),
          home: Scaffold(body: AmaterasuHikariNote(text: 'Ciao', named: false)),
        ),
      );
      expect(find.text('Hikari'), findsNothing);
      expect(find.text('Ciao'), findsOneWidget);
    });

    for (final width in [360.0, 390.0, 1280.0]) {
      testWidgets(
        '63 stays: Modifica asks City and Country only if Google gave none ($width)',
        (tester) async {
          await _size(tester, width);
          final draft = TripStayDraft(
            today: DateTime(2027, 4, 1),
            initial: TripStay(
              id: 's1',
              tripId: 't1',
              name: 'Ryokan',
              checkInDate: DateTime(2027, 4, 10),
              checkOutDate: DateTime(2027, 4, 12),
              createdByUid: 'anna',
              googlePlaceId: 'g1',
              city: 'Kyoto',
              country: 'Giappone',
            ),
          );
          await tester.pumpWidget(
            MaterialApp(
              locale: const Locale('it'),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      TripStayPlaceSection(
                        draft: draft,
                        places: FakePlaces(),
                        placeInfo: FakePlaceInfo(),
                        onChanged: () {},
                      ),
                      TripStayTypeSection(draft: draft, onChanged: () {}),
                    ],
                  ),
                ),
              ),
            ),
          );
          expect(find.text('Città (facoltativa)'), findsNothing);
          expect(find.text('Paese (facoltativo)'), findsNothing);
          expect(find.byKey(const Key('stay-type-none')), findsOneWidget);
          expect(find.text('Da scegliere'), findsOneWidget);
        },
      );
    }
  }, skip: !(amaterasu210 && amaterasuPreview));
}
