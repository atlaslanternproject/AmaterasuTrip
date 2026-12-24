// Scelta a spunte del PDF del viaggio (tavola Esporta, blocco F): parti del
// report, pacchetti pronti (Tutto il viaggio, Solo spese, Per la partenza)
// e codici di prenotazione spenti di serie. Non salva nulla.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

enum TripPdfPart {
  stays,
  transports,
  reservations,
  restaurants,
  memories,
  bucket,
  checklists,
  notes,
}

/// The parts offered: Bucket list, Checklist and Note only with the
/// 2.1.0 switch (giro 11, K).
List<TripPdfPart> get tripPdfVisibleParts => [
  for (final p in TripPdfPart.values)
    if (amaterasuCoseSaltateEnabled || p.index <= TripPdfPart.memories.index) p,
];

/// Title of a part in the choices and in "Contiene".
String tripPdfPartName(AppLocalizations l10n, TripPdfPart p) => switch (p) {
  TripPdfPart.stays =>
    amaterasuPiccoli210Enabled ? l10n.tripStaysShort : l10n.tripMoreHotels,
  TripPdfPart.transports => l10n.tripMoreTransport,
  TripPdfPart.reservations => l10n.tripMoreBookings,
  TripPdfPart.restaurants => l10n.tripMoreRestaurants,
  TripPdfPart.memories => l10n.tripMoreMemories,
  TripPdfPart.bucket => l10n.exportPdfBucketTitle,
  TripPdfPart.checklists => l10n.tripMoreChecklists,
  TripPdfPart.notes => l10n.tripMoreNotes,
};

enum TripPdfPack { all, expenses, departure }

/// What a pack ticks: parts and the expenses report.
(Set<TripPdfPart>, bool) tripPdfPackOf(TripPdfPack p) => switch (p) {
  TripPdfPack.all => ({...tripPdfVisibleParts}, true),
  TripPdfPack.expenses => (<TripPdfPart>{}, true),
  TripPdfPack.departure => (
    {
      TripPdfPart.stays,
      TripPdfPart.transports,
      TripPdfPart.reservations,
      TripPdfPart.restaurants,
    },
    false,
  ),
};

class TripPdfChoices extends StatelessWidget {
  const TripPdfChoices({
    super.key,
    required this.parts,
    required this.codes,
    required this.withExpenses,
    required this.onChanged,
  });

  final Set<TripPdfPart> parts;
  final bool codes;

  /// Null when the expenses report cannot be added.
  final bool? withExpenses;
  final void Function(Set<TripPdfPart> parts, bool codes, bool expenses)
  onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final expenses = withExpenses ?? false;
    TripPdfPack? pack;
    for (final p in TripPdfPack.values) {
      final (ps, e) = tripPdfPackOf(p);
      if (ps.length == parts.length && parts.containsAll(ps)) {
        if (withExpenses == null || e == expenses) pack = p;
      }
    }
    String label(TripPdfPart p) => tripPdfPartName(l10n, p);
    String detail(TripPdfPart p) => switch (p) {
      TripPdfPart.stays => l10n.exportPartStays,
      TripPdfPart.transports => l10n.exportPartTransports,
      TripPdfPart.reservations => l10n.exportPartReservations,
      TripPdfPart.restaurants => l10n.exportPartRestaurants,
      TripPdfPart.memories => l10n.exportPartMemories,
      TripPdfPart.bucket => l10n.exportPartBucket,
      TripPdfPart.checklists => l10n.exportPartChecklists,
      TripPdfPart.notes => l10n.exportPartNotes,
    };
    const text = TextStyle(color: AmaterasuColors.textPrimary);
    const muted = TextStyle(color: AmaterasuColors.textSecondary);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TripSectionChoices<TripPdfPack>(
          keyPrefix: 'export-pack',
          values: TripPdfPack.values,
          codeOf: (p) => p.name,
          labelOf: (p) => switch (p) {
            TripPdfPack.all => l10n.exportPackAll,
            TripPdfPack.expenses => l10n.exportPackExpenses,
            TripPdfPack.departure => l10n.exportPackDeparture,
          },
          iconOf: (p) => switch (p) {
            TripPdfPack.all => Icons.luggage_rounded,
            TripPdfPack.expenses => Icons.payments_rounded,
            TripPdfPack.departure => Icons.flight_takeoff_rounded,
          },
          selected: pack,
          onChanged: (p) {
            if (p == null) return;
            final (ps, e) = tripPdfPackOf(p);
            onChanged(ps, codes, e);
          },
        ),
        for (final p in tripPdfVisibleParts)
          CheckboxListTile(
            key: Key('export-part-${p.name}'),
            contentPadding: EdgeInsets.zero,
            value: parts.contains(p),
            title: Text(label(p), style: text),
            subtitle: Text(detail(p), style: muted),
            onChanged: (on) => onChanged(
              on == true ? {...parts, p} : ({...parts}..remove(p)),
              codes,
              expenses,
            ),
          ),
        if (withExpenses != null)
          CheckboxListTile(
            key: const Key('export-part-expenses'),
            contentPadding: EdgeInsets.zero,
            value: expenses,
            title: Text(l10n.exportPdfWithExpenses, style: text),
            subtitle: Text(l10n.exportPartExpenses, style: muted),
            onChanged: (on) => onChanged(parts, codes, on == true),
          ),
        SwitchListTile(
          key: const Key('export-codes'),
          contentPadding: EdgeInsets.zero,
          value: codes,
          title: Text(l10n.exportCodes, style: text),
          subtitle: Text(l10n.exportCodesNote, style: muted),
          onChanged: (v) => onChanged(parts, v, expenses),
        ),
      ],
    );
  }
}

/// Blocco F (tavola ReportPagina1): "15 giorni" e "Contiene: …" in testa al
/// PDF, già protetti per l'HTML.
String tripPdfIntro(
  AppLocalizations l10n, {
  required int days,
  required Set<TripPdfPart> parts,
  required bool expenses,
  required String Function(String) escape,
}) {
  final names = [
    for (final p in tripPdfVisibleParts)
      if (parts.contains(p)) tripPdfPartName(l10n, p),
    if (expenses) l10n.exportExpensesTitle,
  ];
  return '<p><strong>${escape(l10n.exportPdfDays(days))}</strong></p>'
      '<p>${escape(l10n.exportPdfContains(names.join(' · ')))}</p>';
}

/// Days of the trip, both ends included (calendar days, no clock hours).
int tripPdfDays(DateTime start, DateTime end) =>
    DateTime.utc(
      end.year,
      end.month,
      end.day,
    ).difference(DateTime.utc(start.year, start.month, start.day)).inDays +
    1;
