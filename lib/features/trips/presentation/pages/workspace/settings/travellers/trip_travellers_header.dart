// Viaggiatori: intestazione della pagina e avviso sulla privacy
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

// TODO(audit): C10 _Header simile nelle pagine impostazioni viaggio: valutare un widget condiviso.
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
            icon: const Icon(Icons.arrow_back_rounded, color: _titleColor),
          ),
          const SizedBox(width: AmaterasuSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: _titleColor,
                    fontSize: AmaterasuTextSize.display,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.legacy2),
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
    );
  }
}

class _PrivacyNotice extends StatelessWidget {
  const _PrivacyNotice({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
      decoration: BoxDecoration(
        color: _accentColor.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
        border: Border.all(color: _accentColor.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            (amaterasuRoundedIconsEnabled
                ? Icons.shield_rounded
                : Icons.shield_outlined),
            color: _accentColor,
            size: 20,
          ),
          const SizedBox(width: AmaterasuSpacing.legacy10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: _secondaryTextColor,
                fontSize: AmaterasuTextSize.label,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
