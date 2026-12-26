// Viaggiatori: card "Invita" che apre il popup comune dell'invito
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

class _InviteCard extends StatelessWidget {
  const _InviteCard({
    required this.enabled,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final bool enabled;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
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
                onTap: enabled ? onTap : null,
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
                        child: const Icon(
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
          ],
        ),
      ),
    );
  }
}
