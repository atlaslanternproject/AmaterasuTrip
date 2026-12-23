// Ottavo giro, blocco F (R2): con il pannello a destra la card riassume:
// nome, date, il primo stato e una riga; dettagli, link, piè di pagina,
// matita e azioni li aggiunge il pannello.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_card.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _card() => ProviderScope(
  child: MaterialApp(
    locale: const Locale('it'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const Scaffold(
      body: TripSectionCard(
        keyPrefix: 'r',
        summary: true,
        entry: TripSectionEntry(
          id: 'x',
          icon: Icons.restaurant_rounded,
          title: 'Kamakura',
          subtitle: 'Via Roma 1',
          highlight: 'mer 18 ago',
          photoPlaceId: 'abc',
        ),
        actions: SizedBox.shrink(),
      ),
    ),
  ),
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('summary card: name, dates, first status, one line', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: TripSectionCard(
              keyPrefix: 'r',
              summary: true,
              onEdit: () {},
              entry: const TripSectionEntry(
                id: 'x',
                icon: Icons.restaurant_rounded,
                title: 'Kamakura',
                subtitle: 'Via Roma 1',
                highlight: 'mer 18 ago',
                chips: [
                  TripSectionChip(
                    label: 'Prenotato',
                    color: AmaterasuColors.accentGold,
                  ),
                  TripSectionChip(
                    label: 'Sushi',
                    color: AmaterasuColors.textSecondary,
                  ),
                ],
                lines: [TripSectionLine(Icons.notes_rounded, 'Una nota')],
              ),
              actions: const Text('azioni'),
              footer: const Text('spesa'),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    // Nono giro, blocco C: the address is in the panel (see below).
    final address = !amaterasuPannelliMappaEnabled;
    for (final shown in [
      'Kamakura',
      if (address) 'Via Roma 1',
      'mer 18 ago',
      'Prenotato',
    ]) {
      expect(find.text(shown), findsOneWidget);
    }
    for (final hidden in [
      if (!address) 'Via Roma 1',
      'Sushi',
      'Una nota',
      'azioni',
      'spesa',
    ]) {
      expect(find.text(hidden), findsNothing);
    }
    expect(find.byKey(const Key('r-edit-x')), findsNothing);
  });

  // Nono giro, blocco C (G12): the address and the photo are in the panel.
  testWidgets('summary card without address and empty photo', (tester) async {
    await tester.pumpWidget(_card());
    await tester.pump();
    expect(find.text('Kamakura'), findsOneWidget);
    expect(find.text('mer 18 ago'), findsOneWidget);
    expect(find.text('Via Roma 1'), findsNothing);
    expect(find.text('Mostra foto'), findsNothing);
  }, skip: !amaterasuPreview);
}
