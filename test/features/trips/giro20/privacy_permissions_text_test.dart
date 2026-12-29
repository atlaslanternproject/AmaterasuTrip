// Giro 20, punto 12: Privacy > Permessi dice quello che l'app fa oggi
// (posizione solo con "Vicino a me", file su Drive con drive.file, niente
// notifiche) e la pagina /privacy/ dice lo stesso.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, dynamic> arb(String lang) =>
      jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync())
          as Map<String, dynamic>;

  test('i testi dei permessi non promettono funzioni future', () {
    for (final lang in ['it', 'en']) {
      final a = arb(lang);
      final all = [
        a['privacyPermissionsIntro'],
        a['privacyPermissionsNotificationsBody'],
        a['privacyPermissionsMediaBody'],
        a['privacyPermissionsLocationBody'],
      ].join(' ').toLowerCase();
      expect(all, isNot(contains('saranno disponibili')));
      expect(all, isNot(contains('non utilizza attualmente')));
      expect(all, isNot(contains('become available')));
      expect(all, isNot(contains('does not currently use')));
      expect(all, contains('drive.file'));
      expect(
        a['privacyPermissionsLocationBody'],
        contains(lang == 'it' ? 'Vicino a me' : 'Near me'),
      );
    }
  });

  test('la pagina /privacy/ dice lo stesso', () {
    final html = File('hosting/privacy/index.html').readAsStringSync();
    expect(html, isNot(contains('sarà disponibile e utilizzata')));
    expect(html, isNot(contains('becomes available and is used')));
    expect(html, contains('Vicino a me'));
    expect(html, contains('Near me'));
    expect('drive.file'.allMatches(html).length, greaterThanOrEqualTo(2));
  });
}
