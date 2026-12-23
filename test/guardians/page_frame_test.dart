// Guardiano della cornice di pagina (decisione 1 del 15/12/2026 notte): su
// computer e tablet nessuna pagina si allarga a tutto lo schermo. Le pagine
// nelle shell passano da AmaterasuNavigation (che usa AmaterasuPageFrame);
// le pagine fuori dalle shell (accesso, invito) devono usare la cornice o
// una larghezza massima di AmaterasuLayout. Se fallisce: avvolgi il
// contenuto in AmaterasuPageFrame(kind: AmaterasuPageKind.form, ...).

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_page_kinds.dart';

/// Pages the router opens outside the two shells.
const _outsideShells = [
  'lib/features/auth/presentation/pages/auth_page.dart',
  'lib/features/auth/presentation/pages/register_page.dart',
  'lib/features/auth/presentation/pages/verify_email_page.dart',
  'lib/features/auth/presentation/pages/create_username_page.dart',
  'lib/features/trips/presentation/pages/invite/trip_invite_page.dart',
];

void main() {
  test('le shell e le pagine fuori dalle shell hanno la cornice', () {
    final nav = File(
      'lib/core/widgets/navigation/amaterasu_navigation.dart',
    ).readAsStringSync();
    expect(nav, contains('AmaterasuPageFrame('));
    final missing = [
      for (final path in _outsideShells)
        if (!RegExp(
          r'AmaterasuPageFrame\(|maxWidth: AmaterasuLayout\.',
        ).hasMatch(File(path).readAsStringSync()))
          path,
    ];
    expect(missing, isEmpty, reason: 'Pagine senza cornice: vedi in cima.');
  });

  test('tipo di pagina per rotta', () {
    expect(amaterasuPageKindFor('/trips/create'), AmaterasuPageKind.form);
    expect(amaterasuPageKindFor('/trips'), AmaterasuPageKind.wide);
    expect(amaterasuPageKindFor('/trips/t1/more/map'), AmaterasuPageKind.full);
    expect(amaterasuPageKindFor('/trips/t1/itinerary'), AmaterasuPageKind.full);
    expect(
      amaterasuPageKindFor('/trips/t1/more/restaurants'),
      AmaterasuPageKind.wide,
    );
    expect(
      amaterasuPageKindFor('/trips/t1/more/audit'),
      AmaterasuPageKind.list,
    );
    expect(amaterasuPageKindFor('/settings/profile'), AmaterasuPageKind.list);
  });

  testWidgets('computer: colonna centrata; telefono: com era', (tester) async {
    Future<double> widthAt(double screen, AmaterasuPageKind kind) async {
      tester.view.physicalSize = Size(screen, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: AmaterasuPageFrame(
            kind: kind,
            enabled: true,
            child: const SizedBox.expand(key: Key('page')),
          ),
        ),
      );
      return tester.getSize(find.byKey(const Key('page'))).width;
    }

    // Spazi v2: lists in the column of the cards (820), before 1050.
    expect(
      await widthAt(1920, AmaterasuPageKind.list),
      amaterasuSpacesV2Enabled
          ? AmaterasuLayout.listMaxWidth
          : AmaterasuLayout.wideMaxWidth,
    );
    expect(await widthAt(1920, AmaterasuPageKind.form), 520);
    expect(await widthAt(1920, AmaterasuPageKind.full), 1920);
    expect(await widthAt(390, AmaterasuPageKind.list), 390);
  });
}
