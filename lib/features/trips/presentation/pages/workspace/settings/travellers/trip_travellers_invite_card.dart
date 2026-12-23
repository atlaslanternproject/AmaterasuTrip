// Viaggiatori: card "Invita" con il menu delle azioni del link
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

class _InviteCard extends StatelessWidget {
  const _InviteCard({
    required this.enabled,
    required this.busy,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.onAction,
  });

  final bool enabled;
  final bool busy;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final ValueChanged<_InviteAction>? onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Container(
        decoration: BoxDecoration(
          color: _surfaceColor,
          borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
          border: Border.all(color: _borderColor.withValues(alpha: 0.6)),
        ),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: enabled && !busy ? onTap : null,
                borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
                child: Padding(
                  padding: const EdgeInsets.all(AmaterasuSpacing.md),
                  child: Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: _accentColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(
                            AmaterasuRadius.md,
                          ),
                        ),
                        child: busy
                            ? const Padding(
                                padding: EdgeInsets.all(AmaterasuSpacing.sm2),
                                child: AmaterasuLoader(),
                              )
                            : const Icon(
                                Icons.person_add_alt_1_rounded,
                                color: _accentColor,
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
                                color: _titleColor,
                                fontSize: AmaterasuTextSize.legacy16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: AmaterasuSpacing.legacy3),
                            Text(
                              subtitle,
                              style: const TextStyle(
                                color: _secondaryTextColor,
                                fontSize: AmaterasuTextSize.bodySmall,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (enabled && !busy)
              PopupMenuButton<_InviteAction>(
                color: _surfaceRaisedColor,
                icon: const Icon(
                  Icons.more_vert_rounded,
                  color: _secondaryTextColor,
                ),
                onSelected: onAction,
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: _InviteAction.copy,
                    child: Text(l10n.tripTravellersCopyInvite),
                  ),
                  PopupMenuItem(
                    value: _InviteAction.share,
                    child: Text(l10n.tripTravellersShareInvite),
                  ),
                  PopupMenuItem(
                    value: _InviteAction.regenerate,
                    child: Text(l10n.tripTravellersRegenerateInvite),
                  ),
                  PopupMenuItem(
                    value: _InviteAction.revoke,
                    child: Text(l10n.tripTravellersRevokeInvite),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
