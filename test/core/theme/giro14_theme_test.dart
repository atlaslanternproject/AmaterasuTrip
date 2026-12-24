// Giro 14, punti 2 e 6: le sezioni del dettaglio spesa usano il tema
// dell'app (non quello di serie di Flutter, viola) e interruttori, caselle
// e pallini sono arancio dell'app, non rosa.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/app_theme.dart';
import 'package:amaterasutrip/features/trips/budget/presentation/budget_dialog_chrome.dart';

void main() {
  testWidgets('la sezione del dettaglio spesa tiene il tema dell\'app', (
    tester,
  ) async {
    late ThemeData inside;
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: Scaffold(
          body: BudgetDialogChrome.section(
            title: 'Azioni',
            icon: Icons.edit,
            initiallyExpanded: true,
            children: [
              Builder(
                builder: (context) {
                  inside = Theme.of(context);
                  return const Text('x');
                },
              ),
            ],
          ),
        ),
      ),
    );
    expect(inside.colorScheme.primary, appTheme.colorScheme.primary);
    expect(inside.textButtonTheme, appTheme.textButtonTheme);
    expect(inside.chipTheme, appTheme.chipTheme);
  });

  test('interruttori, caselle e pallini arancio', () {
    if (!amaterasuNewThemeEnabled) return;
    const on = {WidgetState.selected};
    expect(appTheme.switchTheme.trackColor?.resolve(on),
        AmaterasuColors.accentOrange);
    expect(appTheme.checkboxTheme.fillColor?.resolve(on),
        AmaterasuColors.accentOrange);
    expect(appTheme.radioTheme.fillColor?.resolve(on),
        AmaterasuColors.accentOrange);
  });
}
