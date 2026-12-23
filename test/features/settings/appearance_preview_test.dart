// Test dell'anteprima di Aspetto (blocco G, decisione 8): la riga usa le
// scelte in prova (data, 12 ore, miglia) e Annulla / Conferma sono attivi
// solo quando qualcosa è cambiato.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/appearance/appearance_preview.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<void> _open(WidgetTester tester, Widget child) => tester.pumpWidget(
  MaterialApp(
    locale: const Locale('it'),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: Scaffold(body: child),
  ),
);

void main() {
  testWidgets('anteprima e pulsanti', (tester) async {
    var confirmed = 0;
    await _open(
      tester,
      AppearancePreview(
        draft: const AmaterasuAppearance(
          dateFormat: 'dmy',
          timeFormat: '12',
          units: 'mi',
        ),
        changed: true,
        onCancel: () {},
        onConfirm: () => confirmed++,
      ),
    );
    final line = tester
        .widget<Text>(find.byKey(const Key('appearance-preview-line')))
        .data!;
    expect(line, contains('14/04/2027'));
    expect(line, contains('8:30 PM'));
    expect(line, contains('mi'));
    await tester.tap(find.byKey(const Key('appearance-confirm')));
    expect(confirmed, 1);
  });

  testWidgets('niente da confermare', (tester) async {
    await _open(
      tester,
      AppearancePreview(
        draft: const AmaterasuAppearance(),
        changed: false,
        onCancel: () {},
        onConfirm: () {},
      ),
    );
    final b = tester.widget<AmaterasuButton>(
      find.byKey(const Key('appearance-confirm')),
    );
    expect(b.onPressed, isNull);
  });
}
