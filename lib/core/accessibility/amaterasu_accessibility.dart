// Preferenze di Accessibilità (decisione 8, blocco G): font per la
// dislessia, più spazio, grassetto, riduci animazioni e avvisi più lunghi.
// Restano solo su questo dispositivo: nessun dato sul server.

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

class AmaterasuAccessibility {
  const AmaterasuAccessibility({
    this.dyslexiaFont = false,
    this.moreSpacing = false,
    this.boldText = false,
    this.reduceMotion = false,
    this.longToasts = false,
  });

  final bool dyslexiaFont, moreSpacing, boldText, reduceMotion, longToasts;

  /// The value of the device, read by the toast (no context there).
  static AmaterasuAccessibility current = const AmaterasuAccessibility();

  static const prefsKey = 'amaterasu.accessibility';

  /// "Avvisi più lunghi": 10 seconds instead of [normal].
  static Duration toastDuration(Duration normal) =>
      current.longToasts ? const Duration(seconds: 10) : normal;

  AmaterasuAccessibility copy({
    bool? dyslexiaFont,
    bool? moreSpacing,
    bool? boldText,
    bool? reduceMotion,
    bool? longToasts,
  }) => AmaterasuAccessibility(
    dyslexiaFont: dyslexiaFont ?? this.dyslexiaFont,
    moreSpacing: moreSpacing ?? this.moreSpacing,
    boldText: boldText ?? this.boldText,
    reduceMotion: reduceMotion ?? this.reduceMotion,
    longToasts: longToasts ?? this.longToasts,
  );

  Map<String, bool> toMap() => {
    'dyslexiaFont': dyslexiaFont,
    'moreSpacing': moreSpacing,
    'boldText': boldText,
    'reduceMotion': reduceMotion,
    'longToasts': longToasts,
  };

  factory AmaterasuAccessibility.fromMap(Object? raw) {
    if (raw is! Map) return const AmaterasuAccessibility();
    bool on(String k) => raw[k] == true;
    return AmaterasuAccessibility(
      dyslexiaFont: on('dyslexiaFont'),
      moreSpacing: on('moreSpacing'),
      boldText: on('boldText'),
      reduceMotion: on('reduceMotion'),
      longToasts: on('longToasts'),
    );
  }

  /// [theme] with the chosen font and spacing (unchanged when off).
  ThemeData themeOf(ThemeData theme) {
    if (!dyslexiaFont && !moreSpacing) return theme;
    TextStyle? fix(TextStyle? s) => s?.copyWith(
      fontFamily: dyslexiaFont ? amaterasuDyslexiaFont : null,
      height: moreSpacing ? 1.6 : null,
      letterSpacing: moreSpacing ? 0.6 : null,
    );
    final t = theme.textTheme;
    return theme.copyWith(
      textTheme: t.copyWith(
        displayLarge: fix(t.displayLarge),
        displayMedium: fix(t.displayMedium),
        displaySmall: fix(t.displaySmall),
        headlineLarge: fix(t.headlineLarge),
        headlineMedium: fix(t.headlineMedium),
        headlineSmall: fix(t.headlineSmall),
        titleLarge: fix(t.titleLarge),
        titleMedium: fix(t.titleMedium),
        titleSmall: fix(t.titleSmall),
        bodyLarge: fix(t.bodyLarge),
        bodyMedium: fix(t.bodyMedium),
        bodySmall: fix(t.bodySmall),
        labelLarge: fix(t.labelLarge),
        labelMedium: fix(t.labelMedium),
        labelSmall: fix(t.labelSmall),
      ),
    );
  }

  /// [data] with bold text and reduced motion when chosen.
  MediaQueryData mediaOf(MediaQueryData data) => data.copyWith(
    boldText: data.boldText || boldText,
    disableAnimations: data.disableAnimations || reduceMotion,
  );
}

class AmaterasuAccessibilityNotifier extends Notifier<AmaterasuAccessibility> {
  @override
  AmaterasuAccessibility build() {
    _load();
    return AmaterasuAccessibility.current;
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AmaterasuAccessibility.prefsKey);
    if (raw == null) return;
    try {
      _apply(AmaterasuAccessibility.fromMap(jsonDecode(raw)));
    } catch (_) {}
  }

  void _apply(AmaterasuAccessibility value) {
    AmaterasuAccessibility.current = value;
    state = value;
  }

  Future<void> update(AmaterasuAccessibility value) async {
    _apply(value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AmaterasuAccessibility.prefsKey,
      jsonEncode(value.toMap()),
    );
  }
}

final amaterasuAccessibilityProvider =
    NotifierProvider<AmaterasuAccessibilityNotifier, AmaterasuAccessibility>(
      AmaterasuAccessibilityNotifier.new,
    );
