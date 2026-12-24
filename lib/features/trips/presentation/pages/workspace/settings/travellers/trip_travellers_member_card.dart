// Viaggiatori: card di un membro nell'elenco
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

class _MemberCard extends StatelessWidget {
  const _MemberCard({
    required this.member,
    required this.currentUser,
    required this.l10n,
    required this.busy,
    required this.onTap,
    this.picked = false,
  });

  final TripMember member;
  final User? currentUser;
  final AppLocalizations l10n;
  final bool busy;
  final VoidCallback onTap;

  /// Shown in the info panel (computer).
  final bool picked;

  @override
  Widget build(BuildContext context) {
    final isCurrentUser = currentUser?.uid == member.uid;

    // Blocco D (16/12): ruoli in parole semplici, "· tu" per sé.
    // Giro 14 (punto 5): il ruolo vero, come nella scheda della persona.
    final roleName = amaterasuRuoliEnabled
        ? tripMemberRoleName(l10n, member)
        : member.isAdmin
        ? l10n.tripTravellersOwnerName
        : l10n.tripTravellersTravelerName;
    final roleLabel = !amaterasuSpacesV2Enabled
        ? (member.isAdmin
              ? l10n.tripTravellersOwnerRole
              : l10n.tripTravellersTravelerRole)
        : isCurrentUser
        ? l10n.tripTravellersRoleYou(roleName)
        : roleName;

    final displayName =
        tripMemberShownName(member) ??
        (isCurrentUser
            ? l10n.tripTravellersYou
            : l10n.tripTravellersTravelerName);

    return Material(
      color: _surfaceRaisedColor,
      borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
      child: InkWell(
        onTap: busy ? null : onTap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
        child: Container(
          padding: const EdgeInsets.all(AmaterasuSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
            border: Border.all(
              color: picked
                  ? _accentColor
                  : _borderColor.withValues(alpha: 0.55),
            ),
          ),
          child: Row(
            children: [
              _MemberAvatar(photoUrl: member.photoUrl, size: 48),
              const SizedBox(width: AmaterasuSpacing.legacy14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: _titleColor,
                              fontSize: AmaterasuTextSize.legacy15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        // V2: "· tu" is already in the role.
                        if (isCurrentUser &&
                            !amaterasuViaggiatoriV2Enabled) ...[
                          const SizedBox(width: AmaterasuSpacing.legacy6),
                          Text(
                            '· ${l10n.tripTravellersYou}',
                            style: const TextStyle(
                              color: _secondaryTextColor,
                              fontSize: AmaterasuTextSize.label,
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (member.username != null &&
                        tripMemberShownName(member) != member.username) ...[
                      const SizedBox(height: AmaterasuSpacing.legacy2),
                      Text(
                        '@${member.username}',
                        style: const TextStyle(
                          color: _secondaryTextColor,
                          fontSize: AmaterasuTextSize.label,
                        ),
                      ),
                    ],
                    const SizedBox(height: AmaterasuSpacing.legacy5),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [_TinyBadge(text: roleLabel)],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AmaterasuSpacing.sm),
              busy
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: AmaterasuLoader(),
                    )
                  : const Icon(
                      Icons.chevron_right_rounded,
                      color: _secondaryTextColor,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
