// Blocco B: la card comune dei popup (Hikari in testa, fumetto col nome,
// titolo, testo, pulsanti al centro), il pannello comune che la usa e la
// regola "una sola Hikari" mentre il popup è aperto.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_popup_card.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  setUp(() => amaterasuMascotAnimation = false);
  tearDown(() => amaterasuPopupHikariCount.value = 0);

  testWidgets('card: Hikari, fumetto con il nome, titolo e pulsanti', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        const Center(
          child: AmaterasuPopupCard(
            mood: HikariMood.seria,
            line: 'Sicuro?',
            title: 'Eliminare Fuunji?',
            message: 'Sparisce per tutti.',
            actions: [Text('Annulla'), Text('Elimina')],
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byKey(const Key('popup-hikari')), findsOneWidget);
    expect(find.text('Hikari'), findsOneWidget);
    expect(find.text('Sicuro?'), findsOneWidget);
    expect(find.text('Eliminare Fuunji?'), findsOneWidget);
    expect(find.text('Elimina'), findsOneWidget);
    // Hikari esce dal bordo alto: sta sopra la card.
    final hikari = tester.getTopLeft(find.byKey(const Key('popup-hikari')));
    final card = tester.getTopLeft(find.byKey(const Key('popup-card')));
    expect(hikari.dy, lessThan(card.dy));
  });

  testWidgets('senza espressione niente Hikari', (tester) async {
    await tester.pumpWidget(
      _app(const AmaterasuPopupCard(title: 'Titolo', actions: [])),
    );
    expect(find.byKey(const Key('popup-hikari')), findsNothing);
  });

  testWidgets('pannello comune: card al centro, una sola Hikari', (
    tester,
  ) async {
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showAmaterasuSheet<void>(
              context,
              lucien: true,
              builder: (_) => const Text('Contenuto'),
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    expect(find.text('Contenuto'), findsOneWidget);
    expect(find.byKey(const Key('popup-card')), findsOneWidget);
    expect(amaterasuPopupHikariCount.value, 1);
    expect(amaterasuMascotHidden(), isTrue);
    expect(amaterasuMascotHidden(inPopup: true), isFalse);
    Navigator.of(tester.element(find.text('Contenuto'))).pop();
    await tester.pumpAndSettle();
    expect(amaterasuPopupHikariCount.value, 0);
  });
}
