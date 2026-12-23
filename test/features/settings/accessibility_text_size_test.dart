// Grandezza del testo nella 2.0.0: sta in Accessibilità (sesto giro, blocco
// D) e si salva subito nel profilo (archivio finto), come prima in Aspetto;
// le altre scelte di Aspetto non cambiano.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/accessibility/accessibility_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/appearance/amaterasu_appearance_test.dart'
    show FakeAppearanceStore;

void main() {
  testWidgets(
    'text size is saved at once from Accessibilità',
    (tester) async {
      tester.view.physicalSize = const Size(900, 1600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      SharedPreferences.setMockInitialValues({});
      final store = FakeAppearanceStore(null);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            amaterasuAppearanceStoreProvider.overrideWithValue(store),
          ],
          child: const MaterialApp(
            locale: Locale('it'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: Scaffold(body: AccessibilityPage()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final chip = find.byKey(const Key('access-text-120'));
      await tester.ensureVisible(chip);
      await tester.tap(chip);
      await tester.pumpAndSettle();
      expect(store.saved.last.toMap(), {'textScale': 120});
    },
    skip: !amaterasuImpostazioniTavoleEnabled,
  );
}
