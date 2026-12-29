// Testi e colori comuni delle sezioni: stato di prenotazione (nome, colore
// ed etichetta), costo previsto formattato e messaggi dei problemi trovati
// dai controlli.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_booking_status.dart';
import '../models/trip_section_problem.dart';
import 'trip_section_chip.dart';
import 'trip_section_entry.dart' show tripSectionLinkPage;
import 'trip_section_link_names.dart';

abstract final class TripSectionLabels {
  static String status(TripBookingStatus status, AppLocalizations l10n) =>
      switch (status) {
        TripBookingStatus.toBook => l10n.sectionsStatusToBook,
        TripBookingStatus.booked => l10n.sectionsStatusBooked,
        TripBookingStatus.cancelled => l10n.sectionsStatusCancelled,
      };

  /// Booked = green, to book = gold, cancelled = muted.
  static Color statusColor(TripBookingStatus status) => switch (status) {
    TripBookingStatus.booked => AmaterasuColors.success,
    TripBookingStatus.toBook => AmaterasuColors.accentGold,
    TripBookingStatus.cancelled => AmaterasuColors.textMuted,
  };

  static Widget statusChip(TripBookingStatus status, AppLocalizations l10n) =>
      TripSectionChip(
        label: TripSectionLabels.status(status, l10n),
        color: statusColor(status),
      );

  /// "Costo previsto: € 45,00", or null without a cost.
  /// Amount in its currency, e.g. "€ 12,50"; null without an amount.
  static String? money(int? minor, String? currency) =>
      minor == null || currency == null
      ? null
      : BudgetMoneyFormatter.format(minor, currency);

  static String? cost(int? minor, String? currency, AppLocalizations l10n) =>
      minor == null || currency == null
      ? null
      : l10n.sectionsCostEstimated(
          BudgetMoneyFormatter.format(minor, currency),
        );

  /// "Useful links" as (site name, link) for the card chips.
  static List<(String, String)> usefulLinks(
    List<String> links,
    AppLocalizations l10n,
  ) {
    if (!amaterasuShoppingV2Enabled) {
      return [
        for (final link in links)
          (
            !amaterasuUsaCartellaEnabled ||
                    AmaterasuWebLink.driveFolderName(link) == null
                ? AmaterasuWebLink.label(link, l10n.commonLinkOpen)
                : tripSectionFolderName(
                    AmaterasuWebLink.driveFolderName(link)!,
                    l10n,
                  ),
            link,
          ),
      ];
    }
    return uniqueLinks(
      links,
      l10n.commonLinkOpen,
      nth: (n) => l10n.sectionsLinkNthL('$n'),
      folder: (name) => tripSectionFolderName(name, l10n),
    );
  }

  /// Links without doubles (sesto giro, G13): the same address once; two
  /// different addresses of the same site are told apart with a number.
  static List<(String, String)> uniqueLinks(
    List<String> links,
    String fallback, {
    String Function(int n)? nth,
    String Function(String name)? folder,
  }) {
    // Giro 20 (punto 55): "Cartella Drive · Ricordi" instead of the site.
    String nameOf(String link) {
      final name = folder == null || !amaterasuUsaCartellaEnabled
          ? null
          : AmaterasuWebLink.driveFolderName(link);
      return name == null
          ? AmaterasuWebLink.label(link, fallback)
          : folder!(name);
    }

    String key(String raw) => raw
        .trim()
        .toLowerCase()
        .replaceFirst(RegExp(r'^https?://'), '')
        .replaceFirst(RegExp(r'^www\.'), '')
        .replaceFirst(RegExp(r'/+$'), '');
    final seen = <String>{};
    if (amaterasuLinkChiariEnabled && nth != null) {
      // Decimo giro, punto 3: only the site, clear words when repeated.
      return tripSectionClearLinks([
        for (final link in links)
          if (link.trim().isNotEmpty && seen.add(key(link)))
            (nameOf(link), link),
      ], nth);
    }
    if (amaterasuLinkPaginaEnabled) {
      // Nono giro, blocco G: "amazon.it · taccuino", like the entries.
      final unique = [
        for (final link in links)
          if (link.trim().isNotEmpty && seen.add(key(link)))
            (nameOf(link), link),
      ];
      final count = <String, int>{};
      for (final (label, _) in unique) {
        count[label] = (count[label] ?? 0) + 1;
      }
      return [
        for (final (label, url) in unique)
          (count[label]! > 1 ? tripSectionLinkPage(label, url) : label, url),
      ];
    }
    final labels = <String, int>{};
    final result = <(String, String)>[];
    for (final link in links) {
      if (link.trim().isEmpty || !seen.add(key(link))) continue;
      final label = nameOf(link);
      final n = labels[label] = (labels[label] ?? 0) + 1;
      result.add((n == 1 ? label : '$label ($n)', link));
    }
    return result;
  }

  /// Message for [problem]; [fieldLabel] names the field, [other] gives
  /// the text of section-specific problems.
  static String problem(
    TripSectionProblem problem,
    AppLocalizations l10n, {
    required String Function(String field) fieldLabel,
    String Function(TripSectionProblem problem)? other,
  }) => switch (problem.kind) {
    TripSectionProblemKind.required => l10n.sectionsErrRequired(
      fieldLabel(problem.field),
    ),
    TripSectionProblemKind.tooLong => l10n.sectionsErrTooLong(problem.max ?? 0),
    TripSectionProblemKind.link => l10n.sectionsErrLink,
    TripSectionProblemKind.cost => l10n.sectionsErrCost,
    TripSectionProblemKind.members => l10n.sectionsErrMembers,
    TripSectionProblemKind.expense => l10n.sectionsErrExpense,
    TripSectionProblemKind.place => l10n.sectionsErrPlace,
    TripSectionProblemKind.other =>
      other?.call(problem) ?? l10n.sectionsSaveError,
  };
}

/// "Cartella Drive · Ricordi" (or "Cartella Drive" without a name).
String tripSectionFolderName(String name, AppLocalizations l10n) =>
    name.isEmpty ? l10n.driveFolderLinkPlain : l10n.driveFolderLinkName(name);
