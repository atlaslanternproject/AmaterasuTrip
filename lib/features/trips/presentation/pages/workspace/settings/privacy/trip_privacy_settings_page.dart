// Impostazioni del viaggio - Privacy: link di invito, ruoli e permessi.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';
import 'trip_invite_link_popup.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

final _tripInviteStatusProvider = FutureProvider.autoDispose
    .family<TripInviteStatus, String>((ref, tripId) {
      return ref
          .watch(tripInviteRepositoryProvider)
          .getTripInviteStatus(tripId: tripId);
    });

class TripPrivacySettingsPage extends ConsumerWidget {
  const TripPrivacySettingsPage({super.key, required this.tripId});

  final String tripId;

  static const Color _backgroundColor = AmaterasuColors.page;

  static const Color _accentColor = AmaterasuColors.accentSettings;

  static const Color _titleColor = AmaterasuColors.textPrimary;

  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;

  static const Color _surfaceColor = AmaterasuColors.surface;

  static const Color _borderColor = AmaterasuColors.borderWarm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    final tripAsync = ref.watch(tripProvider(tripId));

    final access = ref.watch(tripAccessProvider(tripId));

    final inviteStatusAsync = ref.watch(_tripInviteStatusProvider(tripId));

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _Header(
              title: l10n.tripSettingsPrivacy,
              subtitle: l10n.tripPrivacyIntro,
              onBack: () => context.go('/trips/$tripId/settings'),
            ),
            Expanded(
              child: tripAsync.when(
                loading: () => const Center(child: AmaterasuLoader()),
                error: (error, stackTrace) =>
                    _CenteredMessage(text: l10n.tripPrivacyLoadError),
                data: (trip) {
                  if (trip == null) {
                    return _CenteredMessage(text: l10n.tripOverviewNotFound);
                  }

                  final canView =
                      access?.can(TripPermission.viewPrivacy) ?? false;

                  if (!canView) {
                    return _CenteredMessage(text: l10n.tripPrivacyAccessDenied);
                  }

                  final canManageInvitations =
                      access?.can(TripPermission.manageInvitations) ?? false;

                  final canViewTravellers =
                      access?.can(TripPermission.viewTravellers) ?? false;

                  final canManageRoles =
                      access?.can(TripPermission.manageRoles) ?? false;

                  final roleLabel = _roleLabel(l10n, access!.role);

                  final inviteStatus = _inviteStatusLabel(
                    l10n,
                    inviteStatusAsync,
                  );

                  final archive = trip.cloudArchive;

                  final archiveText = archive == null
                      ? l10n.tripPrivacyExternalArchiveNone
                      : l10n.tripPrivacyExternalArchiveConnected(
                          _providerLabel(l10n, archive.provider),
                        );

                  final rolesText = canManageRoles
                      ? l10n.tripPrivacyRolesCurrentAllowed(roleLabel)
                      : l10n.tripPrivacyRolesCurrentReadOnly(roleLabel);

                  return ListView(
                    physics: const ClampingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      AmaterasuSpacing.legacy20,
                      AmaterasuSpacing.sm2,
                      AmaterasuSpacing.legacy20,
                      AmaterasuSpacing.xl,
                    ),
                    children: [
                      _SectionTitle(l10n.tripPrivacyAccessSection),

                      const SizedBox(height: AmaterasuSpacing.sm),

                      _PrivacyNoticeCard(
                        icon: Icons.lock_outline_rounded,
                        title: l10n.tripPrivacyAccess,
                        body: l10n.tripPrivacyAccessPrivateDetail,
                      ),

                      const SizedBox(height: AmaterasuSpacing.legacy10),

                      AmaterasuSettingsCard(
                        icon: Icons.link_rounded,
                        title: l10n.tripPrivacyInviteLink,
                        subtitle: l10n.tripPrivacyInviteLinkWithStatus(
                          inviteStatus,
                        ),
                        // Giro 11 (E3): a popup in the middle, not Viaggiatori.
                        onTap: () => amaterasuImpostazioniUnicheEnabled
                            ? showTripInviteLinkPopup(
                                context,
                                tripId: tripId,
                                tripName: trip.name,
                                status: inviteStatus,
                              )
                            : context.go('/trips/$tripId/settings/travellers'),
                        enabled: canManageInvitations,
                      ),

                      // Giro 11 (E3): Viaggiatori and Dati profilo led to the
                      // same page: one road only, Altro > Viaggiatori.
                      if (!amaterasuImpostazioniUnicheEnabled) ...[
                        const SizedBox(height: AmaterasuSpacing.legacy10),

                        AmaterasuSettingsCard(
                          icon: (amaterasuRoundedIconsEnabled
                              ? Icons.group_rounded
                              : Icons.group_outlined),
                          title: l10n.tripPrivacyTravellers,
                          subtitle: l10n.tripPrivacyTravellersSubtitle,
                          onTap: () {
                            context.go('/trips/$tripId/settings/travellers');
                          },
                          enabled: canViewTravellers,
                        ),
                      ],

                      const SizedBox(height: AmaterasuSpacing.lg),

                      _SectionTitle(l10n.tripPrivacyProfileSection),

                      const SizedBox(height: AmaterasuSpacing.sm),

                      if (!amaterasuImpostazioniUnicheEnabled) ...[
                        AmaterasuSettingsCard(
                          icon: (amaterasuRoundedIconsEnabled
                              ? Icons.badge_rounded
                              : Icons.badge_outlined),
                          title: l10n.tripPrivacyProfileData,
                          subtitle: l10n.tripPrivacyProfileDataSubtitle,
                          onTap: () {
                            context.go('/trips/$tripId/settings/travellers');
                          },
                          enabled: canViewTravellers,
                        ),

                        const SizedBox(height: AmaterasuSpacing.legacy10),
                      ],

                      _PrivacyNoticeCard(
                        icon: (amaterasuRoundedIconsEnabled
                            ? Icons.shield_rounded
                            : Icons.shield_outlined),
                        title: l10n.tripPrivacyProfileData,
                        body:
                            '${l10n.tripTravellersSensitiveDataNotice}\n\n'
                            '${l10n.tripTravellersEditProfileNote}',
                      ),

                      const SizedBox(height: AmaterasuSpacing.lg),

                      _SectionTitle(l10n.tripPrivacyRolesSection),

                      const SizedBox(height: AmaterasuSpacing.sm),

                      _PrivacyNoticeCard(
                        icon: (amaterasuRoundedIconsEnabled
                            ? Icons.admin_panel_settings_rounded
                            : Icons.admin_panel_settings_outlined),
                        title: l10n.tripPrivacyRoles,
                        body: rolesText,
                      ),

                      const SizedBox(height: AmaterasuSpacing.lg),

                      _SectionTitle(l10n.tripPrivacyExternalSection),

                      const SizedBox(height: AmaterasuSpacing.sm),

                      _PrivacyNoticeCard(
                        icon: (amaterasuRoundedIconsEnabled
                            ? Icons.cloud_rounded
                            : Icons.cloud_outlined),
                        title: l10n.tripPrivacyExternalArchive,
                        body:
                            '$archiveText\n\n'
                            '${l10n.tripPrivacyExternalControl}',
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _inviteStatusLabel(
    AppLocalizations l10n,
    AsyncValue<TripInviteStatus> status,
  ) {
    return status.when(
      loading: () => l10n.tripPrivacyInviteStatusChecking,
      error: (error, stackTrace) => l10n.tripPrivacyInviteStatusUnavailable,
      data: (value) {
        return switch (value) {
          TripInviteStatus.missing => l10n.tripPrivacyInviteStatusMissing,
          TripInviteStatus.active => l10n.tripPrivacyInviteStatusActive,
          TripInviteStatus.revoked => l10n.tripPrivacyInviteStatusRevoked,
        };
      },
    );
  }

  String _roleLabel(AppLocalizations l10n, TripRole role) {
    return switch (role) {
      TripRole.owner => l10n.tripTravellersOwnerRole,
      TripRole.traveler => l10n.tripTravellersTravelerRole,
      TripRole.viewer => l10n.tripRolesViewer,
    };
  }

  String _providerLabel(AppLocalizations l10n, TripCloudProvider provider) {
    return switch (provider) {
      TripCloudProvider.googleDrive => l10n.tripCloudGoogleDrive,
      TripCloudProvider.oneDrive => l10n.tripCloudOneDrive,
      TripCloudProvider.dropbox => l10n.tripCloudDropbox,
    };
  }
}

// TODO(audit): C10 _Header/_SectionTitle simili nelle pagine impostazioni viaggio: valutare un widget condiviso.
class _Header extends StatelessWidget {
  const _Header({
    required this.title,
    required this.subtitle,
    required this.onBack,
  });

  final String title;
  final String subtitle;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.legacy20,
        AmaterasuSpacing.sm2,
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: onBack,
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: TripPrivacySettingsPage._titleColor,
            ),
          ),
          const SizedBox(width: AmaterasuSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: TripPrivacySettingsPage._titleColor,
                    fontSize: AmaterasuTextSize.display,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.legacy2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: TripPrivacySettingsPage._secondaryTextColor,
                    fontSize: AmaterasuTextSize.bodySmall,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    if (amaterasuTitoliNomiEnabled) return AmaterasuGroupLabel(text);
    return Text(
      text.toUpperCase(),
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        color: TripPrivacySettingsPage._secondaryTextColor,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.1,
      ),
    );
  }
}

class _PrivacyNoticeCard extends StatelessWidget {
  const _PrivacyNoticeCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    // Giro 11 (E1): the one settings card, text only.
    if (amaterasuImpostazioniUnicheEnabled) {
      return AmaterasuSettingsTile(icon: icon, title: title, subtitle: body);
    }
    return Container(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      decoration: BoxDecoration(
        color: TripPrivacySettingsPage._surfaceColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
        border: Border.all(color: TripPrivacySettingsPage._borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: TripPrivacySettingsPage._accentColor.withValues(
                alpha: 0.10,
              ),
              borderRadius: BorderRadius.circular(AmaterasuRadius.legacy13),
            ),
            child: Icon(
              icon,
              color: TripPrivacySettingsPage._accentColor,
              size: 22,
            ),
          ),
          const SizedBox(width: AmaterasuSpacing.legacy14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: TripPrivacySettingsPage._titleColor,
                    fontSize: AmaterasuTextSize.legacy15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.legacy5),
                Text(
                  body,
                  style: const TextStyle(
                    color: TripPrivacySettingsPage._secondaryTextColor,
                    fontSize: AmaterasuTextSize.bodySmall,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CenteredMessage extends StatelessWidget {
  const _CenteredMessage({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AmaterasuSpacing.lg),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: TripPrivacySettingsPage._secondaryTextColor,
            fontSize: AmaterasuTextSize.body,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}
