// Voci in fondo alla pagina Viaggiatori (giro 11, 2.1.0): "Ruoli e
// privilegi" (G, per tutti) e "Link leggibili" (J, solo l'Organizzatore).
// Ognuna dietro il suo interruttore; spente non mostrano nulla.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripTravellersExtraTiles extends StatelessWidget {
  const TripTravellersExtraTiles({
    super.key,
    required this.tripId,
    required this.access,
  });

  final String tripId;
  final TripAccess? access;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final links = amaterasuLinkLeggibiliEnabled && (access?.isOwner ?? false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (amaterasuRuoliEnabled) ...[
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuSettingsTile(
            key: const Key('travellers-roles'),
            icon: Icons.admin_panel_settings_rounded,
            title: l10n.tripRolesOpen,
            subtitle: l10n.tripRolesSubtitle,
            onTap: () => context.push('/trips/$tripId/more/travellers/roles'),
          ),
        ],
        if (links) ...[
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuSettingsTile(
            key: const Key('travellers-links'),
            icon: Icons.share_rounded,
            title: l10n.readableLinksOpen,
            subtitle: l10n.readableLinksSubtitle,
            onTap: () => context.push('/trips/$tripId/more/travellers/links'),
          ),
        ],
      ],
    );
  }
}
