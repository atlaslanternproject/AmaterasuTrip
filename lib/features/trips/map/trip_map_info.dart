// Finestra Info di un luogo della Mappa (1.81.0): "Apri la sezione" mostra
// prima le informazioni importanti (foto al tocco con le regole di costo,
// nome, sezione, giorno e ora, luogo e zona, stato), poi "Portami alla
// selezione" apre la sezione e porta all'elemento vero: le sezioni nuove
// lo raggiungono ed evidenziano (come Cerca), la bucket list con il suo
// piccolo aggancio (?focus=), gli alloggi aprono la loro pagina.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_carousel.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_map_point.dart';

/// Opens the section of [p] and brings the user to the element.
void tripMapGoTo(BuildContext context, String tripId, TripMapPoint p) {
  final section = p.section;
  final id = p.refId ?? '';
  if (section == null) return;
  if (section == TripSearchSection.bucketList) {
    context.go('/trips/$tripId/bucket-list?focus=${Uri.encodeComponent(id)}');
    return;
  }
  // The section lists reach and highlight the element marked here.
  ProviderScope.containerOf(
    context,
    listen: false,
  ).read(tripSectionFocusProvider.notifier).set(id);
  context.go(section.route(tripId, id));
}

Future<void> showTripMapInfo(
  BuildContext context, {
  required String tripId,
  required TripMapPoint point,
}) {
  final l10n = AppLocalizations.of(context)!;
  final p = point;
  final details = [
    p.section?.label(l10n) ?? l10n.itineraryFreeItem,
    if (p.day != null) AmaterasuDates.day(context, p.day!),
    if (p.time != null) AmaterasuDates.time(context, p.time!),
  ].join(' · ');
  const muted = TextStyle(color: AmaterasuColors.textMuted, fontSize: 13);
  return showAmaterasuSheet<void>(
    context,
    builder: (sheet) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: SingleChildScrollView(
        child: Column(
          key: const Key('map-info'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (p.placeId != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: AmaterasuPlacePhotoCarousel(
                  placeId: p.placeId,
                  placeholderIcon: p.icon,
                  keyPrefix: 'map-info',
                  height: 140,
                ),
              ),
            const SizedBox(height: 10),
            Text(
              p.title,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: 18,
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
                padding: const EdgeInsets.only(top: 6),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TripSectionChip(
                    label: TripSectionLabels.status(p.status!, l10n),
                    color: TripSectionLabels.statusColor(p.status!),
                  ),
                ),
              ),
            const SizedBox(height: 14),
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
          ],
        ),
      ),
    ),
  );
}
