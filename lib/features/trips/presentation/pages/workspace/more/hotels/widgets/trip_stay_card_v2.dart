// Card corta di un alloggio come la tavola Alloggi (settimo giro, blocco
// A): foto, nome in serif, "12 – 16 apr · 4 notti · Shinjuku", una riga
// di etichette (stato, check-in, cancellazione) e le azioni in fondo. Il
// resto sta nella scheda o nel pannello; niente cestino sulla card.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/format/amaterasu_format.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_carousel.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_display.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stay_cancellation_chip.dart';
import 'trip_stay_labels.dart';
import 'trip_stay_status_chip.dart';

/// "12 – 16 apr · 4 notti · Shinjuku".
String tripStayLineV2(BuildContext context, TripStay stay) {
  final l10n = AppLocalizations.of(context)!;
  final locale = Localizations.localeOf(context).toLanguageTag();
  return [
    amaterasuPuntiMinoriEnabled
        ? AmaterasuDates.period(context, stay.checkInDate, stay.checkOutDate)
        : amaterasuFormatPeriodo(stay.checkInDate, stay.checkOutDate, locale),
    l10n.staysNights(stay.nights),
    ?stay.city,
  ].where((v) => v.trim().isNotEmpty).join(' · ');
}

class TripStayCardV2 extends StatelessWidget {
  const TripStayCardV2({
    super.key,
    required this.stay,
    required this.actions,
    this.today,
    this.photo = true,
  });

  final TripStay stay;

  /// The common row of actions (map, expense, itinerary, edit, ›).
  final Widget actions;
  final DateTime? today;

  /// False in the Elenco view: the same card without the picture.
  final bool photo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cancelled = !stay.isActive;
    return AmaterasuCardSurface(
      key: Key('stay-card-v2-${stay.id}'),
      padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
      photo: photo,
      today: const AmaterasuCardLook(
        color: AmaterasuColors.surfaceSheet,
        radius: AmaterasuRadius.lg2,
        border: AmaterasuColors.borderAccent,
        borderWidth: 1.6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (photo) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
              child: Opacity(
                opacity: cancelled ? 0.5 : 1,
                child: AmaterasuPlacePhotoCarousel(
                  placeId: stay.googlePlaceId,
                  placeholderIcon: TripStayLabels.typeIcon(stay.type),
                  keyPrefix: 'stay',
                  height: 154,
                  controls: false,
                ),
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm2),
          ],
          Text(
            stay.shownName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: cancelled
                  ? AmaterasuColors.textMuted
                  : AmaterasuColors.textCream,
              fontSize: AmaterasuTextSize.title,
              fontFamily: AmaterasuFonts.title,
              fontWeight: FontWeight.w700,
              decoration: cancelled ? TextDecoration.lineThrough : null,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.xs),
          Text(
            tripStayLineV2(context, stay),
            key: Key('stay-line-${stay.id}'),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.label,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          Wrap(
            spacing: AmaterasuSpacing.sm,
            runSpacing: AmaterasuSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TripStayStatusChip(status: stay.status),
              if (stay.checkInTime case final time?)
                Text(
                  '${l10n.staysCheckIn} $time',
                  style: const TextStyle(
                    color: AmaterasuColors.textSecondary,
                    fontSize: AmaterasuTextSize.label,
                  ),
                ),
              if (stay.isActive && stay.freeCancellationUntil != null)
                TripStayCancellationChip(stay: stay, today: today),
            ],
          ),
          Align(alignment: Alignment.centerRight, child: actions),
        ],
      ),
    );
  }
}
