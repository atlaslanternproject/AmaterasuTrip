// Impostazioni del viaggio: elenco delle sezioni.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';

class TripSettingsPage extends ConsumerWidget {
  const TripSettingsPage({super.key, required this.tripId});

  final String tripId;

  static const Color _backgroundColor = AmaterasuColors.page;
  static const Color _surfaceColor = AmaterasuColors.surfaceWarm;
  static const Color _borderColor = AmaterasuColors.borderAccent;
  static const Color _accentColor = AmaterasuColors.accentBudget;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final access = ref.watch(tripAccessProvider(tripId));

    final items = [
      _TripSettingsItem(
        title: l10n.tripSettingsInformation,
        subtitle: amaterasuModuliApprovati2Enabled
            ? l10n.tripSettingsInformationShort
            : l10n.tripSettingsInformationSubtitle,
        icon: Icons.info_outline_rounded,
        route: '/trips/$tripId/settings/information',
        // Giro 11 (G, 2.1.0): editing the trip is for the organiser only
        // (as the server); the others see it in the trip Home.
        permission: amaterasuRuoliEnabled
            ? TripPermission.editInformation
            : TripPermission.viewInformation,
      ),
      // Giro 11 (K, 2.1.0): the Drive folder of the trip has its own entry;
      // it opens Gestione viaggio, where the folder is linked or changed.
      if (amaterasuCoseSaltateEnabled)
        _TripSettingsItem(
          title: l10n.tripSettingsDrive,
          subtitle: l10n.tripSettingsDriveShort,
          icon: Icons.folder_rounded,
          route: '/trips/$tripId/settings/management',
          permission: TripPermission.viewManagement,
        ),
      // Giro 11 (E3): Viaggiatori has one road only, Altro > Viaggiatori.
      if (!amaterasuImpostazioniUnicheEnabled)
        _TripSettingsItem(
          title: l10n.tripSettingsTravellers,
          subtitle: amaterasuModuliApprovati2Enabled
              ? l10n.tripSettingsTravellersShort
              : l10n.tripSettingsTravellersSubtitle,
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.group_rounded
              : Icons.group_outlined),
          route: '/trips/$tripId/settings/travellers',
          permission: TripPermission.viewTravellers,
        ),
      _TripSettingsItem(
        title: l10n.tripSettingsPrivacy,
        subtitle: amaterasuModuliApprovati2Enabled
            ? l10n.tripSettingsPrivacyShort
            : l10n.tripSettingsPrivacySubtitle,
        icon: Icons.lock_outline_rounded,
        route: '/trips/$tripId/settings/privacy',
        permission: TripPermission.viewPrivacy,
      ),
      _TripSettingsItem(
        title: l10n.tripSettingsManagement,
        subtitle: amaterasuModuliApprovati2Enabled
            ? l10n.tripSettingsManagementShort
            : l10n.tripSettingsManagementSubtitle,
        icon: Icons.tune_rounded,
        route: '/trips/$tripId/settings/management',
        permission: TripPermission.viewManagement,
      ),
    ];

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.sm2,
                AmaterasuSpacing.sm2,
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.sm2,
              ),
              child: Row(
                children: [
                  IconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    onPressed: () => context.go('/trips/$tripId'),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: _titleColor,
                    ),
                  ),
                  const SizedBox(width: AmaterasuSpacing.xs),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.tripSettingsTitle,
                          style: const TextStyle(
                            color: _titleColor,
                            fontSize: AmaterasuTextSize.display,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.legacy2),
                        Text(
                          l10n.tripSettingsSubtitle,
                          style: const TextStyle(
                            color: _secondaryTextColor,
                            fontSize: AmaterasuTextSize.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  AmaterasuSpacing.legacy20,
                  AmaterasuSpacing.sm2,
                  AmaterasuSpacing.legacy20,
                  AmaterasuSpacing.lg,
                ),
                itemCount: items.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: AmaterasuSpacing.legacy10),
                itemBuilder: (context, index) {
                  final item = items[index];
                  final enabled = access?.can(item.permission) ?? false;

                  return _SettingsCard(
                    item: item,
                    enabled: enabled,
                    onTap: () => context.go(item.route),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.item,
    required this.enabled,
    required this.onTap,
  });

  final _TripSettingsItem item;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // Giro 11 (E1): the one settings card.
    if (amaterasuImpostazioniUnicheEnabled) {
      return AmaterasuSettingsTile(
        icon: item.icon,
        title: item.title,
        subtitle: item.subtitle,
        onTap: onTap,
        enabled: enabled,
      );
    }
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Material(
        color: TripSettingsPage._surfaceColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
          child: Container(
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
              border: Border.all(
                color: TripSettingsPage._borderColor.withValues(alpha: 0.6),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: TripSettingsPage._accentColor.withValues(
                      alpha: 0.12,
                    ),
                    borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                  ),
                  child: Icon(
                    item.icon,
                    color: TripSettingsPage._accentColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: AmaterasuSpacing.legacy14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          color: TripSettingsPage._titleColor,
                          fontSize: AmaterasuTextSize.legacy16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.legacy3),
                      Text(
                        item.subtitle,
                        style: const TextStyle(
                          color: TripSettingsPage._secondaryTextColor,
                          fontSize: AmaterasuTextSize.bodySmall,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AmaterasuSpacing.legacy10),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: TripSettingsPage._secondaryTextColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TripSettingsItem {
  const _TripSettingsItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    required this.permission,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final TripPermission permission;
}
