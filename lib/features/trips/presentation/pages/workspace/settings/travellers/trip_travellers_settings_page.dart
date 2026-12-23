// Impostazioni del viaggio - Viaggiatori: elenco, inviti, profili
// e rimozione.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_choice_sheet.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import 'package:amaterasutrip/features/auth/providers/auth_provider.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/models/trip_member.dart';
import 'package:amaterasutrip/features/trips/models/trip_member_name.dart';
import 'package:amaterasutrip/features/trips/providers/trip_member_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_dialog_frame.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';
import 'trip_member_role_actions.dart';

part 'trip_travellers_invite_link.dart';
part 'trip_travellers_invite_manage.dart';
part 'trip_travellers_member_actions.dart';
part 'trip_travellers_members_list.dart';
part 'trip_travellers_header.dart';
part 'trip_travellers_invite_card.dart';
part 'trip_travellers_member_card.dart';
part 'trip_travellers_member_avatar.dart';
part 'trip_travellers_member_sheet.dart';
part 'trip_travellers_info_rows.dart';
part 'trip_travellers_info_panel.dart';

class TripTravellersSettingsPage extends ConsumerStatefulWidget {
  const TripTravellersSettingsPage({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<TripTravellersSettingsPage> createState() =>
      _TripTravellersSettingsPageState();
}

enum _InviteAction { copy, share, regenerate, revoke }

const Color _backgroundColor = AmaterasuColors.page;
const Color _surfaceColor = AmaterasuColors.surfaceWarm;
const Color _surfaceRaisedColor = AmaterasuLegacySurfaces.cFF221915;
const Color _borderColor = AmaterasuColors.borderAccent;
const Color _accentColor = AmaterasuColors.accentBudget;
const Color _titleColor = AmaterasuColors.textPrimary;
const Color _secondaryTextColor = AmaterasuColors.textSecondary;
const Color _dangerColor = AmaterasuLegacyTones.cFFE05A54;

class _TripTravellersSettingsPageState
    extends ConsumerState<TripTravellersSettingsPage> {
  TripInviteCredentials? _activeInvite;
  Future<TripInviteCredentials>? _inviteRequest;

  String? _busyMemberUid;
  bool _inviteBusy = false;

  /// Member shown in the info panel (computer); null: the first one.
  String? _pickedUid;

  void _set(VoidCallback change) => setState(change);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final membersAsync = ref.watch(tripMembersProvider(widget.tripId));

    final tripAsync = ref.watch(tripProvider(widget.tripId));

    final access = ref.watch(tripAccessProvider(widget.tripId));

    final canInvite = access?.can(TripPermission.manageInvitations) ?? false;

    final trip = tripAsync.asData?.value;

    final v2 = amaterasuViaggiatoriV2Enabled;
    final invite = _InviteCard(
      enabled: canInvite && trip != null,
      busy: _inviteBusy,
      title: l10n.tripTravellersInvite,
      subtitle: l10n.tripTravellersInviteSubtitle,
      onTap: trip == null ? null : () => _shareInvitation(trip.name),
      onAction: trip == null
          ? null
          : (action) =>
                _handleInviteAction(action: action, tripName: trip.name),
    );
    final count = membersAsync.asData?.value.length;

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _Header(
              title: l10n.tripSettingsTravellers,
              subtitle: l10n.tripTravellersSettingsIntro,
              onBack: () {
                // Giro 11 (E3): back to Altro, where Viaggiatori lives.
                context.go(
                  amaterasuImpostazioniUnicheEnabled
                      ? '/trips/${widget.tripId}/more'
                      : '/trips/${widget.tripId}/settings',
                );
              },
            ),
            Expanded(
              child: AmaterasuInfoLayout(
                keyPrefix: 'travellers',
                panel: _panel(membersAsync.asData?.value, access),
                list: RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      AmaterasuSpacing.legacy20,
                      AmaterasuSpacing.sm2,
                      AmaterasuSpacing.legacy20,
                      AmaterasuSpacing.xl,
                    ),
                    children: [
                      // Tavola ImpViaggioViaggiatori: the invite at the end.
                      if (!v2) ...[
                        invite,
                        const SizedBox(height: AmaterasuSpacing.legacy14),
                      ],
                      _PrivacyNotice(
                        text:
                            Localizations.localeOf(context).languageCode == 'it'
                            ? 'Le risposte organizzative sono visibili ai membri del viaggio. Non inserire informazioni sanitarie.'
                            : 'Organizational answers are visible to trip members. Do not enter medical information.',
                      ),
                      const SizedBox(height: AmaterasuSpacing.lg),
                      Text(
                        v2 && count != null
                            ? l10n.tripTravellersCount(count)
                            : l10n.tripTravellersParticipants,
                        style: const TextStyle(
                          color: _titleColor,
                          fontSize: AmaterasuTextSize.legacy15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.legacy10),
                      _members(l10n, membersAsync, access),
                      // Giro 11 (G, 2.1.0): the table of the roles.
                      if (amaterasuRuoliEnabled) ...[
                        const SizedBox(height: AmaterasuSpacing.md),
                        AmaterasuSettingsTile(
                          key: const Key('travellers-roles'),
                          icon: Icons.admin_panel_settings_rounded,
                          title: l10n.tripRolesOpen,
                          subtitle: l10n.tripRolesSubtitle,
                          onTap: () => context.push(
                            '/trips/${widget.tripId}/more/travellers/roles',
                          ),
                        ),
                      ],
                      if (v2) ...[
                        const SizedBox(height: AmaterasuSpacing.lg),
                        invite,
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
