// Informazioni sul recupero dell'account (funzione in sviluppo),
// mostrate dentro la card Account.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';

class AccountSecurityRecoveryPage extends StatelessWidget {
  const AccountSecurityRecoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      appBar: AppBar(
        backgroundColor: AmaterasuColors.page,
        elevation: 0,
        title: Text(l10n.accountRecoveryTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.sm2,
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.xl,
        ),
        children: const [AccountSecurityRecoveryContent()],
      ),
    );
  }
}

/// Informazioni sul recupero, mostrate all'interno della card Account.
/// Non genera codici e non attiva il recupero crittografico.
class AccountSecurityRecoveryContent extends StatelessWidget {
  const AccountSecurityRecoveryContent({super.key});

  static const _surface = AmaterasuLegacySurfaces.cFF211A16;
  static const _border = AmaterasuColors.borderWarm;
  static const _accent = AmaterasuColors.accentSettings;
  static const _title = AmaterasuColors.textPrimary;
  static const _muted = AmaterasuColors.textMuted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
            border: Border.all(color: _border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                (amaterasuRoundedIconsEnabled
                    ? Icons.shield_rounded
                    : Icons.shield_outlined),
                color: _accent,
                size: 28,
              ),
              const SizedBox(height: AmaterasuSpacing.sm2),
              Text(
                l10n.accountRecoveryStatus,
                style: const TextStyle(
                  color: _accent,
                  fontSize: AmaterasuTextSize.label,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.legacy7),
              Text(
                l10n.accountRecoveryStatusTitle,
                style: const TextStyle(
                  color: _title,
                  fontSize: AmaterasuTextSize.legacy16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
              Text(
                l10n.accountRecoveryStatusDescription,
                style: const TextStyle(
                  color: _muted,
                  fontSize: AmaterasuTextSize.label,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.legacy18),
        Text(
          l10n.accountRecoverySectionTitle,
          style: const TextStyle(
            color: _title,
            fontSize: AmaterasuTextSize.legacy15,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.legacy10),
        _RecoveryInfoItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.key_rounded
              : Icons.key_outlined),
          title: l10n.accountRecoveryCodeTitle,
          description: l10n.accountRecoveryCodeDescription,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _RecoveryInfoItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.lock_rounded
              : Icons.lock_outline),
          title: l10n.accountRecoveryStorageTitle,
          description: l10n.accountRecoveryStorageDescription,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _RecoveryInfoItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.devices_rounded
              : Icons.devices_outlined),
          title: l10n.accountRecoveryDeviceTitle,
          description: l10n.accountRecoveryDeviceDescription,
        ),
        const SizedBox(height: AmaterasuSpacing.legacy14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              (amaterasuRoundedIconsEnabled
                  ? Icons.info_rounded
                  : Icons.info_outline),
              color: _accent,
              size: 17,
            ),
            const SizedBox(width: AmaterasuSpacing.legacy10),
            Expanded(
              child: Text(
                l10n.accountRecoveryNotice,
                style: const TextStyle(
                  color: _muted,
                  fontSize: AmaterasuTextSize.label,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RecoveryInfoItem extends StatelessWidget {
  const _RecoveryInfoItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AmaterasuSpacing.legacy13),
      decoration: BoxDecoration(
        color: AccountSecurityRecoveryContent._surface,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
        border: Border.all(color: AccountSecurityRecoveryContent._border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AccountSecurityRecoveryContent._accent, size: 22),
          const SizedBox(width: AmaterasuSpacing.sm2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AccountSecurityRecoveryContent._title,
                    fontSize: AmaterasuTextSize.body,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.legacy5),
                Text(
                  description,
                  style: const TextStyle(
                    color: AccountSecurityRecoveryContent._muted,
                    fontSize: AmaterasuTextSize.label,
                    height: 1.45,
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
