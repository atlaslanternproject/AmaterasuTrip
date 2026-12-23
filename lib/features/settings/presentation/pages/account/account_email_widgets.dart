// Parte di account_email_page.dart: piccoli widget della sezione email.

part of 'account_email_page.dart';

class _AccountSubItem extends StatelessWidget {
  const _AccountSubItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  static const Color _sectionColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;
  static const Color _chevronColor = AmaterasuColors.textWarm;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
        child: Ink(
          decoration: BoxDecoration(
            color: _sectionColor,
            borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
            border: Border.all(color: _borderColor, width: 1),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AmaterasuSpacing.legacy14,
            vertical: AmaterasuSpacing.legacy13,
          ),
          child: Row(
            children: [
              amaterasuImpostazioniTavoleEnabled
                  ? AmaterasuIconBadge(
                      icon: icon,
                      color: _accentColor,
                      size: 40,
                      iconSize: 20,
                    )
                  : Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _accentColor.withValues(alpha: 0.65),
                        ),
                      ),
                      child: Icon(icon, color: _accentColor, size: 20),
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
                        fontSize: AmaterasuTextSize.legacy15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: AmaterasuSpacing.xs),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _subtitleColor,
                        fontSize: AmaterasuTextSize.label,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AmaterasuSpacing.legacy10),
              const Icon(
                (amaterasuRoundedIconsEnabled
                    ? Icons.chevron_right_rounded
                    : Icons.chevron_right),
                color: _chevronColor,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
