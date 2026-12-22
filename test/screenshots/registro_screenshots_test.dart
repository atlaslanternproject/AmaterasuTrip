// Fotografia del Registro leggibile dell'ottavo giro (blocco C): voci in
// frasi italiane, senza identificativi, con le modifiche dello stesso
// minuto unite, a 390x844. Di serie è saltato; per rifarla:
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/tools/audit/trip_audit_data.dart';
import 'package:amaterasutrip/features/trips/tools/audit/trip_audit_tile_v2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screenshot_kit.dart';

TripAuditEntry _e(
  String id,
  String section,
  String name,
  String action,
  int minute,
  List<({String field, String before, String after})> changes,
) => TripAuditEntry(
  id: id,
  section: section,
  itemId: name,
  itemName: name,
  action: action,
  actorUid: 'emXsnQ',
  at: DateTime(2026, 12, 21, 18, minute, 30 - minute),
  changes: changes,
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);

  testWidgets('registro', (tester) async {
    final entries = [
      _e('a', 'shoppingItems', 'Tè matcha', 'update', 5, const [
        (field: 'bought', before: 'false', after: 'true'),
        (field: 'boughtByUid', before: '', after: 'emXsnQ'),
      ]),
      _e('b', 'restaurants', 'Kamakura', 'update', 4, const [
        (field: 'zone', before: 'Dubai', after: ''),
      ]),
      _e('c', 'restaurants', 'Kamakura', 'update', 4, const [
        (field: 'zone', before: '', after: 'Dubai'),
      ]),
      _e('d', 'savedPlaces', 'Kamakura', 'delete', 2, const []),
      _e('e', 'transports', 'Volo per Tokyo', 'create', 1, const []),
    ];
    await screenshot(
      tester,
      Scaffold(
        body: Builder(
          builder: (context) => ListView(
            padding: const EdgeInsets.all(16),
            children: tripAuditEntryList(context, entries, const {
              'emXsnQ': 'Yato',
            }),
          ),
        ),
      ),
      const Size(390, 844),
      'registro_390x844',
    );
    expect(find.textContaining('emXsnQ'), findsNothing);
    expect(find.text('Segnato come comprato'), findsOneWidget);
    expect(find.text('Yato ha eliminato il luogo «Kamakura»'), findsOneWidget);
  }, skip: !amaterasuPreview);
}
