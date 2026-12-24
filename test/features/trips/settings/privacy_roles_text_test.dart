// Giro 14, punti 4 e 5: nei testi visibili niente OWNER/TRAVELER, "policy
// centrale" o "dalla sezione Viaggiatori"; i ruoli spiegati con le stesse
// frasi in Privacy e nella pagina Ruoli.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final lang in ['it', 'en']) {
    test('testi dei ruoli veri ($lang)', () {
      final arb =
          jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync())
              as Map<String, dynamic>;
      final bad = RegExp(
        r'\bOWNER\b|\bTRAVELER\b|policy (centrale|del viaggio)|central access policy|trip policy|'
        r'sezione Viaggiatori|Travellers section',
      );
      final offenders = [
        for (final e in arb.entries)
          if (!e.key.startsWith('@') &&
              e.value is String &&
              bad.hasMatch(e.value as String))
            e.key,
      ];
      expect(offenders, isEmpty);
    });
  }

  test('Privacy usa le frasi dei ruoli della pagina Ruoli', () {
    const privacy =
        'lib/features/trips/presentation/pages/workspace/'
        'settings/privacy/trip_privacy_settings_page.dart';
    const roles =
        'lib/features/trips/presentation/pages/workspace/'
        'settings/travellers/trip_roles_page.dart';
    for (final path in [privacy, roles]) {
      expect(
        File(path).readAsStringSync(),
        contains('tripRolesAbout('),
        reason: path,
      );
    }
  });

  test('la pillola in Viaggiatori dice il ruolo vero (punto 5)', () {
    final card = File(
      'lib/features/trips/presentation/pages/workspace/settings/'
      'travellers/trip_travellers_member_card.dart',
    ).readAsStringSync();
    expect(card, contains('tripMemberRoleName(l10n, member)'));
  });
}
