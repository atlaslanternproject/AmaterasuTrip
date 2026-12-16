// Fotografie della pagina Spese con l'anteprima accesa (quinto giro, blocco
// G), a 390x844 (telefono) e 1440x900 (computer), con i font veri. Di serie
// è saltato; per rifarle (immagini in docs/v2.0.0/screenshot, fuori da Git):
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'dart:io';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/app_theme.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/expenses/trip_expenses_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/trips/budget/presentation/b87_screens_test.dart'
    show legacyApi;

Future<void> _font(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final path in paths) {
    final bytes = File(path).readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

Future<void> _realFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'] ?? 'C:/flutter';
  final material = '$root/bin/cache/artifacts/material_fonts';
  await _font('Roboto', [
    '$material/roboto-regular.ttf',
    '$material/roboto-medium.ttf',
    '$material/roboto-bold.ttf',
  ]);
  await _font('MaterialIcons', ['$material/materialicons-regular.otf']);
  await _font('NotoSerif', ['assets/fonts/NotoSerif-Bold.ttf']);
}

Future<void> _shot(WidgetTester tester, Size size, String name) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: _withRoboto(appTheme),
      debugShowCheckedModeBanner: false,
      locale: const Locale('it'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: TripExpensesPage(tripId: 'trip1', api: legacyApi()),
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  await expectLater(
    find.byType(TripExpensesPage),
    matchesGoldenFile('../../docs/v2.0.0/screenshot/$name.png'),
  );
}

/// On the web text without a family uses the browser default; in tests it
/// would be the box font: Roboto only where no family is set (titles keep
/// their serif).
ThemeData _withRoboto(ThemeData theme) {
  TextStyle? fix(TextStyle? s) =>
      s?.fontFamily == null ? s?.copyWith(fontFamily: 'Roboto') : s;
  final t = theme.textTheme;
  return theme.copyWith(
    textTheme: TextTheme(
      displayLarge: fix(t.displayLarge),
      displayMedium: fix(t.displayMedium),
      displaySmall: fix(t.displaySmall),
      headlineLarge: fix(t.headlineLarge),
      headlineMedium: fix(t.headlineMedium),
      headlineSmall: fix(t.headlineSmall),
      titleLarge: fix(t.titleLarge),
      titleMedium: fix(t.titleMedium),
      titleSmall: fix(t.titleSmall),
      bodyLarge: fix(t.bodyLarge),
      bodyMedium: fix(t.bodyMedium),
      bodySmall: fix(t.bodySmall),
      labelLarge: fix(t.labelLarge),
      labelMedium: fix(t.labelMedium),
      labelSmall: fix(t.labelSmall),
    ),
  );
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(_realFonts);

  testWidgets('Spese telefono 390x844', (tester) async {
    await _shot(tester, const Size(390, 844), 'spese_390x844');
  }, skip: !amaterasuPreview);

  testWidgets('Spese computer 1440x900', (tester) async {
    await _shot(tester, const Size(1440, 900), 'spese_1440x900');
  }, skip: !amaterasuPreview);
}
