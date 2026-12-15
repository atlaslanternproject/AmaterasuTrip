// Spazio occupato e dati disponibili offline (gestione e pulizia).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';

class DataStoragePage extends StatelessWidget {
  const DataStoragePage({super.key});

  static const Color _sectionColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _disabledColor = AmaterasuLegacyTones.cFF6F665F;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        _StorageItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.offline_pin_rounded
              : Icons.offline_pin_outlined),
          title: l10n.dataOfflineAvailable,
          subtitle: l10n.dataOfflineAvailableSubtitle,
          enabled: false,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _StorageItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.sd_storage_rounded
              : Icons.sd_storage_outlined),
          title: l10n.dataStorageUsed,
          subtitle: l10n.dataStorageUsedUnavailable,
          enabled: false,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _StorageItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.folder_open_rounded
              : Icons.folder_open_outlined),
          title: l10n.dataManageOffline,
          subtitle: l10n.dataManageOfflineSubtitle,
          enabled: false,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _StorageItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.delete_rounded
              : Icons.delete_outline),
          title: l10n.dataClearOffline,
          subtitle: l10n.dataClearOfflineSubtitle,
          enabled: false,
        ),
      ],
    );
  }
}

class _StorageItem extends StatelessWidget {
  const _StorageItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.enabled,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final color = enabled
        ? DataStoragePage._accentColor
        : DataStoragePage._disabledColor;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: DataStoragePage._sectionColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
        border: Border.all(color: DataStoragePage._borderColor),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.legacy14,
        vertical: 13,
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: color.withValues(alpha: 0.65)),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: AmaterasuSpacing.legacy14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontSize: AmaterasuTextSize.legacy15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.xs),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: color,
                    fontSize: AmaterasuTextSize.label,
                    height: 1.25,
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
