// Spiega i permessi del dispositivo (posizione, foto, notifiche)
// e a cosa servono.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class PrivacyPermissionsPage extends StatelessWidget {
  const PrivacyPermissionsPage({super.key});

  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _textColor = AmaterasuColors.textSecondary;
  static const Color _accentColor = AmaterasuColors.accentGoldDark;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.privacyPermissionsIntro,
          style: const TextStyle(
            color: _textColor,
            fontSize: AmaterasuTextSize.body,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.lg),
        _PermissionSection(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.notifications_none_rounded
              : Icons.notifications_none_outlined),
          title: l10n.privacyPermissionsNotificationsTitle,
          body: l10n.privacyPermissionsNotificationsBody,
        ),
        _PermissionSection(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.photo_library_rounded
              : Icons.photo_library_outlined),
          title: l10n.privacyPermissionsMediaTitle,
          body: l10n.privacyPermissionsMediaBody,
        ),
        _PermissionSection(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.location_on_rounded
              : Icons.location_on_outlined),
          title: l10n.privacyPermissionsLocationTitle,
          body: l10n.privacyPermissionsLocationBody,
        ),
      ],
    );
  }
}

class _PermissionSection extends StatelessWidget {
  const _PermissionSection({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: PrivacyPermissionsPage._accentColor, size: 22),
          const SizedBox(width: AmaterasuSpacing.sm2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: PrivacyPermissionsPage._titleColor,
                    fontWeight: FontWeight.w600,
                    fontSize: AmaterasuTextSize.legacy15,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.legacy6),
                Text(
                  body,
                  style: const TextStyle(
                    color: PrivacyPermissionsPage._textColor,
                    fontSize: AmaterasuTextSize.bodySmall,
                    height: 1.5,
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
