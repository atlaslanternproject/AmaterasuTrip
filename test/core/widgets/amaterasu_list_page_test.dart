// Test della pagina a elenco comune (quinto giro, blocco E): attesa, errore,
// stato vuoto ed elenco; il tasto "+" fluttuante e la parte sopra (schede).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_list_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Widget _page(AsyncValue<List<String>> items) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: AmaterasuListPage<String>(
    header: const Text('Titolo'),
    top: const Text('Schede'),
    items: items,
    errorText: 'Non caricato',
    empty: const Text('Vuoto'),
    floatingAdd: const Icon(Icons.add, key: Key('fab')),
    onAdd: () {},
    body: (list) => Column(children: [for (final s in list) Text(s)]),
  ),
);

void main() {
  testWidgets('attesa', (tester) async {
    await tester.pumpWidget(_page(const AsyncLoading()));
    expect(find.byType(AmaterasuLoader), findsOneWidget);
    expect(find.text('Titolo'), findsOneWidget);
    expect(find.text('Schede'), findsOneWidget);
  });

  testWidgets('errore', (tester) async {
    await tester.pumpWidget(
      _page(const AsyncError(AmaterasuListError('x'), StackTrace.empty)),
    );
    expect(find.text('Non caricato'), findsOneWidget);
  });

  testWidgets('vuoto ed elenco', (tester) async {
    await tester.pumpWidget(_page(const AsyncData([])));
    expect(find.text('Vuoto'), findsOneWidget);
    await tester.pumpWidget(_page(const AsyncData(['Kyoto', 'Nara'])));
    expect(find.text('Kyoto'), findsOneWidget);
    expect(find.text('Nara'), findsOneWidget);
    expect(find.byKey(const Key('fab')), findsOneWidget);
  });
}
