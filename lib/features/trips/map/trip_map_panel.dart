// Riquadro in basso della Mappa al tocco di un pin, come una card: una foto
// del luogo (solo al tocco, regole di costo), nome, sezione, giorno e ora;
// "Apri la sezione" porta alla voce nella sua sezione (giro 20; prima la
// finestra Info, trip_map_info.dart); "Apri su Maps". Chiudibile.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_thumb.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_carousel.dart';
import 'trip_map_info.dart';
import 'trip_map_point.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripMapPanel extends StatelessWidget {
  const TripMapPanel({
    super.key,
    required this.tripId,
    required this.point,
    required this.onClose,
    this.launch,
  });

  final String tripId;
  final TripMapPoint point;
  final VoidCallback onClose;
  final AmaterasuLaunch? launch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = point;
    final section = p.section;
    final details = [
      section?.label(l10n) ?? l10n.itineraryFreeItem,
      if (p.day != null) AmaterasuDates.day(context, p.day!),
      if (p.time != null) AmaterasuDates.time(context, p.time!),
    ];
    return Container(
      key: const Key('map-panel'),
      margin: const EdgeInsets.all(AmaterasuSpacing.sm2),
      padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceCard,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
        border: Border.all(color: AmaterasuColors.borderAccent),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (p.placeId != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy10),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
                child: AmaterasuPlacePhotoCarousel(
                  placeId: p.placeId,
                  placeholderIcon: p.icon,
                  keyPrefix: 'map',
                  height: 110,
                ),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TripItineraryThumb(icon: p.icon),
              const SizedBox(width: AmaterasuSpacing.sm2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.title,
                      style: const TextStyle(
                        color: AmaterasuColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      details.join(' · '),
                      style: const TextStyle(
                        color: AmaterasuColors.textMuted,
                        fontSize: AmaterasuTextSize.label,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                key: const Key('map-panel-close'),
                onPressed: onClose,
                icon: const Icon(
                  Icons.close_rounded,
                  color: AmaterasuColors.textSecondary,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              if (section != null)
                AmaterasuButton.secondary(
                  key: const Key('map-open-section'),
                  icon: section.icon,
                  label: l10n.mapOpenSection,
                  // Giro 20 (punto 19): straight to the element.
                  onPressed: () => amaterasuPulsantiVeriEnabled
                      ? tripMapGoTo(context, tripId, p)
                      : showTripMapInfo(context, tripId: tripId, point: p),
                ),
              AmaterasuButton.tertiary(
                key: const Key('map-open-maps'),
                icon: (amaterasuRoundedIconsEnabled
                    ? Icons.open_in_new_rounded
                    : Icons.open_in_new),
                label: l10n.mapOpenMaps,
                onPressed: () => AmaterasuLinkOpener.openMaps(
                  context,
                  AmaterasuWebLink.googleMaps(
                    name: p.place.name,
                    latitude: p.latitude,
                    longitude: p.longitude,
                  )!,
                  failedMessage: l10n.itineraryMapsFailed,
                  launch: launch ?? AmaterasuLinkOpener.defaultLaunch,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
