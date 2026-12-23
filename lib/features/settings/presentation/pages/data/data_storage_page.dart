// Spazio occupato e dati disponibili offline (gestione e pulizia). Con
// amaterasuSettingsTidyEnabled (passo 6y) un gruppo "Sul dispositivo" con
// "Elimina cache": foto e mappe in memoria; i dati restano sul server.
// Con amaterasuOfflineEnabled (blocco F) anche la copia dei viaggi.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';
import 'package:amaterasutrip/features/settings/data/services/offline_trips.dart';
import 'package:amaterasutrip/features/settings/data/services/offline_trips_actions.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';

part 'data_offline_trips.dart';
part 'data_storage_item.dart';

class DataStoragePage extends StatelessWidget {
  const DataStoragePage({super.key, this.withTrips = true});

  /// False in the one-page "Dati e offline" (sesto giro, blocco D), which
  /// shows the trips in their own group above.
  final bool withTrips;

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
      if (!withTrips)
        AmaterasuGroupLabel(l10n.dataOnDevice)
      else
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
        subtitle: amaterasuOfflineEnabled
            ? l10n.dataClearCacheOfflineSubtitle
            : l10n.dataClearCacheSubtitle,
        enabled: true,
        onTap: () async {
          // Images and map tiles kept in memory; nothing on the server.
          PaintingBinding.instance.imageCache
            ..clear()
            ..clearLiveImages();
          if (!amaterasuOfflineEnabled) {
            showAmaterasuMessage(context, l10n.dataCacheCleared);
            return;
          }
          final container = ProviderScope.containerOf(context);
          final ok = await confirmAmaterasuAction(
            context,
            title: l10n.dataClearCacheConfirmTitle,
            body: l10n.dataClearCacheConfirmBody,
            confirmLabel: l10n.dataClearCacheConfirm,
            destructive: true,
            keyPrefix: 'clear-cache',
          );
          if (ok) await container.read(offlineTripsActionsProvider).eraseAll();
        },
      ),
      if (amaterasuOfflineEnabled && withTrips) const DataOfflineTrips(),
    ],
  );
}
