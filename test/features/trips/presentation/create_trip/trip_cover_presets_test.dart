// Test automatici delle copertine pronte del nuovo viaggio.
// Casi: le 8 copertine con il nome, la scelta, il PNG generato.

import 'package:amaterasutrip/core/theme/amaterasu_cover_presets.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/steps/trip_cover_preset_grid.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/steps/trip_cover_preset_image.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the 8 covers and reports the choice', (tester) async {
    AmaterasuCoverPreset? chosen;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: TripCoverPresetGrid(
            selected: null,
            onSelect: (p) => chosen = p,
          ),
        ),
      ),
    );
    for (final name in [
      'Alba',
      'Tramonto',
      'Mare',
      'Montagna',
      'Città',
      'Notte',
      'Sakura',
      'Sabbia',
    ]) {
      expect(find.text(name), findsOneWidget);
    }
    await tester.tap(find.byKey(const Key('create-trip-cover-sea')));
    expect(chosen, AmaterasuCoverPreset.sea);
  });

  testWidgets('a ready cover becomes a small PNG', (tester) async {
    final file = await tester.runAsync(
      () => tripCoverPresetImage(AmaterasuCoverPreset.dawn),
    );
    final bytes = await tester.runAsync(() => file!.readAsBytes());
    expect(file!.path, endsWith('cover_dawn.png'));
    expect(bytes!.sublist(1, 4), 'PNG'.codeUnits);
    expect(bytes.length, lessThan(5 * 1024 * 1024));
  });
}
