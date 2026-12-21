// Barra laterale del viaggio sul computer (passi 6r e 6z,
// amaterasuTripSideBarEnabled). Parte alta ferma: nome dell'app, viaggio
// aperto con le date (tocco = I miei viaggi), "Cerca nel viaggio" (Ctrl K),
// le voci
// principali e "Impostazioni viaggio"; sotto una linea con ombra leggera e
// i gruppi di "Altro" che scorrono; in fondo, fermo, lo username.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_logo.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_nav_destinations.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/trip_more_groups.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_side_bar_header.dart';
import 'package:amaterasutrip/core/widgets/navigation/amaterasu_side_bar_tile.dart';

class TripSideBar extends ConsumerWidget {
  const TripSideBar({
    super.key,
    required this.tripId,
    required this.location,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
  });

  final String tripId;
  final String location;
  final List<AmaterasuNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final trip = ref.watch(tripProvider(tripId)).asData?.value;
    final username = ref.watch(currentUserProfileProvider).value?.username;
    final settings = '/trips/$tripId/settings';
    final groups = tripMoreGroups(l10n, tripId);
    // Settimo giro (M46): a page of Altro or the settings lights only its
    // own voice, and the first voice is "Viaggio".
    final inMore =
        amaterasuPiccoliEnabled &&
        (location.startsWith(settings) ||
            groups.any((g) => g.$2.any((it) => location.startsWith(it.route))));
    return Container(
      key: const Key('trip-side-bar'),
      width: AmaterasuLayout.sideBarWidth,
      color: amaterasuSpacesV2Enabled
          ? AmaterasuColors.surfaceDeep
          : AmaterasuColors.surfaceBlack,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(AmaterasuSpacing.md),
              child: amaterasuTransparentLogoEnabled
                  ? const AmaterasuLogo.mark()
                  : Text(
                      l10n.appName,
                      style: const TextStyle(
                        color: AmaterasuColors.accentAmber,
                        fontSize: AmaterasuTextSize.section,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
            TripSideBarTripPicker(
              trip: trip,
              onTap: () => context.go('/trips'),
            ),
            TripSideBarSearch(
              onTap: () => context.go('/trips/$tripId/more/search'),
            ),
            for (final (i, d) in destinations.indexed)
              AmaterasuSideBarTile(
                icon: i == selectedIndex && !inMore ? d.selectedIcon : d.icon,
                label: amaterasuPiccoliEnabled && i == 0
                    ? l10n.tripSideBarTrip
                    : d.label,
                selected: i == selectedIndex && !inMore,
                onTap: () => onSelected(i),
              ),
            AmaterasuSideBarTile(
              icon: Icons.settings_rounded,
              label: l10n.tripMoreSettings,
              selected: location.startsWith(settings),
              onTap: () => context.go(settings),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AmaterasuLegacySurfaces.cFF3A211B),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AmaterasuLegacyVeils.c66000000,
                    blurRadius: 6,
                  ),
                ],
              ),
              child: SizedBox(height: AmaterasuSpacing.sm),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  vertical: AmaterasuSpacing.sm,
                ),
                children: [
                  for (final (title, items) in groups) ...[
                    AmaterasuSideBarGroupTitle(title),
                    for (final item in items)
                      AmaterasuSideBarTile(
                        icon: item.icon,
                        label: item.title,
                        selected: location.startsWith(item.route),
                        onTap: () => context.go(item.route),
                      ),
                  ],
                ],
              ),
            ),
            if (username != null)
              Container(
                key: const Key('trip-side-bar-user'),
                padding: const EdgeInsets.all(AmaterasuSpacing.md),
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(color: AmaterasuLegacySurfaces.cFF3A211B),
                  ),
                ),
                child: Text(
                  '@$username',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AmaterasuColors.textSecondary),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
