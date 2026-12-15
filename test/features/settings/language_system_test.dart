// Test di "Come il sistema" nella Lingua (blocco G): la lingua del sistema
// se l'app la ha, altrimenti italiano; la scelta si salva nel dispositivo.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/features/settings/providers/language_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('lingua del sistema', () {
    expect(languageOfSystem(const Locale('en', 'US')), const Locale('en'));
    expect(languageOfSystem(const Locale('ja')), const Locale('it'));
  });

  test('salvata come sistema', () async {
    SharedPreferences.setMockInitialValues({});
    final c = ProviderContainer();
    addTearDown(c.dispose);
    c.read(languageProvider);
    await c.read(languageProvider.notifier).setSystem();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('app_language'), languageSystemCode);
    expect(c.read(languageProvider.notifier).followsSystem, isTrue);
    await c.read(languageProvider.notifier).setLanguage(const Locale('en'));
    expect(prefs.getString('app_language'), 'en');
    expect(c.read(languageProvider.notifier).followsSystem, isFalse);
  });
}
