// Giro 20 (gruppo D, punti 40-52): l'ultimo giorno non è "Senza alloggio",
// l'Itinerario si riapre sul check-in, /vedi in ordine con Check-in e
// Check-out, codici aeroporto maiuscoli, ora locale in Portogallo, spese
// dello stesso giorno, note, FAQ, plurali e Solo lettura senza pulsanti.

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_nav_destinations.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_zoom.dart';
import 'package:amaterasutrip/core/time_zones/amaterasu_country_zone.dart';
import 'package:amaterasutrip/features/support/presentation/support_faq.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_expense_filters.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_day_memory.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_line.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_tile.dart';
import 'package:amaterasutrip/features/trips/models/trip_places.dart';
import 'package:amaterasutrip/features/trips/notes/models/trip_note.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/view/trip_view_lines.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_category.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/widgets/trip_note_entry.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_phase.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/widgets/trip_phase_destinations.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_summaries.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

final _it = AppLocalizationsIt();

Widget _app(Widget child, {TripRole? role}) => ProviderScope(
  overrides: [
    if (role != null)
      tripAccessProvider.overrideWith((ref, id) => TripAccess(role: role)),
  ],
  child: MaterialApp(
    locale: const Locale('it'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: SingleChildScrollView(child: child)),
  ),
);

void main() {
  // The giro 20 changes are behind the 2.1.0 and preview switches: with
  // them off (check_all) these tests have nothing to check.
  group('giro 20', () {
    test('point 39: the map never goes below the world height', () {
      // Italy and Japan on a 360 x 600 phone.
      final zoom = tripMapMinZoom([(45.4, 12.3), (35.7, 139.7)], 360, 600);
      expect(zoom, tripMapFillZoom(600));
    });

    testWidgets('point 39: the map panel keeps a margin on the right', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AmaterasuInfoLayout(
              keyPrefix: 'map',
              edgeGap: true,
              list: const SizedBox.expand(),
              panel: const Text('Museo'),
            ),
          ),
        ),
      );
      final panel = tester.getRect(find.byKey(const Key('map-info-panel')));
      expect(panel.right, lessThan(1280));
    });

    test('point 53: the first voice of the trip bar says "Viaggio"', () {
      expect(amaterasuTripDestinations(_it).first.label, _it.tripSideBarTrip);
    });

    testWidgets('point 40: the check-out day is not "Senza alloggio"', (
      tester,
    ) async {
      final days = [
        DateTime(2027, 1, 4),
        DateTime(2027, 1, 5),
        DateTime(2027, 1, 6),
      ];
      await tester.pumpWidget(
        _app(
          SizedBox(
            height: 800,
            child: TripItineraryLine(
              all: const [],
              days: days,
              sleepOf: (d) => d.day < 6 ? 'Hotel Mundial' : null,
              onOpenDay: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(_it.itineraryLineNoStay), findsNothing);
      expect(find.text(_it.itineraryLineNights('Hotel Mundial', 2)), findsOne);
    });

    test('point 41: after a stay, the itinerary opens on check-in', () {
      TripItineraryDayMemory.clear();
      final days = [for (var d = 1; d <= 9; d++) DateTime(2027, 1, d)];
      TripItineraryDayMemory.rememberAdded('t', [
        DateTime(2027, 1, 3),
        DateTime(2027, 1, 7),
      ], now: DateTime(2026, 12, 1));
      expect(
        TripItineraryDayMemory.pick('t', days, DateTime(2026, 12, 1)),
        DateTime(2027, 1, 3),
      );
      TripItineraryDayMemory.rememberAdded('t', [
        DateTime(2027, 1, 3),
        DateTime(2027, 1, 7),
      ], now: DateTime(2027, 1, 5, 10));
      expect(
        TripItineraryDayMemory.pick('t', days, DateTime(2027, 1, 5)),
        DateTime(2027, 1, 5),
      );
    });

    test('point 43: /vedi in order, with Check-in and Check-out', () {
      final rows = tripViewItinerary(
        [
          {'day': '2027-01-04', 'time': '21:30', 'title': 'Cena', 'order': 0},
          {'day': '2027-01-04', 'time': '10:00', 'title': 'Museo', 'order': 1},
          {'day': '2027-01-04', 'title': 'Hotel Mundial', 'order': 2},
          {'day': '2027-01-06', 'title': 'Hotel Mundial', 'order': 0},
        ],
        'it',
        stays: [
          {
            'name': 'Hotel Mundial',
            'checkInDate': '2027-01-04',
            'checkOutDate': '2027-01-06',
          },
        ],
        checkIn: _it.itineraryPartCheckIn,
        checkOut: _it.itineraryPartCheckOut,
      );
      expect(
        [for (final r in rows) r.title],
        [
          _it.itineraryPartCheckIn('Hotel Mundial'),
          'Museo',
          'Cena',
          _it.itineraryPartCheckOut('Hotel Mundial'),
        ],
      );
    });

    test('point 44: airport codes stay in capitals', () {
      expect(amaterasuShownName('LIS → VCE'), 'LIS → VCE');
      expect(amaterasuShownName('VCE'), 'VCE');
      expect(amaterasuShownName('HOTEL NIKKO HIMEJI'), 'Hotel Nikko Himeji');
    });

    test('point 45: "Lisboa" and "Lisbona" are one zone', () {
      final group = amaterasuZoneGrouper(['Lisbona', 'Lisboa', null, 'Porto']);
      expect(group('Lisboa', 'Time Out Market'), 'Lisbona');
      expect(group(null, 'Rua Augusta 24, 1100 Lisboa'), 'Lisbona');
      expect(group(null, 'Port wine bar'), isNull);
      expect(group('Porto', ''), 'Porto');
    });

    test('point 46: local time also in countries with more zones', () {
      expect(amaterasuCountryZone('PT', -9.1), 'Europe/Lisbon');
      expect(amaterasuCountryZone('US', -74.0), 'America/New_York');
      expect(amaterasuCountryZone('US', -118.2), 'America/Los_Angeles');
      expect(amaterasuCountryZone('XX', 0), isNull);
    });

    test('point 47: same day, the one written last comes first', () {
      Map<String, dynamic> e(int created) => {
        'expenseDate': '2027-01-04',
        'createdAt': Timestamp.fromMillisecondsSinceEpoch(created),
      };
      final list = [e(1000), e(3000), e(2000)]
        ..sort(const BudgetExpenseFilters().compare);
      expect(
        [for (final x in list) (x['createdAt'] as Timestamp).seconds],
        [3, 2, 1],
      );
    });

    test('point 48: notes are just "note", no "to do" template', () {
      const note = TripNote(tripId: 't', createdByUid: 'u', title: 'a');
      expect(TripSectionSummaries.notes(_it, [note]), '1 nota');
      expect(_it.noteAddTemplateHintV2, isNot(contains('cose da fare')));
    });

    test('point 49: the FAQ say where things are now', () {
      final answers = [
        for (final g in supportFaq(_it))
          for (final (_, a) in g.$2) a,
      ];
      expect(answers, contains(_it.faqA5V2));
      expect(answers.join(), isNot(contains('Impostazioni > Viaggiatori')));
      expect(answers.join(), isNot(contains('Tutti i viaggiatori possono')));
    });

    test('point 50: singular and plural', () {
      expect(_it.placesAllIntro(1), isNot(contains('Tutti i 1')));
      expect(_it.sectionsSummaryTransport(1, 1), '1 tratta · 1 prenotata');
    });

    group('point 52: Solo lettura does not see what the server refuses', () {
      final item = TripItineraryItem(
        id: 'i1',
        tripId: 't',
        day: DateTime(2027, 1, 4),
        kind: TripItineraryKind.free,
        title: 'Museo',
      );
      for (final (role, shown) in [
        (TripRole.viewer, findsNothing),
        (TripRole.traveler, findsOneWidget),
      ]) {
        testWidgets('Itinerario, ${role.name}', (tester) async {
          await tester.pumpWidget(
            _app(
              TripItineraryTile(
                item: item,
                onEdit: () {},
                onDelete: () {},
                onUp: () {},
              ),
              role: role,
            ),
          );
          await tester.pumpAndSettle();
          expect(find.byKey(const Key('itinerary-edit-i1')), shown);
          // Giro 20 (S57): the bin moved to the info window.
          expect(
            find.byKey(const Key('itinerary-delete-i1')),
            amaterasuPuntiMinoriEnabled ? findsNothing : shown,
          );
        });

        testWidgets('Note, ${role.name}', (tester) async {
          await tester.pumpWidget(
            _app(
              TripNoteChecklist(
                note: const TripNote(
                  id: 'n',
                  tripId: 't',
                  createdByUid: 'u',
                  title: 'a',
                  checklist: [TripChecklistItem('Passaporto')],
                ),
                onToggle: (_) {},
              ),
              role: role,
            ),
          );
          final box = tester.widget<CheckboxListTile>(
            find.byKey(const Key('note-check-n-0')),
          );
          expect(box.onChanged == null, role == TripRole.viewer);
        });
      }

      testWidgets('Checklist read only: no adding, no ticking', (tester) async {
        await tester.pumpWidget(
          _app(
            TripChecklistCategory(
              readOnly: true,
              name: 'Documenti',
              all: const [
                TripChecklistEntry(id: 'e', text: 'Passaporto', category: 'D'),
              ],
              shown: const [
                TripChecklistEntry(id: 'e', text: 'Passaporto', category: 'D'),
              ],
              nameOf: (_) => null,
              onToggle: (_) {},
              onQuantity: (_, _) {},
              onOpen: (_) {},
              onAdd: (_) {},
              onReorder: (_) {},
            ),
          ),
        );
        await tester.tap(find.text('Documenti'));
        await tester.pumpAndSettle();
        expect(find.byKey(const Key('checklist-add-Documenti')), findsNothing);
        final box = tester.widget<Checkbox>(
          find.byKey(const Key('checklist-check-e')),
        );
        expect(box.onChanged, isNull);
      });

      test('Al volo is not in the bar for Solo lettura', () {
        final voices = tripPhaseVoices(_it, TripHomePhase.during, 't')!;
        expect(voices.any((v) => v.quickAdd), isTrue);
        expect(
          tripPhaseVoicesFor(voices, canAdd: false)!.any((v) => v.quickAdd),
          isFalse,
        );
      });
    });
  }, skip: !(amaterasu210 && amaterasuPreview));
}
