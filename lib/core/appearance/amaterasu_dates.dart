// Date e ore come le vuole l'utente (Impostazioni > Aspetto, Extra E4):
// "come la lingua" (formati di Material, come prima), 30/08/2027,
// 08/30/2027, 2027-08-30, 2027/08/30 o "30 agosto 2027"; ore a 24 o a 12
// ore. Le stesse funzioni scrivono l'esempio delle scelte in Aspetto. Usato dalle sezioni nuove; nei moduli
// approvati si applicherà dopo l'ok su COERENZA.md.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_format.dart';

import 'amaterasu_appearance.dart';
import 'amaterasu_appearance_provider.dart';

abstract final class AmaterasuDates {
  static AmaterasuAppearance _appearance(BuildContext context) {
    try {
      return ProviderScope.containerOf(
        context,
        listen: false,
      ).read(amaterasuAppearanceProvider);
    } catch (_) {
      // Outside the app (some tests): the language formats, as before.
      return const AmaterasuAppearance();
    }
  }

  static String _two(int v) => v.toString().padLeft(2, '0');

  /// The calendar day; [full] uses the long form when it follows the
  /// language (e.g. "lunedì 12 aprile 2027").
  static String day(BuildContext context, DateTime d, {bool full = false}) =>
      keepTogether(
        withFormat(context, _appearance(context).dateFormat, d, full: full),
      );

  /// Giro 20 (S6, S24): a period is always written the same way
  /// ("12 – 16 apr"), never in the middle of a line.
  static String period(BuildContext context, DateTime start, DateTime end) =>
      keepTogether(
        amaterasuFormatPeriodo(
          start,
          end,
          Localizations.localeOf(context).toLanguageTag(),
        ),
      );

  /// Giro 20 (S3, S109): a date never breaks in the middle ("4 /
  /// settembre 2027"): its spaces do not wrap.
  static String keepTogether(String text) =>
      amaterasuPuntiMinoriEnabled ? text.replaceAll(' ', ' ') : text;

  /// The day with its weekday ("ven 13 ago"), the weekday written once:
  /// the language format already has it (quinto giro, blocco B).
  static String dayWithWeekday(BuildContext context, DateTime d) {
    final text = day(context, d);
    final tag = Localizations.localeOf(context).toLanguageTag();
    final weekday = DateFormat.E(tag).format(d);
    return text.toLowerCase().contains(weekday.toLowerCase())
        ? text
        : '$weekday $text';
  }

  /// Ottavo giro, blocco K2: the day of a pill with its weekday and
  /// without the year ("mer 18 ago"), in the format chosen in Appearance
  /// ("mer 18/08", "mer 08/18", "mer 18 agosto").
  static String dayPill(BuildContext context, DateTime d) {
    final tag = Localizations.localeOf(context).toLanguageTag();
    final weekday = DateFormat.E(tag).format(d).replaceAll('.', '');
    final dd = _two(d.day), mm = _two(d.month);
    final rest = switch (_appearance(context).dateFormat) {
      'dmy' => '$dd/$mm',
      'mdy' || 'ymdSlash' => '$mm/$dd',
      'ymd' => '$mm-$dd',
      'long' => DateFormat.MMMMd(tag).format(d),
      _ => DateFormat.MMMd(tag).format(d).replaceAll('.', ''),
    };
    return '$weekday $rest';
  }

  /// [d] written with one of AmaterasuAppearance.dateFormats (also the
  /// example of each choice in Appearance).
  static String withFormat(
    BuildContext context,
    String format,
    DateTime d, {
    bool full = false,
  }) {
    final dd = _two(d.day), mm = _two(d.month);
    String long() {
      final tag = Localizations.localeOf(context).toLanguageTag();
      return (full ? DateFormat.yMMMMEEEEd(tag) : DateFormat.yMMMMd(tag))
          .format(d);
    }

    return switch (format) {
      'dmy' => '$dd/$mm/${d.year}',
      'mdy' => '$mm/$dd/${d.year}',
      'ymd' => '${d.year}-$mm-$dd',
      'ymdSlash' => '${d.year}/$mm/$dd',
      'long' => long(),
      _ when full => MaterialLocalizations.of(context).formatFullDate(d),
      // Quinto giro (blocco C): "ven 13 ago" / "13 ago 2027".
      _ when amaterasuFormattatoriEnabled => amaterasuFormatData(
        d,
        Localizations.localeOf(context).toLanguageTag(),
      ),
      _ => MaterialLocalizations.of(context).formatMediumDate(d),
    };
  }

  /// A saved "HH:mm" time; "2:05 PM" with the 12-hour format.
  static String time(BuildContext context, String hhmm) =>
      timeWith(_appearance(context).timeFormat, hhmm);

  /// [hhmm] written with a time format of Appearance (also its preview).
  static String timeWith(String format, String hhmm) {
    if (format != '12') return hhmm;
    final parts = hhmm.split(':');
    final h = parts.length == 2 ? int.tryParse(parts[0]) : null;
    if (h == null) return hhmm;
    final suffix = h < 12 ? 'AM' : 'PM';
    final h12 = h % 12 == 0 ? 12 : h % 12;
    return '$h12:${parts[1]} $suffix';
  }
}
