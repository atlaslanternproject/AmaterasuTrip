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

part 'language_page_card.dart';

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

  /// Blocco G: "Come il sistema" scelto.
  late bool _system = ref.read(languageProvider.notifier).followsSystem;
  @override
  void initState() {
    super.initState();
    _selectedLocale = ref.read(languageProvider);
  }

  bool _changed(Locale current) {
    final follows = ref.read(languageProvider.notifier).followsSystem;
    if (_system) return !follows;
    return follows || _selectedLocale != current;
  }

  Widget _systemCard(AppLocalizations l10n) => Padding(
    padding: const EdgeInsets.only(top: AmaterasuSpacing.legacy10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LanguageCard(
          key: const Key('language-system'),
          title: l10n.languageSystem,
          locale: const Locale('und'),
          isSelected: _system,
          onTap: () => setState(() => _system = true),
        ),
        const SizedBox(height: AmaterasuSpacing.md),
        Text(
          l10n.languageNote,
          style: const TextStyle(color: LanguagePage._subtitleColor),
        ),
      ],
    ),
  );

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
              itemCount:
                  supportedLocales.length +
                  (amaterasuSettingsV2Enabled ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == supportedLocales.length) {
                  return _systemCard(l10n);
                }
                final locale = supportedLocales[index];
                final isSelected = !_system && locale == _selectedLocale;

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
                        _system = false;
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
              onPressed: !_changed(currentLocale)
                  ? null
                  : () {
                      final n = ref.read(languageProvider.notifier);
                      _system ? n.setSystem() : n.setLanguage(_selectedLocale);
                      setState(() {});
                    },
            ),
          ),
        ],
      ),
    );
  }
}
