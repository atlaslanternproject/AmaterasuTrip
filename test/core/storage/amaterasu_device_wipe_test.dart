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

  test('pulizia spenta finché non arriva l\'ok', () {
    expect(amaterasuDeviceWipeEnabled, isFalse);
  });
}
