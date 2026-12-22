// Test del decimo giro: link con solo il sito e parole chiare (mai
// "ref=ox_sc..."), zoom della mappa sul telefono lontano dal "+" arancione.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/map/trip_map_zoom_buttons.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

void main() {
  final l10n = AppLocalizationsIt();

  test('link: solo il sito, mai codici', () {
    final links = TripSectionLabels.usefulLinks([
      'https://www.amazon.it/Moleskine-Taccuino-Classico-Copertina/dp/B015NG45BS/ref=ox_sc_act_title_1?smid=A11',
    ], l10n);
    expect(links.single.$1, 'amazon.it');
    expect(links.single.$2, contains('ref=ox_sc_act_title_1'));
  }, skip: !amaterasuPreview);

  test('link dello stesso sito: parole chiare', () {
    final links = TripSectionLabels.usefulLinks([
      'https://www.amazon.it/Moleskine-Taccuino-Classico/dp/B015/ref=ox_sc_1',
      'https://www.amazon.it/dp/B07XYZ/ref=ox_sc_act_title_2',
      'https://www.amazon.it/gp/product/B08ABC/ref=ppx_yo',
      'https://www.booking.com/hotel/pt/lisboa.html',
    ], l10n);
    expect(links.map((l) => l.$1), [
      'amazon.it · moleskine taccuino classico',
      'amazon.it · secondo link',
      'amazon.it · terzo link',
      'booking.com',
    ]);
    for (final (label, _) in links) {
      expect(label, isNot(contains('ref=')));
    }
  }, skip: !amaterasuPreview);

  test('zoom nostro solo sul telefono', () {
    expect(tripMapOwnZoom(390), isTrue);
    expect(tripMapOwnZoom(1440), isFalse);
  }, skip: !amaterasuPreview);

  testWidgets('telefono: +/- in alto, lontani dal "+" arancione', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var zoom = 0;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('it'),
        home: Scaffold(
          floatingActionButton: FloatingActionButton(
            key: const Key('fab'),
            onPressed: () {},
            child: const Icon(Icons.add),
          ),
          // Same place as in the map canvas (right 8, top 64).
          body: Stack(
            children: [
              Positioned(
                right: 8,
                top: 64,
                child: TripMapZoomButtons(
                  onZoomIn: () => zoom++,
                  onZoomOut: () => zoom--,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    final fab = tester.getRect(find.byKey(const Key('fab')));
    for (final k in ['map-zoom-in', 'map-zoom-out']) {
      expect(tester.getRect(find.byKey(Key(k))).overlaps(fab), isFalse);
    }
    await tester.tap(find.byKey(const Key('map-zoom-in')));
    await tester.tap(find.byKey(const Key('map-zoom-in')));
    await tester.tap(find.byKey(const Key('map-zoom-out')));
    expect(zoom, 1);
  }, skip: !amaterasuPreview);
}
