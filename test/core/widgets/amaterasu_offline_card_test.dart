// Test della card "Senza rete" (decisione 11): compare senza rete con la
// sua Hikari, nasconde le altre Hikari e sparisce quando la rete torna.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/network/amaterasu_online_provider.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_offline_card.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

void main() {
  setUp(() => amaterasuMascotAnimation = false);
  tearDown(() {
    amaterasuMascotAnimation = true;
    amaterasuOfflineCardShown.value = false;
  });

  testWidgets('senza rete e ritorno', (tester) async {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: c,
        child: MaterialApp(
          locale: const Locale('it'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const Scaffold(
            body: Stack(
              children: [
                Center(child: AmaterasuMascot(key: Key('other'))),
                AmaterasuOfflineCard(),
              ],
            ),
          ),
        ),
      ),
    );
    expect(find.byKey(const Key('offline-card')), findsNothing);
    expect(find.byType(Image), findsOneWidget);

    c.read(amaterasuOnlineProvider.notifier).set(false);
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('offline-card')), findsOneWidget);
    expect(find.textContaining('Senza rete.'), findsOneWidget);
    // Only the Hikari of the card.
    expect(find.byType(Image), findsOneWidget);

    c.read(amaterasuOnlineProvider.notifier).set(true);
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('offline-card')), findsNothing);
    expect(find.byType(Image), findsOneWidget);
  });
}
