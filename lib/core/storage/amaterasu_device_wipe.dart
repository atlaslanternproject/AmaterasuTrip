// Pulizia del dispositivo all'uscita e all'eliminazione dell'account: chi
// entra dopo con un altro account parte pulito. Si cancellano tutte le
// preferenze salvate dall'app sul dispositivo, tranne [amaterasuKeepOnWipe],
// e le immagini tenute in memoria. Le scelte salvate sull'account tornano.

import 'package:flutter/painting.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keys that stay. Every key needs its reason:
const Set<String> amaterasuKeepOnWipe = {
  // Lingua scelta sul dispositivo: serve già nella pagina di accesso.
  'app_language',
  // Ultima versione di cui si sono viste le Novità: è del dispositivo, non
  // della persona; senza, le stesse Novità ricomparirebbero.
  'whatsNew.lastSeenVersion',
};

/// Removes the app's preferences (except [amaterasuKeepOnWipe]) and the
/// image cache. Never throws.
Future<void> wipeAmaterasuDevice() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    for (final key in prefs.getKeys().toList()) {
      if (!amaterasuKeepOnWipe.contains(key)) await prefs.remove(key);
    }
  } catch (_) {
    // The sign-out must go on anyway.
  }
  PaintingBinding.instance.imageCache
    ..clear()
    ..clearLiveImages();
}
