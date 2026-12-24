// Viaggiatori: scheda con i dettagli di un membro
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

class _MemberDetailsSheet extends StatelessWidget {
  const _MemberDetailsSheet({
    required this.member,
    required this.isCurrentUser,
    required this.canManage,
    required this.busy,
    required this.onEdit,
    required this.onRemove,
    this.embedded = false,
    this.roles,
  });

  /// Giro 11 (G): role change and passing the organiser role.
  final Widget? roles;

  final TripMember member;
  final bool isCurrentUser;
  final bool canManage;
  final bool busy;
  final VoidCallback? onEdit;
  final VoidCallback? onRemove;

  /// In the info panel (computer): no scroll of its own, common actions.
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final profile = member.organizationalProfile;

    final role = amaterasuRuoliEnabled
        ? tripMemberRoleName(l10n, member)
        : amaterasuSpacesV2Enabled
        ? (member.isAdmin
              ? l10n.tripTravellersOwnerName
              : l10n.tripTravellersTravelerName)
        : (member.isAdmin
              ? l10n.tripTravellersOwnerRole
              : l10n.tripTravellersTravelerRole);

    final name = tripMemberShownName(member) ?? l10n.tripTravellersTravelerName;

    final joinedAt = member.joinedAt == null
        ? l10n.tripTravellersUnknown
        : AmaterasuDates.day(context, member.joinedAt!);

    String yesNo(bool? value) {
      if (value == null) {
        return l10n.tripTravellersNotProvided;
      }

      return value ? l10n.tripTravellersYes : l10n.tripTravellersNo;
    }

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(child: _MemberAvatar(photoUrl: member.photoUrl, size: 82)),
        const SizedBox(height: AmaterasuSpacing.legacy14),
        Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _titleColor,
            fontSize: AmaterasuTextSize.legacy21,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (member.username != null) ...[
          const SizedBox(height: AmaterasuSpacing.legacy3),
          Text(
            '@${member.username}',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _secondaryTextColor,
              fontSize: AmaterasuTextSize.bodySmall,
            ),
          ),
        ],
        const SizedBox(height: AmaterasuSpacing.legacy18),
        _InfoSection(
          title: l10n.tripTravellersMembership,
          rows: [
            _InfoRowData(label: l10n.tripTravellersRole, value: role),
            _InfoRowData(label: l10n.tripTravellersJoinedAt, value: joinedAt),
          ],
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        _InfoSection(
          title: l10n.tripTravellersOrganisation,
          rows: [
            _InfoRowData(
              label: l10n.tripTravellersEsim,
              value: yesNo(profile?.hasEsimOrInternet),
            ),
            _InfoRowData(
              label: l10n.tripTravellersCheckedBaggage,
              value: yesNo(profile?.hasCheckedBaggage),
            ),
            _InfoRowData(
              label: l10n.tripTravellersCabinBaggage,
              value: yesNo(profile?.hasCabinBaggage10Kg),
            ),
          ],
        ),
        const SizedBox(height: AmaterasuSpacing.legacy18),
        ?roles,
        if (embedded)
          _panelActions(l10n)
        else ...[
          if (onEdit != null)
            FilledButton.icon(
              onPressed: busy ? null : onEdit,
              icon: const Icon(Icons.edit_rounded),
              label: Text(l10n.tripTravellersEditMyProfile),
            ),
          if (onRemove != null) ...[
            const SizedBox(height: AmaterasuSpacing.legacy10),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: _dangerColor),
              onPressed: busy ? null : onRemove,
              icon: Icon(
                isCurrentUser
                    ? Icons.logout_rounded
                    : Icons.person_remove_alt_1_rounded,
              ),
              label: Text(
                isCurrentUser
                    ? l10n.tripTravellersLeave
                    : l10n.tripTravellersRemove,
              ),
            ),
          ],
        ],
        if (member.isAdmin) ...[
          const SizedBox(height: AmaterasuSpacing.sm2),
          Text(
            amaterasuViaggiatoriV2Enabled
                ? l10n.tripTravellersOwnerProtectedShort
                : l10n.tripTravellersOwnerProtected,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _secondaryTextColor,
              fontSize: AmaterasuTextSize.label,
              height: 1.35,
            ),
          ),
        ],
      ],
    );
    if (embedded) return content;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.xs,
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.xl,
        ),
        child: content,
      ),
    );
  }

  /// Panel actions in the common row: Edit full, Leave / Remove red last.
  Widget _panelActions(AppLocalizations l10n) {
    final edit = onEdit;
    final remove = onRemove;
    return AmaterasuInfoActions(
      primary: edit == null
          ? null
          : AmaterasuButton.primary(
              key: const Key('travellers-info-edit'),
              label: l10n.tripTravellersEditMyProfile,
              icon: Icons.edit_rounded,
              onPressed: busy ? null : edit,
            ),
      delete: remove == null
          ? null
          : AmaterasuButton(
              key: const Key('travellers-info-remove'),
              kind: AmaterasuButtonKind.destructive,
              label: isCurrentUser
                  ? l10n.tripTravellersLeave
                  : l10n.tripTravellersRemove,
              icon: isCurrentUser
                  ? Icons.logout_rounded
                  : Icons.person_remove_alt_1_rounded,
              onPressed: busy ? null : remove,
            ),
    );
  }
}
