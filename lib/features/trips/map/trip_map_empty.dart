// Nono giro, blocco C (G16): la mappa senza luoghi. Hikari grande al centro
// con il messaggio e "Aggiungi un posto"; sotto, la mappa centrata sulla
// destinazione del viaggio. Niente riquadro vuoto enorme.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_map_canvas.dart';
import 'trip_map_fallback_center.dart';

class TripMapEmpty extends ConsumerWidget {
  const TripMapEmpty({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final place = ref
        .watch(tripProvider(tripId))
        .asData
        ?.value
        ?.destinationData;
    final hasCenter =
        place != null && (place.latitude != 0 || place.longitude != 0);
    final hello = Padding(
      padding: const EdgeInsets.all(AmaterasuSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (amaterasuMascotEnabled)
            const AmaterasuMascot(
              key: Key('map-empty-hikari'),
              mood: HikariMoods.emptySection,
              size: 112,
            ),
          const SizedBox(height: AmaterasuSpacing.sm),
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AmaterasuLayout.messageMaxWidth,
            ),
            child: Text(
              l10n.mapEmptyHikariJ,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuButton.primary(
            key: const Key('map-empty-add'),
            icon: Icons.add_location_alt_rounded,
            label: l10n.mapEmptyAddC,
            onPressed: () => context.go('/trips/$tripId/more/saved-places'),
          ),
        ],
      ),
    );
    if (!hasCenter) {
      return Center(
        key: const Key('map-empty'),
        child: SingleChildScrollView(child: hello),
      );
    }
    return Column(
      key: const Key('map-empty'),
      children: [
        hello,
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
