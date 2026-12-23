// Test dei gruppi di Info paese (blocco F): le voci vanno in Prima di
// partire, Sul posto, Se serve aiuto; i gruppi vuoti non compaiono.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/tools/country_info/trip_country_info_groups.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  test('gruppi senza quelli vuoti', () {
    final l10n = lookupAppLocalizations(const Locale('it'));
    final blocks = tripCountryInfoGroups(l10n, [
      ('plugs', Icons.power_rounded, 'Prese', 'Tipo A'),
      ('emergency', Icons.emergency_rounded, 'Emergenze', '110'),
    ], 'fonte');
    expect(blocks.map((b) => b.key), [
      const Key('country-info-group-0'),
      const Key('country-info-group-2'),
      // P46 (amaterasuPiccoliEnabled): the source once, under the blocks.
      if (amaterasuPiccoliEnabled) const Key('country-info-source'),
    ]);
  });
}
