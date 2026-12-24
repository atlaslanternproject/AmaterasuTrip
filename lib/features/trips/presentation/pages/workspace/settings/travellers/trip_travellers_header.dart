// Viaggiatori: intestazione della pagina e avviso sulla privacy
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

class _Header extends StatelessWidget {
  const _Header({
    required this.title,
    required this.subtitle,
    required this.onBack,
  });

  final String title;
  final String subtitle;
  final VoidCallback onBack;

  // Giro 14 (punto 14): l'intestazione comune di tutte le pagine.
  @override
  Widget build(BuildContext context) => AmaterasuPageHeader(
    title: title,
    subtitle: Text(
      subtitle,
      style: const TextStyle(color: AmaterasuColors.textSecondary),
    ),
    onBack: onBack,
  );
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
