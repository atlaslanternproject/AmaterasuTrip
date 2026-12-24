// Pagina Privacy delle impostazioni: consensi, permessi, esportazione
// e informativa.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/links/amaterasu_privacy_url.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/privacy/privacy_consent_page.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/privacy/privacy_export_page.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/privacy/privacy_links_card.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/privacy/privacy_permissions_page.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class PrivacyPage extends StatefulWidget {
  const PrivacyPage({super.key});

  @override
  State<PrivacyPage> createState() => _PrivacyPageState();
}

class _PrivacyPageState extends State<PrivacyPage> {
  bool _permissionsExpanded = false;
  bool _consentExpanded = false;
  bool _exportExpanded = false;

  static const Color _backgroundColor = AmaterasuColors.page;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;

  static final Uri _privacyPolicyUrl = Uri.parse(amaterasuPrivacyPolicyUrl);

  Future<void> _openPrivacyPolicy() async {
    await launchUrl(_privacyPolicyUrl, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final policy = AmaterasuSettingsCard(
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.policy_rounded
          : Icons.policy_outlined),
      title: l10n.privacyDataTitle,
      subtitle: l10n.privacyDataSubtitle,
      onTap: _openPrivacyPolicy,
    );
    final permissions = AmaterasuSettingsCard(
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.admin_panel_settings_rounded
          : Icons.admin_panel_settings_outlined),
      title: l10n.privacyPermissionsTitle,
      subtitle: l10n.privacyPermissionsSubtitle,
      isExpanded: _permissionsExpanded,
      onTap: () {
        setState(() {
          _permissionsExpanded = !_permissionsExpanded;
        });
      },
      children: const [PrivacyPermissionsPage()],
    );
    final consent = AmaterasuSettingsCard(
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.fact_check_rounded
          : Icons.fact_check_outlined),
      title: l10n.privacyConsentTitle,
      subtitle: l10n.privacyConsentSubtitle,
      isExpanded: _consentExpanded,
      onTap: () {
        setState(() {
          _consentExpanded = !_consentExpanded;
        });
      },
      children: const [PrivacyConsentPage()],
    );
    final export = AmaterasuSettingsCard(
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.download_rounded
          : Icons.download_outlined),
      title: l10n.privacyExportTitle,
      subtitle: l10n.privacyExportSubtitle,
      isExpanded: _exportExpanded,
      onTap: () {
        setState(() {
          _exportExpanded = !_exportExpanded;
        });
      },
      children: const [PrivacyExportPage()],
    );
    final compliance = AmaterasuSettingsCard(
      key: const Key('privacy-compliance'),
      icon: Icons.gavel_rounded,
      title: l10n.supportCompliance,
      subtitle: l10n.supportComplianceSubtitle,
      onTap: () => context.push('/settings/privacy/compliance'),
    );

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        elevation: 0,
        title: Text(
          l10n.privacyTitle,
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
          Text(
            l10n.privacyIntro,
            style: const TextStyle(
              color: _subtitleColor,
              fontSize: AmaterasuTextSize.body,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          // Giro 2, blocco D (tavola Privacy): the same cards in groups.
          if (amaterasuModuliApprovati2Enabled) ...[
            AmaterasuGroupLabel(l10n.privacyGroupConsents),
            consent,
            const SizedBox(height: AmaterasuSpacing.legacy10),
            permissions,
            AmaterasuGroupLabel(l10n.privacyGroupData),
            export,
            // Giro 12 (C): invites, read-only links, attempts, Drive files.
            if (amaterasuPrivacyLinkEnabled) ...[
              const SizedBox(height: AmaterasuSpacing.legacy10),
              const PrivacyLinksCard(),
            ],
            AmaterasuGroupLabel(l10n.privacyGroupRules),
            compliance,
            const SizedBox(height: AmaterasuSpacing.legacy10),
            policy,
          ] else ...[
            policy,
            const SizedBox(height: AmaterasuSpacing.legacy10),
            permissions,
            const SizedBox(height: AmaterasuSpacing.legacy10),
            consent,
            const SizedBox(height: AmaterasuSpacing.legacy10),
            export,
            if (amaterasuPrivacyLinkEnabled) ...[
              const SizedBox(height: AmaterasuSpacing.legacy10),
              const PrivacyLinksCard(),
            ],
            const SizedBox(height: AmaterasuSpacing.legacy10),
            compliance,
          ],
        ],
      ),
    );
  }
}
