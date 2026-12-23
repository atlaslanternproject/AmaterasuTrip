// Giro 11, B3 (2.0.1): le azioni del dettaglio sono una griglia ordinata,
// uguale in tutte le sezioni, ed Elimina non resta mai da solo su una riga.
// Prova con 3, 4 e 5 azioni, a 390 e 1280 px, testo al 100/130/200%.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../screenshots/screenshot_kit.dart';

Widget _button(String label) => AmaterasuButton.secondary(
  key: Key('b-$label'),
  icon: Icons.map_rounded,
  label: label,
  onPressed: () {},
);

void main() {
  setUpAll(screenshotFonts);

  for (final width in [390.0, 1280.0]) {
    for (final scale in [1.0, 1.3, 2.0]) {
      for (final count in [1, 2, 3]) {
        testWidgets(
          'Elimina is never alone ($width, $scale, ${count + 2} actions)',
          (tester) async {
            tester.view.physicalSize = Size(width, 900);
            tester.view.devicePixelRatio = 1;
            tester.platformDispatcher.textScaleFactorTestValue = scale;
            addTearDown(tester.view.reset);
            addTearDown(
              tester.platformDispatcher.clearTextScaleFactorTestValue,
            );
            await tester.pumpWidget(
              MaterialApp(
                home: Scaffold(
                  body: Padding(
                    padding: const EdgeInsets.all(16),
                    child: SizedBox(
                      width: width >= 1000 ? 400 : null,
                      child: AmaterasuInfoActions(
                        primary: AmaterasuButton.primary(
                          key: const Key('b-main'),
                          icon: Icons.edit_rounded,
                          label: 'Modifica',
                          onPressed: () {},
                        ),
                        secondary: [
                          for (final l in [
                            'Aggiungi all\'itinerario',
                            'Apri in Maps',
                            'Contatta',
                          ].take(count))
                            _button(l),
                        ],
                        delete: AmaterasuButton.destructive(
                          key: const Key('b-delete'),
                          icon: Icons.delete_outline_rounded,
                          label: 'Elimina',
                          onPressed: () {},
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
            final delete = tester.getRect(find.byKey(const Key('b-delete')));
            final others = find.byWidgetPredicate(
              (w) =>
                  w is AmaterasuButton &&
                  w.key != const Key('b-delete') &&
                  w.key.toString().contains('b-'),
            );
            final sameRow = others.evaluate().where(
              (e) =>
                  (tester.getRect(find.byWidget(e.widget)).top - delete.top)
                      .abs() <
                  1,
            );
            expect(sameRow, isNotEmpty, reason: 'Elimina alone on its row');
          },
          skip: !amaterasuPopupBarraEnabled,
        );
      }
    }
  }
}
