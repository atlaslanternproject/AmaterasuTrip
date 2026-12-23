// Menu "⋮" degli strumenti di una pagina (giro 11, D1): le voci si vedono
// al tocco e ognuna fa la sua azione (es. Cerca e Aggiorna in Bucket list).

import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('le voci del menu fanno la loro azione', (tester) async {
    final done = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            actions: [
              AmaterasuPageMenu(
                menuKey: 'page-menu',
                items: [
                  ('page-search', 'Cerca', () => done.add('search')),
                  ('page-refresh', 'Aggiorna', () => done.add('refresh')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('page-menu')));
    await tester.pumpAndSettle();
    expect(find.text('Cerca'), findsOneWidget);
    await tester.tap(find.byKey(const Key('page-refresh')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('page-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('page-search')));
    await tester.pumpAndSettle();
    expect(done, ['refresh', 'search']);
  });
}
