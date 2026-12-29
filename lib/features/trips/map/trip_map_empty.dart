// Nono giro, blocco C (G16): la mappa senza luoghi. Hikari grande al centro
// con il messaggio e "Aggiungi un posto"; sotto, la mappa centrata sulla
// destinazione del viaggio. Niente riquadro vuoto enorme. Giro 14: il
// messaggio è lo stato vuoto comune (TripSectionEmpty).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_auto_add.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_empty.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_map_canvas.dart';
import 'trip_map_fallback_center.dart';

/// Giro 16 (punto 1): the trip destination with real coordinates (never
/// 0,0), or null.
({double latitude, double longitude})? tripMapDestination(
  WidgetRef ref,
  String tripId,
) {
  final place = ref.watch(tripProvider(tripId)).asData?.value?.destinationData;
  if (place == null || (place.latitude == 0 && place.longitude == 0)) {
    return null;
  }
  return (latitude: place.latitude, longitude: place.longitude);
}

class TripMapEmpty extends ConsumerWidget {
  const TripMapEmpty({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final place = tripMapDestination(ref, tripId);
    // Giro 14 (punto 17): the common empty state, the same everywhere.
    Widget hello({bool inline = true}) => TripSectionEmpty(
      keyPrefix: 'map',
      boxKey: const Key('map-empty-hello'),
      icon: Icons.map_rounded,
      text: l10n.mapEmptyHikariJ,
      addLabel: l10n.mapEmptyAddC,
      actionKey: const Key('map-empty-add'),
      actionIcon: Icons.add_location_alt_rounded,
      keepButton: true,
      inline: inline,
      onAdd: () =>
          context.go(amaterasuAddRoute('/trips/$tripId/more/saved-places')),
    );
    if (place == null) {
      return Center(key: const Key('map-empty'), child: hello(inline: false));
    }
    return Column(
      key: const Key('map-empty'),
      children: [
        hello(),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AmaterasuSpacing.md,
              0,
              AmaterasuSpacing.md,
              AmaterasuSpacing.md,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
              child: TripMapFallbackCenter(
                latitude: place.latitude,
                longitude: place.longitude,
                child: ref.watch(tripMapCanvasProvider)(
                  const [],
                  const [],
                  (_) {},
                  const {},
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
