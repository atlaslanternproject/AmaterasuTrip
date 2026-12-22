// Test delle preferenze di Accessibilità (blocco G): lettura sicura,
// tema e MediaQuery invariati da spenti, avvisi da 10 secondi, salvataggio
// solo nel dispositivo.

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/accessibility/amaterasu_accessibility.dart';

void main() {
  tearDown(
    () => AmaterasuAccessibility.current = const AmaterasuAccessibility(),
  );

  test('spente non cambiano nulla', () {
    final theme = ThemeData.dark();
    const a = AmaterasuAccessibility();
    expect(identical(a.themeOf(theme), theme), isTrue);
    const data = MediaQueryData();
    expect(a.mediaOf(data).boldText, isFalse);
    expect(a.mediaOf(data).disableAnimations, isFalse);
  });

  test('font, spazio, grassetto, animazioni', () {
    const a = AmaterasuAccessibility(
      dyslexiaFont: true,
      moreSpacing: true,
      boldText: true,
      reduceMotion: true,
    );
    final body = a.themeOf(ThemeData.dark()).textTheme.bodyMedium!;
    // Lexend with the 2.0.0 interface (sesto giro), Atkinson before.
    expect(
      body.fontFamily,
      amaterasuLexendEnabled ? 'Lexend' : 'AtkinsonHyperlegible',
    );
    expect(body.height, 1.6);
    final m = a.mediaOf(const MediaQueryData());
    expect(m.boldText, isTrue);
    expect(m.disableAnimations, isTrue);
  });

  test('lettura sicura e avvisi', () {
    expect(AmaterasuAccessibility.fromMap('x').longToasts, isFalse);
    const six = Duration(seconds: 6);
    expect(AmaterasuAccessibility.toastDuration(six), six);
    AmaterasuAccessibility.current = const AmaterasuAccessibility(
      longToasts: true,
    );
    expect(
      AmaterasuAccessibility.toastDuration(six),
      const Duration(seconds: 10),
    );
  });

  test('salvate nel dispositivo', () async {
    SharedPreferences.setMockInitialValues({});
    final c = ProviderContainer();
    addTearDown(c.dispose);
    c.read(amaterasuAccessibilityProvider);
    await c
        .read(amaterasuAccessibilityProvider.notifier)
        .update(const AmaterasuAccessibility(boldText: true));
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonDecode(prefs.getString(AmaterasuAccessibility.prefsKey)!);
    expect(raw['boldText'], isTrue);
    expect(c.read(amaterasuAccessibilityProvider).boldText, isTrue);
  });
}
