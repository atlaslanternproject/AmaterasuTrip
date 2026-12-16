// Pagina Informazioni delle impostazioni: Stato dell'app (nome, versione
// con le novità, build) e Crediti e licenze. Privacy e assistenza hanno
// le loro pagine (Privacy e legale, Assistenza).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'information_history.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';

import 'information_app_page.dart';
import 'information_credits_page.dart';
import 'information_licenses_page.dart';
import 'information_sub_item.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class InformationPage extends StatefulWidget {
  const InformationPage({super.key});

  @override
  State<InformationPage> createState() => _InformationPageState();
}

class _InformationPageState extends State<InformationPage> {
  bool _appExpanded = false;
  bool _creditsExpanded = false;

  static const Color _backgroundColor = AmaterasuColors.surfaceDeep;
  static const Color _titleColor = AmaterasuColors.textPrimary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        elevation: 0,
        title: Text(
          l10n.settingsInformation,
          style: const TextStyle(
            color: _titleColor,
            fontSize: AmaterasuTextSize.display,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.sm2,
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.xl,
        ),
        children: [
          if (amaterasuSettingsV2Enabled) const InformationHistory(),
          AmaterasuSettingsCard(
            key: const Key('information-app'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.verified_rounded
                : Icons.verified_outlined),
            title: l10n.informationApp,
            subtitle: l10n.informationAppSubtitle,
            isExpanded: _appExpanded,
            onTap: () {
              setState(() {
                _appExpanded = !_appExpanded;
              });
            },
            children: const [InformationAppPage()],
          ),
          const SizedBox(height: AmaterasuSpacing.legacy10),
          AmaterasuSettingsCard(
            key: const Key('information-credits'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.favorite_border_rounded
                : Icons.favorite_border),
            title: l10n.informationCredits,
            subtitle: l10n.informationCreditsSubtitle,
            isExpanded: _creditsExpanded,
            onTap: () {
              setState(() {
                _creditsExpanded = !_creditsExpanded;
              });
            },
            children: [
              const InformationCreditsPage(),
              const SizedBox(height: AmaterasuSpacing.legacy10),
              InformationSubItem(
                key: const Key('information-licenses'),
                icon: (amaterasuRoundedIconsEnabled
                    ? Icons.description_rounded
                    : Icons.description_outlined),
                title: l10n.informationOpenSourceLicenses,
                subtitle: l10n.informationOpenSourceLicensesSubtitle,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const InformationLicensesPage(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
