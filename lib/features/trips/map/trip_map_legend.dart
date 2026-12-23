// Legenda dei pin (1.82.0) di Mappa e vista Mappa dell'Itinerario: i tipi
// di luogo presenti sulla mappa con la loro icona, nell'ordine dei tipi; con
// le linee tra le tappe (1.112.0) dice che sono l'ordine del giorno, numerato,
// e non un percorso (i percorsi si aprono su Google Maps).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_thumb.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_map_point.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

Future<void> showTripMapLegend(
  BuildContext context,
  List<TripMapPoint> points, {
  bool withRoutes = false,
}) {
  final l10n = AppLocalizations.of(context)!;
  final kinds = {for (final p in points) p.kind}.toList()
    ..sort((a, b) => a.index.compareTo(b.index));
  return showAmaterasuSheet<void>(
    context,
    builder: (_) => Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.md,
        AmaterasuSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          key: const Key('map-legend-sheet'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.mapLegend,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: AmaterasuTextSize.legacy18,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              l10n.mapLegendHint,
              style: const TextStyle(
                color: AmaterasuColors.textSecondary,
                fontSize: AmaterasuTextSize.bodySmall,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            if (withRoutes)
              ListTile(
                key: const Key('map-legend-routes'),
                contentPadding: EdgeInsets.zero,
                leading: const SizedBox(
                  width: 36,
                  child: Icon(
                    Icons.more_horiz_rounded,
                    color: AmaterasuColors.accentGold,
                  ),
                ),
                title: Text(
                  l10n.mapLegendRoutes,
                  style: const TextStyle(color: AmaterasuColors.textPrimary),
                ),
                subtitle: Text(
                  l10n.mapLegendRoutesHint,
                  style: const TextStyle(color: AmaterasuColors.textSecondary),
                ),
              ),
            for (final k in kinds)
              ListTile(
                key: Key('map-legend-${k.name}'),
                contentPadding: EdgeInsets.zero,
                leading: TripItineraryThumb(icon: k.icon, size: 36),
                title: Text(
                  k.label(l10n),
                  style: const TextStyle(color: AmaterasuColors.textPrimary),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
