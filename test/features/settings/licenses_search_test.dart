// Test delle Licenze con ricerca (blocco G): tipo di licenza riconosciuto
// dal testo e filtro per nome della libreria.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/settings/presentation/pages/information/information_licenses_search.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  test('tipo di licenza', () {
    expect(
      licenseKindOf('Permission is hereby granted, free of charge'),
      'MIT',
    );
    expect(licenseKindOf('Apache License Version 2.0'), 'Apache-2.0');
    expect(
      licenseKindOf(
        'Redistribution and use in source and binary forms... Neither the name',
      ),
      'BSD-3-Clause',
    );
    expect(licenseKindOf('altro'), '');
  });

  testWidgets('cerca una libreria', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: InformationLicensesSearch(
            licenses: [
              const LicenseEntryWithLineBreaks(['go_router'], 'BSD'),
              const LicenseEntryWithLineBreaks(['intl'], 'BSD'),
            ],
          ),
        ),
      ),
    );
    expect(find.text('go_router'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'intl');
    await tester.pump();
    expect(find.text('go_router'), findsNothing);
    expect(find.byKey(const Key('licenses-item-1')), findsOneWidget);
  });
}
