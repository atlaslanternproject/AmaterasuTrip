// Card di un soggiorno, nello stile della card della bucket list: foto
// Google in testa, nome e città, stato, tipo e cancellazione gratuita,
// riquadro con check-in, check-out e notti, prenotazione, costo previsto,
// servizi, come arrivare e ospiti, link con Mappa e
// Contatta, spesa collegata (se data), pulsante Modifica e menu Elimina.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_carousel.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_display.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stay_cancellation_chip.dart';
import 'trip_stay_card_dates.dart';
import 'trip_stay_card_details.dart';
import 'trip_stay_info.dart';
import 'trip_stay_card_links.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_menu.dart';
import 'trip_stay_labels.dart';
import 'trip_stay_status_chip.dart';
import 'trip_stay_type_chip.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

class TripStayCard extends StatelessWidget {
  const TripStayCard({
    super.key,
    required this.stay,
    required this.guestNames,
    required this.canDelete,
    this.onEdit,
    this.onDelete,
    this.footer,
    this.launch,
    this.today,
  });

  final TripStay stay;
  final List<String> guestNames;
  final bool canDelete;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  /// Extra content at the bottom (linked expense).
  final Widget? footer;
  final AmaterasuLaunch? launch;
  final DateTime? today;

  @override
  Widget build(BuildContext context) {
    final cancelled = !stay.isActive;
    final place = [
      stay.city,
      stay.country,
    ].whereType<String>().where((part) => part.trim().isNotEmpty).join(', ');

    return AmaterasuCardSurface(
      key: Key('stay-card-${stay.id}'),
      padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
      photo: true,
      today: const AmaterasuCardLook(
        color: AmaterasuColors.surfaceSheet,
        radius: AmaterasuRadius.lg2,
        border: AmaterasuColors.borderAccent,
        borderWidth: 1.6,
        shadows: [
          BoxShadow(
            color: AmaterasuLegacyVeils.c26000000,
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide =
              constraints.maxWidth >= AmaterasuLayout.cardSideBySideFrom;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
                child: Opacity(
                  opacity: cancelled ? 0.5 : 1,
                  child: AmaterasuPlacePhotoCarousel(
                    placeId: stay.googlePlaceId,
                    placeholderIcon: TripStayLabels.typeIcon(stay.type),
                    keyPrefix: 'stay',
                    height: wide ? 220 : 160,
                  ),
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.legacy14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stay.shownName,
                          style: TextStyle(
                            color: cancelled
                                ? AmaterasuColors.textMuted
                                : AmaterasuColors.textCream,
                            fontSize: wide ? 21 : 19,
                            fontWeight: FontWeight.w700,
                            height: 1.15,
                            decoration: cancelled
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        if (place.isNotEmpty) ...[
                          const SizedBox(height: AmaterasuSpacing.legacy5),
                          _Place(place),
                        ],
                      ],
                    ),
                  ),
                  IconButton(
                    key: Key('stay-info-button-${stay.id}'),
                    tooltip: AppLocalizations.of(context)!.sectionsInfo,
                    onPressed: () => showTripStayInfo(context, stay),
                    icon: Icon(
                      tripSectionDetailIcon,
                      color: AmaterasuColors.textSecondary,
                    ),
                  ),
                  if (onEdit != null)
                    IconButton(
                      key: Key('stay-edit-${stay.id}'),
                      tooltip: AppLocalizations.of(context)!.staysEdit,
                      onPressed: onEdit,
                      icon: const Icon(
                        (amaterasuRoundedIconsEnabled
                            ? Icons.edit_rounded
                            : Icons.edit_outlined),
                        color: AmaterasuColors.accentGold,
                      ),
                    ),
                  TripSectionMenu(
                    keyPrefix: 'stay',
                    id: stay.id,
                    onDelete: canDelete ? onDelete : null,
                  ),
                ],
              ),
              const SizedBox(height: AmaterasuSpacing.legacy10),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  TripStayStatusChip(status: stay.status),
                  if (stay.type case final type?) TripStayTypeChip(type: type),
                  if (stay.isActive && stay.freeCancellationUntil != null)
                    TripStayCancellationChip(stay: stay, today: today),
                ],
              ),
              const SizedBox(height: AmaterasuSpacing.sm2),
              TripStayCardDates(stay: stay),
              TripStayCardDetails(stay: stay, guestNames: guestNames),
              TripStayCardLinks(stay: stay, launch: launch),
              ?footer,
            ],
          );
        },
      ),
    );
  }
}

class _Place extends StatelessWidget {
  const _Place(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(
        (amaterasuRoundedIconsEnabled
            ? Icons.location_on_rounded
            : Icons.location_on_outlined),
        size: 16,
        color: AmaterasuColors.textSecondary,
      ),
      const SizedBox(width: AmaterasuSpacing.xs),
      Expanded(
        child: Text(
          text,
          style: const TextStyle(
            color: AmaterasuColors.textSecondary,
            fontSize: AmaterasuTextSize.bodySmall,
          ),
        ),
      ),
    ],
  );
}
