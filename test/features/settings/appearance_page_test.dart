// Test automatici della pagina "Aspetto" (Extra E2): ogni scelta si salva
// subito nel profilo (archivio finto), la valuta di visualizzazione mostra
// quella predefinita quando non è scelta e si torna al valore automatico
// con la ×; frase introduttiva e card come Privacy (COERENZA F), a tutta
// larghezza su schermo largo e senza errori di spazio al 130 % su telefono.
// Nella 2.0.0 (blocco G) le scelte si provano nell'anteprima e si salvano
// con Conferma; il Testo sta in Accessibilità (sesto giro, blocco D).
// Casi, ad esempio: "choices are saved at once", "display currency follows the default".

import 'package:amaterasutrip/core/appearance/amaterasu_appearance.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/appearance/appearance_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/appearance/amaterasu_appearance_test.dart'
    show FakeAppearanceStore;

Future<FakeAppearanceStore> open(
  WidgetTester tester, [
  AmaterasuAppearance? remote,
  double width = 900,
  double height = 1600,
]) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({});
  final store = FakeAppearanceStore(remote);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [amaterasuAppearanceStoreProvider.overrideWithValue(store)],
      child: const MaterialApp(
        locale: Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: AppearancePage(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return store;
}

Future<void> tap(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)));
  await tester.tap(find.byKey(Key(key)));
  await tester.pumpAndSettle();
}

/// Blocco G: the choices on trial are saved only with Conferma.
Future<void> confirm(WidgetTester tester, FakeAppearanceStore store) async {
  if (!amaterasuSettingsV2Enabled) return;
  expect(store.saved, isEmpty, reason: 'nothing saved before Conferma');
  await tap(tester, 'appearance-confirm');
}

/// Sesto giro, blocco D: Tema at the top, the text size in Accessibilità.
const textHere = !amaterasuImpostazioniTavoleEnabled;

void main() {
  testWidgets('choices are saved at once', (tester) async {
    final store = await open(tester);
    expect(find.textContaining('Scegli come'), findsOneWidget);
    if (textHere) {
      await tap(tester, 'appearance-card-text');
      await tap(tester, 'appearance-text-120');
    }
    await tap(tester, 'appearance-card-units');
    await tap(tester, 'appearance-units-mi');
    await tap(tester, 'appearance-card-datetime');
    await tap(tester, 'appearance-date-ymd');
    await tap(tester, 'appearance-time-12');
    await confirm(tester, store);
    expect(store.saved.last.toMap(), {
      if (textHere) 'textScale': 120,
      'units': 'mi',
      'dateFormat': 'ymd',
      'timeFormat': '12',
    });
    // The card shows the current choice as its description.
    expect(find.text(textHere ? '120%' : 'Miglia'), findsWidgets);
    await tap(tester, 'appearance-card-currencies');
    expect(find.textContaining('Gli importi originali'), findsOneWidget);
  });

  testWidgets('display currency follows the default, × goes back', (
    tester,
  ) async {
    final store = await open(
      tester,
      const AmaterasuAppearance(defaultCurrency: 'EUR'),
    );
    await tap(tester, 'appearance-card-currencies');
    expect(
      find.text('Valuta di visualizzazione: come le nuove voci (EUR)'),
      findsOneWidget,
    );
    await tap(tester, 'appearance-default-currency-clear');
    await confirm(tester, store);
    expect(store.saved.last.defaultCurrency, isNull);
    expect(
      find.text('Valuta di visualizzazione: quella originale'),
      findsOneWidget,
    );
  });

  testWidgets('wide screen: cards as wide as the page', (tester) async {
    await open(tester, null, 1400);
    final card = tester.getSize(
      find.byKey(
        Key(textHere ? 'appearance-card-text' : 'appearance-card-theme'),
      ),
    );
    expect(card.width, greaterThan(1300));
  });

  testWidgets('phone at 130% without overflow, every card open', (
    tester,
  ) async {
    await open(tester, const AmaterasuAppearance(textScale: 130), 390);
    for (final id in [
      textHere ? 'text' : 'theme',
      'units',
      'datetime',
      'currencies',
    ]) {
      await tap(tester, 'appearance-card-$id');
    }
    expect(tester.takeException(), isNull);
  });

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets(
      'giro 20 (S116): Annulla and Conferma in view at $width',
      (tester) async {
        await open(tester, null, width, 640);
        for (final key in ['appearance-cancel', 'appearance-confirm']) {
          expect(find.byKey(Key(key)).hitTestable(), findsOneWidget);
        }
      },
      skip: !(amaterasuSettingsV2Enabled && amaterasuPuntiMinoriEnabled),
    );
  }
}
