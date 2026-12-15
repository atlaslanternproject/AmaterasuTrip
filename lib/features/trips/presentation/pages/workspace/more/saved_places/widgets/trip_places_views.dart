// Luoghi salvati, blocco D (tavola LuoghiSalvati): Elenco / Mappa al posto
// di Card / Elenco; Mappa apre la Mappa del viaggio.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_segments.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Elenco / Mappa della tavola: Mappa apre la Mappa del viaggio.
class TripPlacesViews extends StatelessWidget {
  const TripPlacesViews({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TripSectionSegments<bool>(
      keyPrefix: 'places-views',
      values: const [false, true],
      codeOf: (v) => v ? 'map' : 'list',
      labelOf: (v) => v ? l10n.placesViewMap : l10n.placesViewList,
      iconOf: (v) => v ? Icons.map_rounded : Icons.view_list_rounded,
      selected: false,
      onChanged: (map) {
        if (map) context.go('/trips/$tripId/more/map');
      },
    );
  }
}
