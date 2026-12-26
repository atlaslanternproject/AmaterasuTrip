// Giro 14, punto 27: Gestione viaggio non parla di "Firestore", "Elimina
// viaggio" ha l'icona rossa e con "Autorizzazione richiesta" dice cosa fare
// e mostra il pulsante "Ricollega Google Drive" (dal giro 18 nella pagina
// Cartella Drive). 360, 390 e 1280 px.

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';

void main() {
  test('nessun "Firestore" nei testi di Gestione viaggio', () {
    for (final f in ['lib/l10n/app_it.arb', 'lib/l10n/app_en.arb']) {
      final map = jsonDecode(File(f).readAsStringSync()) as Map;
      for (final e in map.entries) {
        if (!(e.key as String).startsWith('tripManagement')) continue;
        expect('${e.value}', isNot(contains('Firestore')), reason: e.key);
      }
    }
  });

  // Giro 18: la cartella ha una pagina sua (trip_drive_folder_test prova
  // il pulsante "Ricollega Google Drive"); qui resta Elimina in rosso.
  test('Autorizzazione richiesta: testo che dice cosa fare; Elimina rosso', () {
    final it = jsonDecode(File('lib/l10n/app_it.arb').readAsStringSync());
    expect(
      it['tripDriveFolderNeedsPermission'],
      contains('Ricollega Google Drive'),
    );
    final page = File(
      'lib/features/trips/presentation/pages/workspace/settings/management/'
      'trip_management_settings_page.dart',
    ).readAsStringSync();
    expect(page, contains('danger: true'));
    expect(page, isNot(contains('cloudArchive')));
  });

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('Elimina viaggio con l\'icona rossa a $width px', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AmaterasuSettingsCard(
              icon: Icons.delete_forever_rounded,
              title: 'Elimina viaggio',
              subtitle: 'Per sempre',
              onTap: () {},
              danger: true,
            ),
          ),
        ),
      );
      final badge = tester.widget<AmaterasuIconBadge>(
        find.byType(AmaterasuIconBadge),
      );
      expect(badge.color, AmaterasuColors.error);
    }, skip: !amaterasuPreview);
  }
}
