// Test dei token del tema: scale di raggi e spazi, stili di testo senza
// colore, formati di pagina e colori per ruolo presenti nel tema.

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_motion.dart';
import 'package:amaterasutrip/core/theme/amaterasu_palette.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text.dart';
import 'package:amaterasutrip/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('scale di raggi e spazi', () {
    expect(
      [
        AmaterasuRadius.sm,
        AmaterasuRadius.sm2,
        AmaterasuRadius.md2,
        AmaterasuRadius.lg2,
      ],
      [8, 12, 16, 20],
    );
    expect(AmaterasuRadius.pill, greaterThan(100));
    expect(AmaterasuSpacing.sm2, 12);
  });

  test('stili di testo senza colore', () {
    for (final s in [
      AmaterasuText.display,
      AmaterasuText.title,
      AmaterasuText.section,
      AmaterasuText.body,
      AmaterasuText.bodySmall,
      AmaterasuText.label,
      AmaterasuText.number,
    ]) {
      expect(s.color, isNull);
      expect(s.fontSize, inInclusiveRange(12, 24));
    }
  });

  test('formati di pagina e margini', () {
    expect(AmaterasuLayout.formatOf(400), AmaterasuFormat.phone);
    expect(AmaterasuLayout.formatOf(600), AmaterasuFormat.tablet);
    expect(AmaterasuLayout.formatOf(1099), AmaterasuFormat.tablet);
    expect(AmaterasuLayout.formatOf(1280), AmaterasuFormat.desktop);
    expect(AmaterasuLayout.pagePadding(400), 16);
    expect(AmaterasuLayout.pagePadding(800), 24);
    expect(AmaterasuLayout.pagePadding(1280), 32);
    expect(AmaterasuLayout.minTouch, 48);
  });

  test('durate', () {
    expect(AmaterasuMotion.fast < AmaterasuMotion.normal, isTrue);
    expect(AmaterasuMotion.normal < AmaterasuMotion.slow, isTrue);
  });

  testWidgets('il tema contiene i colori per ruolo', (tester) async {
    late AmaterasuPalette palette;
    await tester.pumpWidget(
      MaterialApp(
        theme: appTheme,
        home: Builder(
          builder: (context) {
            palette = context.amaterasu;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(appTheme.extension<AmaterasuPalette>(), AmaterasuPalette.dark);
    expect(palette.brand, AmaterasuColors.primary);
    expect(palette.textPrimary, AmaterasuColors.textPrimary);
  });
}
