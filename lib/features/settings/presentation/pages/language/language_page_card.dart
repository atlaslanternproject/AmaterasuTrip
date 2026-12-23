// Card di una lingua nella pagina Lingua (bandiera, nome, segno di scelta),
// in un file a parte per tenere la pagina corta.

part of 'language_page.dart';

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    super.key,
    required this.title,
    required this.locale,
    required this.isSelected,
    required this.onTap,
  });
  final String title;
  final Locale locale;
  final bool isSelected;
  final VoidCallback onTap;
  static const Map<String, String> _languageFlags = {
    'it': '🇮🇹',
    'en': '🇬🇧',
  };
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        child: Ink(
          decoration: BoxDecoration(
            color: LanguagePage._cardColor,
            borderRadius: BorderRadius.circular(AmaterasuRadius.md),
            border: Border.all(
              color: isSelected
                  ? LanguagePage._accentColor.withValues(alpha: 0.75)
                  : LanguagePage._borderColor,
              width: 1,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.md,
              vertical: AmaterasuSpacing.legacy15,
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? LanguagePage._accentColor.withValues(alpha: 0.75)
                          : LanguagePage._borderColor,
                    ),
                  ),
                  child: Text(
                    _languageFlags[locale.languageCode] ?? '🌐',
                    style: const TextStyle(fontSize: AmaterasuTextSize.number),
                  ),
                ),
                const SizedBox(width: AmaterasuSpacing.legacy14),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: LanguagePage._titleColor,
                      fontSize: AmaterasuTextSize.legacy16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: AmaterasuSpacing.legacy10),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? LanguagePage._accentColor
                        : Colors.transparent,
                    border: Border.all(
                      color: isSelected
                          ? LanguagePage._accentColor
                          : LanguagePage._subtitleColor,
                    ),
                  ),
                  child: isSelected
                      ? const Icon(
                          (amaterasuRoundedIconsEnabled
                              ? Icons.check_rounded
                              : Icons.check),
                          color: LanguagePage._backgroundColor,
                          size: 18,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
