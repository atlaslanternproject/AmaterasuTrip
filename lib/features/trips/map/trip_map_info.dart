// Finestra Info di un luogo della Mappa (1.81.0): "Apri la sezione" mostra
// prima le informazioni importanti (foto al tocco con le regole di costo,
// nome, sezione, giorno e ora, luogo e zona, stato), poi "Portami alla
// selezione" apre la sezione e porta all'elemento vero: le sezioni nuove
// lo raggiungono ed evidenziano (come Cerca), la bucket list con il suo
// piccolo aggancio (?focus=), gli alloggi aprono la loro pagina.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_carousel.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_can_gate.dart';
import 'trip_map_point.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Opens the section of [p] and brings the user to the element.
void tripMapGoTo(BuildContext context, String tripId, TripMapPoint p) {
  final section = p.section;
  final id = p.refId ?? '';
  if (section == null) return;
  // The shared "Vai a": scroll and highlight in every section.
  tripSectionGoTo(context, route: section.route(tripId, id), id: id);
}

Future<void> showTripMapInfo(
  BuildContext context, {
  required String tripId,
  required TripMapPoint point,
  VoidCallback? onDelete,
}) {
  final l10n = AppLocalizations.of(context)!;
  final p = point;
  final details = [
    p.section?.label(l10n) ?? l10n.itineraryFreeItem,
    if (p.day != null) AmaterasuDates.day(context, p.day!),
    if (p.time != null) AmaterasuDates.time(context, p.time!),
  ].join(' · ');
  const muted = TextStyle(
    color: AmaterasuColors.textMuted,
    fontSize: AmaterasuTextSize.bodySmall,
  );
  return showAmaterasuSheet<void>(
    context,
    builder: (sheet) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.md,
        AmaterasuSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          key: const Key('map-info'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (p.placeId != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                child: AmaterasuPlacePhotoCarousel(
                  placeId: p.placeId,
                  placeholderIcon: p.icon,
                  keyPrefix: 'map-info',
                  height: 140,
                ),
              ),
            const SizedBox(height: AmaterasuSpacing.legacy10),
            Text(
              p.title,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: AmaterasuTextSize.legacy18,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(details, style: muted),
            if (p.place.name != p.title || p.place.zone != null)
              Text(
                [
                  if (p.place.name != p.title) p.place.name,
                  ?p.place.zone,
                ].join(' · '),
                style: muted,
              ),
            if (p.status != null)
              Padding(
                padding: const EdgeInsets.only(top: AmaterasuSpacing.legacy6),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TripSectionChip(
                    label: TripSectionLabels.status(p.status!, l10n),
                    color: TripSectionLabels.statusColor(p.status!),
                  ),
                ),
              ),
            const SizedBox(height: AmaterasuSpacing.legacy14),
            if (p.section != null)
              AmaterasuButton.primary(
                key: const Key('map-go-to'),
                icon: p.section!.icon,
                label: l10n.mapGoTo,
                onPressed: () {
                  Navigator.pop(sheet);
                  tripMapGoTo(context, tripId, p);
                },
              ),
            // Blocco E (MappaSezione): "Indicazioni" apre Google Maps.
            if (amaterasuItineraryV2Enabled) ...[
              const SizedBox(height: AmaterasuSpacing.sm),
              AmaterasuButton.secondary(
                key: const Key('map-directions'),
                icon: Icons.directions_rounded,
                label: l10n.mapDirections,
                onPressed: () => AmaterasuLinkOpener.openMaps(
                  sheet,
                  p.place.latitude != null && p.place.longitude != null
                      ? AmaterasuWebLink.directionsToPosition(
                          p.place.latitude!,
                          p.place.longitude!,
                        )
                      : AmaterasuWebLink.directionsTo(p.place.name),
                  failedMessage: l10n.commonLinkOpenFailed,
                ),
              ),
            ],
            // Giro 20 (S57): Elimina in the detail of an itinerary item.
            // Solo lettura never sees it (same gate as the rows).
            if (onDelete != null)
              TripCanBuilder(
                tripId: tripId,
                action: TripAction.addEdit,
                builder: (_, can) => !can
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(
                          top: AmaterasuSpacing.sm,
                        ),
                        child: AmaterasuButton.destructive(
                          key: const Key('map-info-delete'),
                          icon: Icons.delete_outline_rounded,
                          label: l10n.sectionsDelete,
                          onPressed: () {
                            Navigator.pop(sheet);
                            onDelete();
                          },
                        ),
                      ),
              ),
          ],
        ),
      ),
    ),
  );
}
