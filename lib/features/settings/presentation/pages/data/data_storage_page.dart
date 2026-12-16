// Spazio occupato e dati disponibili offline (gestione e pulizia). Con
// amaterasuSettingsTidyEnabled (passo 6y) un gruppo "Sul dispositivo" con
// "Elimina cache": foto e mappe in memoria; i dati restano sul server.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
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
    if (amaterasuSettingsTidyEnabled) return _onDevice(context, l10n);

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

  Widget _onDevice(BuildContext context, AppLocalizations l10n) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
        child: Text(
          l10n.dataOnDevice,
          style: const TextStyle(
            color: AmaterasuColors.accentGold,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      _StorageItem(
        key: const Key('data-clear-cache'),
        icon: Icons.cleaning_services_rounded,
        title: l10n.dataClearCache,
        subtitle: l10n.dataClearCacheSubtitle,
        enabled: true,
        onTap: () {
          // Images and map tiles kept in memory; nothing on the server.
          PaintingBinding.instance.imageCache
            ..clear()
            ..clearLiveImages();
          showAmaterasuMessage(context, l10n.dataCacheCleared);
        },
      ),
    ],
  );
}

class _StorageItem extends StatelessWidget {
  const _StorageItem({
    super.key,
    this.onTap,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.enabled,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = enabled
        ? DataStoragePage._accentColor
        : DataStoragePage._disabledColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: DataStoragePage._sectionColor,
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
          border: Border.all(color: DataStoragePage._borderColor),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: AmaterasuSpacing.legacy14,
          vertical: AmaterasuSpacing.legacy13,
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
      ),
    );
  }
}
