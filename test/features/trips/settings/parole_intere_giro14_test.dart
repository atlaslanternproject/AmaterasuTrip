// Giro 14, punto 18: a 360 e 390 px nessuna parola spezzata a metà nei
// pulsanti del ruolo del popup di un viaggiatore ("Passa il ruolo di
// Organizzatore", "Solo lettura").

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/data/repositories/trip_member_repository.dart';
import 'package:amaterasutrip/features/trips/models/trip_member.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/travellers/trip_member_role_actions.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/travellers/trip_travellers_info_row.dart';
import 'package:amaterasutrip/features/trips/providers/trip_member_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../../../screenshots/screenshot_kit.dart';
import '../../../support/amaterasu_broken_words.dart';

class _Repo implements TripMemberRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  for (final width in [360.0, 390.0]) {
    testWidgets('pulsanti del ruolo interi a $width px', (tester) async {
      await screenshotFonts();
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [tripMemberRepositoryProvider.overrideWithValue(_Repo())],
          child: MaterialApp(
            locale: const Locale('it'),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(
              body: Padding(
                // The same edge as the member's sheet.
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: TripMemberRoleActions(
                  tripId: 't1',
                  member: TripMember(
                    uid: 'u2',
                    role: 'editor',
                    username: 'leo',
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(amaterasuBrokenWords(tester), isEmpty);
    });
  }

  // Content width of the member popup on a 360 px phone (about 190 px).
  for (final width in [190.0, 240.0, 1280.0]) {
    testWidgets('riga Ruolo intera a $width px', (tester) async {
      await screenshotFonts();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: width,
                child: const Column(
                  children: [
                    TripTravellersInfoRow(
                      label: 'Ruolo',
                      value: 'Organizzatore',
                    ),
                    TripTravellersInfoRow(
                      label: 'eSIM / connessione internet',
                      value: 'Non indicato',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(amaterasuBrokenWords(tester), isEmpty);
    });
  }
}
