// Provider della lingua scelta dall'utente, salvata sul dispositivo; con il
// blocco G anche "Come il sistema" (la lingua del browser se l'app la ha).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';

final languageProvider = NotifierProvider<LanguageNotifier, Locale>(
  LanguageNotifier.new,
);

/// The saved value of "Come il sistema".
const languageSystemCode = 'system';

/// The language of [platform] when the app has it, otherwise Italian.
Locale languageOfSystem(Locale platform) =>
    AppLocalizations.supportedLocales.any(
      (l) => l.languageCode == platform.languageCode,
    )
    ? Locale(platform.languageCode)
    : const Locale('it');

class LanguageNotifier extends Notifier<Locale> {
  static const String _languageKey = 'app_language';

  /// The language follows the system (blocco G).
  bool followsSystem = false;

  @override
  Locale build() {
    _loadLanguage();
    return const Locale('it');
  }

  Locale get _platform =>
      languageOfSystem(WidgetsBinding.instance.platformDispatcher.locale);

  Future<void> _loadLanguage() async {
    final preferences = await SharedPreferences.getInstance();
    final savedLanguage = preferences.getString(_languageKey);
    if (savedLanguage == languageSystemCode) {
      followsSystem = true;
      state = _platform;
    } else if (savedLanguage != null) {
      state = Locale(savedLanguage);
    }
  }

  Future<void> setLanguage(Locale locale) async {
    followsSystem = false;
    state = locale;
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_languageKey, locale.languageCode);
  }

  Future<void> setSystem() async {
    followsSystem = true;
    state = _platform;
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_languageKey, languageSystemCode);
  }
}
