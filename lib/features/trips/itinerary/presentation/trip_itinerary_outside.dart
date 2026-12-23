// Gruppo "Fuori dalle date" dell'Itinerario (decisione 12): le voci con un
// giorno fuori dalle date del viaggio (le date sono cambiate), con la loro
// data e l'invito ad aprirle per scegliere un giorno. Usato da Linea del
// tempo, Giorno per giorno e (giro 11, F4) Linea, con il suo [title].

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_tile.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripItineraryOutside extends StatelessWidget {
  const TripItineraryOutside({
    super.key,
    required this.items,
    required this.actions,
    this.title,
  });

  final List<TripItineraryItem> items;
  final TripItineraryActions actions;

  /// The group title (default "Fuori dalle date").
  final String? title;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return Column(
      key: const Key('itinerary-outside'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: AmaterasuSpacing.sm,
            bottom: AmaterasuSpacing.xs,
          ),
          child: Text(
            title ?? l10n.itineraryOutsideDates,
            style: const TextStyle(
              color: AmaterasuColors.accentGold,
              fontSize: AmaterasuTextSize.section,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
          child: Text(
            l10n.itineraryOutsideDatesHint,
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.bodySmall,
            ),
          ),
        ),
        for (final i in items) ...[
          Text(
            AmaterasuDates.day(context, i.day),
            style: const TextStyle(
              color: AmaterasuColors.textMuted,
              fontSize: AmaterasuTextSize.label,
            ),
          ),
          TripItineraryTile(
            item: i,
            onEdit: () => actions.onEdit(i),
            onDelete: actions.canDelete(i) ? () => actions.onDelete(i) : null,
          ),
        ],
      ],
    );
  }
}
