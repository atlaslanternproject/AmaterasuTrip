// Voci delle Impostazioni come la tavola (blocco G): in cima la card con
// lo username (Profilo), poi i gruppi "App" e "Privacy e aiuto" con le
// stesse pagine di oggi e la nuova Accessibilità. Nessuna voce sparisce.
// Sesto giro, blocco D: Account sotto il profilo, titoli dei gruppi comuni
// e "Supporto", come la tavola Impostazioni.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/features/settings/providers/language_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The app version, read once.
final settingsVersionProvider = FutureProvider<String>(
  (ref) async => (await PackageInfo.fromPlatform()).version,
);

List<Widget> settingsV2Items(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context)!;
  final username = ref.watch(currentUserProfileProvider).value?.username;
  final lang = ref.watch(languageProvider).languageCode;
  final version = ref.watch(settingsVersionProvider).asData?.value;
  Widget item(String key, IconData icon, String title, String sub, String to) =>
      Padding(
        padding: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy10),
        child: AmaterasuSettingsCard(
          key: Key('settings-$key'),
          icon: icon,
          title: title,
          subtitle: sub,
          onTap: () => context.push(to),
        ),
      );
  const boards = amaterasuImpostazioniTavoleEnabled;
  Widget group(String text) => boards
      ? AmaterasuGroupLabel(text)
      : Padding(
          padding: const EdgeInsets.only(
            top: AmaterasuSpacing.sm2,
            bottom: AmaterasuSpacing.sm,
          ),
          child: Text(
            text,
            style: const TextStyle(
              color: AmaterasuColors.accentGold,
              fontWeight: FontWeight.w700,
            ),
          ),
        );
  final accountItem = item(
    'account',
    Icons.lock_rounded,
    l10n.settingsAccount,
    l10n.settingsAccountSubtitle,
    '/settings/account',
  );
  return [
    item(
      'profile',
      Icons.person_rounded,
      username == null ? l10n.settingsProfile : '@$username',
      l10n.settingsProfileAndAccount,
      '/settings/profile',
    ),
    if (boards) accountItem,
    group(l10n.settingsGroupApp),
    item(
      'appearance',
      Icons.text_fields_rounded,
      l10n.settingsAppearance,
      boards ? l10n.settingsAppearanceSubV2 : l10n.settingsAppearanceShort,
      '/settings/appearance',
    ),
    item(
      'accessibility',
      Icons.visibility_rounded, // tavola Impostazioni: l'occhio
      l10n.settingsAccessibility,
      l10n.settingsAccessibilitySubtitle,
      '/settings/accessibility',
    ),
    item(
      'language',
      Icons.language_rounded,
      l10n.settingsLanguage,
      l10n.settingsLanguageName(lang),
      '/settings/language',
    ),
    item(
      'data',
      Icons.cloud_rounded,
      l10n.settingsDataOffline,
      boards ? l10n.settingsDataOfflineSubV2 : l10n.settingsDataOfflineSub,
      '/settings/data',
    ),
    group(l10n.settingsGroupPrivacy),
    if (!boards) accountItem,
    item(
      'privacy',
      Icons.shield_rounded,
      l10n.settingsPrivacy,
      l10n.settingsPrivacySubtitle,
      '/settings/privacy',
    ),
    item(
      'information',
      Icons.info_rounded,
      l10n.settingsInformation,
      version == null
          ? l10n.settingsInformationSubtitle
          : l10n.settingsInfoVersion(version),
      '/settings/information',
    ),
    item(
      'support',
      Icons.support_agent_rounded,
      boards ? l10n.settingsSupportV2 : l10n.settingsSupport,
      boards ? l10n.settingsSupportSubV2 : l10n.settingsSupportSubtitle,
      '/settings/support',
    ),
  ];
}
