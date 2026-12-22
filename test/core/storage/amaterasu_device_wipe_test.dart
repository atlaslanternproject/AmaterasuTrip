// Test della pulizia del dispositivo: restano solo le chiavi dell'elenco
// (lingua e Novità viste), tutto il resto si cancella.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/storage/amaterasu_device_wipe.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('cancella tutto tranne le chiavi da tenere', () async {
    SharedPreferences.setMockInitialValues({
      'app_language': 'it',
      'whatsNew.lastSeenVersion': '1.121.0',
      'remember_me': true,
      'appearance.v1': '{}',
      'tripSearch.recent.u1.t1': <String>['Kyoto'],
    });
    await wipeAmaterasuDevice();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys(), {'app_language', 'whatsNew.lastSeenVersion'});
  });

  // Lancio 2.0.0: l'ok è arrivato; la pulizia segue l'interfaccia 2.0.0
  // (accesa di serie, spenta con AMATERASU_ANTEPRIMA=false).
  test('pulizia accesa solo con l\'interfaccia 2.0.0', () {
    expect(amaterasuDeviceWipeEnabled, amaterasuPreview);
  });
}
