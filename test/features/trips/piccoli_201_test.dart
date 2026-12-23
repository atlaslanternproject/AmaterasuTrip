// Test del nono giro, blocco G (punti piccoli per la 2.0.1): calendario in
// popup, voto dei Ristoranti con i quattro pulsanti comuni, link dello
// stesso sito con la pagina, gruppo di Viaggi vuoto e Alloggi vuoto.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_voto.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/widgets/trip_date_range_field.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/trips_v2/trips_v2_empty_group.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/widgets/trip_stays_empty.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/restaurants/widgets/trip_restaurant_votes_bar.dart';
import 'package:amaterasutrip/features/trips/restaurants/models/trip_restaurant.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  test('due link dello stesso sito: la pagina, non "(2)"', () {
    final links = TripSectionLabels.uniqueLinks([
      'https://www.amazon.it/taccuino',
      'https://www.amazon.it/penna',
      'https://www.amazon.it/taccuino/',
    ], 'Apri');
    // Giro 10: senza nth resta la regola del giro 9 (la pagina).
    expect(links.map((l) => l.$1), [
      'amazon.it · taccuino',
      'amazon.it · penna',
    ]);
  }, skip: !amaterasuPreview);

  testWidgets('Ristoranti: quattro pulsanti e voto del gruppo', (tester) async {
    final calls = <String?>[];
    await tester.pumpWidget(
      _app(
        TripRestaurantVotesBar(
          item: const TripRestaurant(
            id: 'r1',
            tripId: 't',
            createdByUid: 'u',
            name: 'Kamakura',
            votes: {'me': 'S', 'anna': 'SS'},
          ),
          uid: 'me',
          onVote: calls.add,
        ),
      ),
    );
    expect(find.textContaining('SS ·'), findsNothing);
    expect(find.byType(AmaterasuVoto), findsOneWidget);
    await tester.tap(find.byKey(const Key('bucket-vote-restaurant-r1-a')));
    await tester.tap(find.byKey(const Key('bucket-vote-restaurant-r1-s')));
    expect(calls, ['A', null]);
  }, skip: !amaterasuPreview);

  testWidgets('Viaggi: gruppo vuoto con "Mostra tutti"', (tester) async {
    var all = false;
    await tester.pumpWidget(
      _app(TripsV2EmptyGroup(onShowAll: () => all = true)),
    );
    await _settle(tester);
    expect(find.text('Nessun viaggio in questo gruppo.'), findsOneWidget);
    await tester.tap(find.byKey(const Key('trips-empty-group-all')));
    expect(all, isTrue);
  }, skip: !amaterasuPreview);

  testWidgets('Alloggi vuoto: Hikari e nessun secondo pulsante', (
    tester,
  ) async {
    await tester.pumpWidget(_app(TripStaysEmpty(onAdd: () {})));
    await _settle(tester);
    expect(find.byKey(const Key('stays-empty-hikari')), findsOneWidget);
    expect(find.byKey(const Key('stays-empty-add')), findsNothing);
  }, skip: !amaterasuPreview);

  testWidgets('calendario a intervallo in un popup al centro', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1440, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      _app(TripDateRangeField(start: null, end: null, onPicked: (_, _) {})),
    );
    await tester.tap(find.byKey(const Key('create-trip-dates')));
    await tester.pumpAndSettle();
    final popup = find.byKey(const Key('create-trip-dates-popup'));
    expect(popup, findsOneWidget);
    expect(tester.getSize(popup).width, lessThan(600));
  }, skip: !amaterasuPreview);
}
