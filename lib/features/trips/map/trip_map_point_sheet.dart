// Scheda di un luogo per il pannello info (giro 2 del 16/12): la stessa
// scheda delle sezioni (TripSectionDetail) costruita dal punto della Mappa
// o dalla voce dell'Itinerario: foto (al tocco, regole di costo), nome,
// sezione, giorno e ora, luogo e zona, stato, nota; azioni comuni ("Vai
// alla sezione", Indicazioni su Google Maps, Modifica, Elimina).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_map_info.dart';
import 'trip_map_point.dart';

class TripMapPointSheet extends StatelessWidget {
  const TripMapPointSheet({
    super.key,
    required this.tripId,
    required this.point,
    this.note,
    this.lines = const [],
    this.onEdit,
    this.onDelete,
    this.launch,
  });

  final String tripId;
  final TripMapPoint point;

  /// Note of the itinerary item, shown whole.
  final String? note;

  /// More rows (e.g. the time to get there).
  final List<TripSectionLine> lines;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final AmaterasuLaunch? launch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = point;
    final section = p.section;
    final place = p.place;
    final when = [
      if (p.day != null) AmaterasuDates.day(context, p.day!),
      if (p.time != null) AmaterasuDates.time(context, p.time!),
    ].join(' · ');
    final entry = TripSectionEntry(
      id: p.id,
      icon: p.icon,
      title: p.title,
      subtitle: [
        if (place.name != p.title) place.name,
        ?place.zone,
      ].join(' · ').ifEmpty,
      highlight: when.ifEmpty,
      chips: [
        TripSectionChip(
          label: section?.label(l10n) ?? l10n.itineraryFreeItem,
          color: AmaterasuColors.accentGold,
        ),
        if (p.status != null)
          TripSectionChip(
            label: TripSectionLabels.status(p.status!, l10n),
            color: TripSectionLabels.statusColor(p.status!),
          ),
      ],
      lines: [
        ...lines,
        if (note case final n? when n.trim().isNotEmpty)
          TripSectionLine(Icons.notes_rounded, n, formatted: true),
      ],
      photoPlaceId: p.placeId,
    );
    final located = place.latitude != null && place.longitude != null;
    return TripSectionDetail(
      key: Key('map-sheet-${p.id}'),
      keyPrefix: 'map',
      entry: entry,
      actions: [
        AmaterasuInfoActions(
          key: Key('map-sheet-actions-${p.id}'),
          primary: section == null
              ? null
              : AmaterasuButton.primary(
                  key: const Key('map-sheet-go-to'),
                  icon: section.icon,
                  label: l10n.mapGoTo,
                  onPressed: () => tripMapGoTo(context, tripId, p),
                ),
          secondary: [
            if (onEdit case final edit?)
              AmaterasuButton.secondary(
                key: const Key('map-sheet-edit'),
                icon: Icons.edit_rounded,
                label: l10n.sectionsDetailEdit,
                onPressed: edit,
              ),
            AmaterasuButton.secondary(
              key: const Key('map-sheet-directions'),
              icon: Icons.directions_rounded,
              label: l10n.mapDirections,
              onPressed: () => AmaterasuLinkOpener.openMaps(
                context,
                located
                    ? AmaterasuWebLink.directionsToPosition(
                        place.latitude!,
                        place.longitude!,
                      )
                    : AmaterasuWebLink.directionsTo(place.name),
                failedMessage: l10n.commonLinkOpenFailed,
                launch: launch ?? AmaterasuLinkOpener.defaultLaunch,
              ),
            ),
          ],
          delete: onDelete == null
              ? null
              : AmaterasuButton.destructive(
                  key: const Key('map-sheet-delete'),
                  icon: Icons.delete_outline_rounded,
                  label: l10n.sectionsDelete,
                  onPressed: onDelete,
                ),
        ),
      ],
    );
  }
}

extension on String {
  String? get ifEmpty => isEmpty ? null : this;
}
