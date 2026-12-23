// Preferenze dei suggerimenti di Hikari, SOLO sul dispositivo (niente
// Firestore): interruttore generale e suggerimenti già visti, per id
// stabile. "Ripristina" li fa ricomparire tutti una volta.

import 'package:shared_preferences/shared_preferences.dart';

abstract final class HikariTipsStore {
  static const enabledKey = 'hikariTips.enabled';
  static const seenPrefix = 'hikariTip.seen.';

  static Future<bool> enabled() async =>
      (await SharedPreferences.getInstance()).getBool(enabledKey) ?? true;

  static Future<void> setEnabled(bool value) async =>
      (await SharedPreferences.getInstance()).setBool(enabledKey, value);

  /// True when the tip [id] should appear (tips on and not seen yet).
  static Future<bool> shouldShow(String id) async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getBool(enabledKey) ?? true) &&
        !(prefs.getBool('$seenPrefix$id') ?? false);
  }

  static Future<void> markSeen(String id) async =>
      (await SharedPreferences.getInstance()).setBool('$seenPrefix$id', true);

  /// Shows every tip once more.
  static Future<void> resetAll() async {
    final prefs = await SharedPreferences.getInstance();
    for (final key in prefs.getKeys().toList()) {
      if (key.startsWith(seenPrefix)) await prefs.remove(key);
    }
  }
}
