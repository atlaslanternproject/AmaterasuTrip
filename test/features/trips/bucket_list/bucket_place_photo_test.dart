// Test della foto delle attività della bucket list con le regole di costo
// (30/11/2026): all'apertura nessuna richiesta, solo "Mostra foto"; dopo il
// tocco il luogo è ricordato per la sessione e il pulsante sparisce.

import 'package:amaterasutrip/core/places/amaterasu_photo_budget.dart';
import 'package:amaterasutrip/features/trips/bucket_list/presentation/widgets/bucket_place_photo.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(AmaterasuPhotoBudget.reset);

  testWidgets('no request when shown; one on tap, remembered', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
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
    );
    await tester.pumpAndSettle();
    expect(AmaterasuPhotoBudget.known('ChIJ1'), isFalse);
    await tester.tap(find.byKey(const Key('bucket-photo-load')));
    await tester.pumpAndSettle();
    expect(AmaterasuPhotoBudget.known('ChIJ1'), isTrue);
    expect(find.byKey(const Key('bucket-photo-load')), findsNothing);
  });
}
