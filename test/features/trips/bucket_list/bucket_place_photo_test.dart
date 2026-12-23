// Test della foto delle attività della bucket list con le regole di costo
// (30/11/2026) e il servizio comune dei luoghi (1.94.0, COERENZA E4):
// all'apertura nessuna richiesta, solo "Mostra foto"; al tocco una sola
// richiesta al servizio comune, il luogo è ricordato e il pulsante sparisce.

import 'package:amaterasutrip/core/places/amaterasu_photo_budget.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_info.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/features/trips/bucket_list/presentation/widgets/bucket_place_photo.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../support/amaterasu_steps.dart';

import '../stays/support/fake_trip_stays.dart' show FakePlaceInfo;

void main() {
  setUp(AmaterasuPhotoBudget.reset);

  testWidgets('no request when shown; one on tap, remembered', (tester) async {
    final info = FakePlaceInfo(
      photosResult: const [
        AmaterasuPlacePhoto(
          url: 'https://p/1',
          authors: [AmaterasuPhotoAuthor(name: 'Aiko')],
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [amaterasuPlaceInfoProvider.overrideWithValue(info)],
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: BucketPlacePhoto(
              placeId: 'ChIJ1',
              height: 160,
              languageCode: 'it',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(info.photoCalls, isEmpty);
    await reachKey(tester, 'bucket-photo-load');
    // The button itself (2.0.0: "Mostra foto" sits on the left of a wide row).
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('bucket-photo-load')),
        matching: find.byType(TextButton),
        matchRoot: true,
      ),
    );
    await tester.pumpAndSettle();
    expect(info.photoCalls, ['ChIJ1']);
    expect(AmaterasuPhotoBudget.known('ChIJ1'), isTrue);
    expect(find.byKey(const Key('bucket-photo-load')), findsNothing);
    expect(find.text('Aiko'), findsOneWidget);
  });
}
