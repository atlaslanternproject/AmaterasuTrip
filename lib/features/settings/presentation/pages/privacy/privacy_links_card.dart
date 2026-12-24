// Giro 12, blocco C (2.1.0): voce della pagina Privacy "Link, tentativi e
// file su Drive", con gli stessi testi dell'informativa pubblica (sezioni
// 7.3-7.5): link di invito e di sola lettura, contatore dei tentativi
// (impronta che scade dopo 24 ore), file caricati su Google Drive.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class PrivacyLinksCard extends StatefulWidget {
  const PrivacyLinksCard({super.key});

  @override
  State<PrivacyLinksCard> createState() => _PrivacyLinksCardState();
}

class _PrivacyLinksCardState extends State<PrivacyLinksCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    Widget title(String text) => Padding(
      padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
      child: Text(
        text,
        style: const TextStyle(
          color: AmaterasuColors.textPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
    Widget body(String text) => Padding(
      padding: const EdgeInsets.only(top: AmaterasuSpacing.xs),
      child: Text(
        text,
        style: const TextStyle(
          color: AmaterasuColors.textSecondary,
          fontSize: AmaterasuTextSize.body,
          height: 1.5,
        ),
      ),
    );
    return AmaterasuSettingsCard(
      key: const Key('privacy-links'),
      icon: Icons.link_rounded,
      title: l10n.privacyLinksTitle,
      subtitle: l10n.privacyLinksSubtitle,
      isExpanded: _open,
      onTap: () => setState(() => _open = !_open),
      children: [
        title(l10n.privacyLinksInviteTitle),
        body(l10n.privacyLinksInvite),
        body(l10n.privacyLinksView),
        title(l10n.privacyLinksAttemptsTitle),
        body(l10n.privacyLinksAttempts),
        title(l10n.privacyLinksDriveTitle),
        body(l10n.privacyLinksDrive),
      ],
    );
  }
}
