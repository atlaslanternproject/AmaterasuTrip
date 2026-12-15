// Pagina per scegliere la lingua dell'app (italiano, inglese, sistema).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:amaterasutrip/features/settings/providers/language_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class LanguagePage extends ConsumerStatefulWidget {
  const LanguagePage({super.key});
  static const Color _backgroundColor = AmaterasuColors.surfaceDeep;
  static const Color _cardColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;
  @override
  ConsumerState<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends ConsumerState<LanguagePage> {
  late Locale _selectedLocale;
  @override
  void initState() {
    super.initState();
    _selectedLocale = ref.read(languageProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = ref.watch(languageProvider);
    final supportedLocales = AppLocalizations.supportedLocales;

    return Scaffold(
      backgroundColor: LanguagePage._backgroundColor,
      appBar: AppBar(
        backgroundColor: LanguagePage._backgroundColor,
        elevation: 0,
        title: Text(
          l10n.settingsLanguage,
          style: const TextStyle(
            color: LanguagePage._titleColor,
            fontSize: AmaterasuTextSize.display,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.sm2,
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.md,
              ),
              itemCount: supportedLocales.length,
              itemBuilder: (context, index) {
                final locale = supportedLocales[index];
                final isSelected = locale == _selectedLocale;

                return Padding(
                  padding: EdgeInsets.only(
                    bottom: index == supportedLocales.length - 1
                        ? 0
                        : AmaterasuSpacing.legacy10,
                  ),
                  child: _LanguageCard(
                    title: l10n.settingsLanguageName(locale.languageCode),
                    locale: locale,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedLocale = locale;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AmaterasuSpacing.legacy20,
              0,
              AmaterasuSpacing.legacy20,
              AmaterasuSpacing.xl,
            ),
            child: AmaterasuButton.large(
              label: l10n.confirm,
              onPressed: _selectedLocale == currentLocale
                  ? null
                  : () {
                      ref
                          .read(languageProvider.notifier)
                          .setLanguage(_selectedLocale);
                    },
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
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
              vertical: 15,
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
