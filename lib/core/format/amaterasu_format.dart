// Formattatori comuni (quinto giro, blocco C, GLOSSARIO.md): un solo modo
// di scrivere date, periodi, soldi e l'ordine dei viaggiatori in tutta
// l'app. Date: "ven 13 ago", "13 ago 2027" se l'anno non è quello in
// corso; periodi "13 – 26 ago"; soldi "6.120 €", decimali solo se servono.

import 'package:intl/intl.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/features/trips/budget/calculations/currency_minor_units.dart';

/// Symbols written after the number; the other currencies keep the code.
const _symbols = {'EUR': '€', 'JPY': '¥', 'USD': '\$', 'GBP': '£'};

/// The symbol of [currency] ("€"), or its code when there is none
/// (giro 20, S35: never "EUR" alone).
String amaterasuCurrencySymbol(String currency) =>
    _symbols[currency] ?? currency;

String _tag(String locale) => locale.split(RegExp('[-_]')).first;

/// "ven 13 ago"; "13 ago 2027" when the year is not the current one.
String amaterasuFormatData(DateTime d, String locale, {DateTime? now}) {
  final year = (now ?? DateTime.now()).year;
  final tag = _tag(locale);
  return d.year == year
      ? DateFormat('EEE d MMM', tag).format(d)
      : DateFormat('d MMM y', tag).format(d);
}

/// "13 – 26 ago", "28 ago – 3 set", "28 dic 2026 – 3 gen 2027" (the year
/// only when it is not the current one). [fullMonth] writes the month in
/// full ("4 – 7 gennaio 2027", the public /vedi/ page, giro 14).
String amaterasuFormatPeriodo(
  DateTime start,
  DateTime end,
  String locale, {
  DateTime? now,
  bool fullMonth = false,
}) {
  final tag = _tag(locale);
  final m = fullMonth ? 'MMMM' : 'MMM';
  final current = (now ?? DateTime.now()).year;
  final year = end.year != current || start.year != end.year;
  String dm(DateTime d) => DateFormat('d $m', tag).format(d);
  String dmy(DateTime d) => DateFormat('d $m y', tag).format(d);
  if (start.year != end.year) return '${dmy(start)} – ${dmy(end)}';
  if (start.month == end.month) {
    final tail = year ? dmy(end) : dm(end);
    return '${start.day} – $tail';
  }
  return '${dm(start)} – ${year ? dmy(end) : dm(end)}';
}

/// "1.639.922 ¥", "6.120 €", "12,50 €": integers only, no rounding; the
/// decimals only when the amount has them.
String amaterasuFormatSoldi(
  int minorUnits,
  String currency, {
  String decimalSeparator = ',',
}) {
  final digits = CurrencyMinorUnits.decimals(currency);
  final factor = CurrencyMinorUnits.factor(currency);
  final group = decimalSeparator == ',' ? '.' : ',';
  final sign = minorUnits < 0 ? '-' : '';
  final absolute = minorUnits.abs();
  final whole = (absolute ~/ factor).toString();
  final fraction = absolute % factor;
  final grouped = whole.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => group,
  );
  final decimals = digits == 0 || fraction == 0
      ? ''
      : '$decimalSeparator${fraction.toString().padLeft(digits, '0')}';
  // Ottavo giro, blocco E: a space that never breaks before the symbol.
  final gap = amaterasuCardStretteEnabled ? '\u00A0' : ' ';
  return '$sign$grouped$decimals$gap${_symbols[currency] ?? currency}';
}

/// The travellers always in the same order (alphabetical, ignoring case).
List<String> amaterasuNomiViaggiatori(Iterable<String> names) =>
    [...names]..sort((a, b) {
      final c = a.toLowerCase().compareTo(b.toLowerCase());
      return c != 0 ? c : a.compareTo(b);
    });
