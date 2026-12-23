// Aiuto comune delle fotografie dell'anteprima (quinto giro, blocchi G e
// M): font veri (Roboto, icone, Noto Serif) e tema dell'app con Roboto dove
// lo stile non dice il font, come fa il browser. Usato da test/screenshots.

import 'dart:io';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/app_theme.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

/// The photos are taken only on request, as before the 2.0.0 (the novelties
/// were off then): they compare with the images in docs/v2.0.0/screenshot,
/// outside Git. To take them again: flutter test --update-goldens
/// --dart-define=AMATERASU_SCREENSHOTS=true test/screenshots
const amaterasuScreenshots =
    amaterasuPreview && bool.fromEnvironment('AMATERASU_SCREENSHOTS');

Future<void> _font(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final path in paths) {
    final bytes = File(path).readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

Future<void> screenshotFonts() async {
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

/// Takes the picture of [home] at [size] in docs/v2.0.0/screenshot.
Future<void> screenshot(
  WidgetTester tester,
  Widget home,
  Size size,
  String name, {
  List<Override> overrides = const [],
  bool noRetry = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      // Errors stay errors (no automatic retry) when [noRetry].
      retry: noRetry ? (_, _) => null : null,
      child: MaterialApp(
        theme: _withRoboto(appTheme),
        debugShowCheckedModeBanner: false,
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
  await expectLater(
    find.byType(MaterialApp),
    matchesGoldenFile('../../docs/v2.0.0/screenshot/$name.png'),
  );
}
