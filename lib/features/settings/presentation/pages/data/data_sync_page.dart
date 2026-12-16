// Pagina Dati e sincronizzazione: sezioni connessione, spazio
// e sincronizzazione. Sesto giro, blocco D: con l'interruttore una sola
// pagina come la tavola (data_one_page.dart), titolo uguale alla voce.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';

import 'data_sync_settings_page.dart';
import 'data_storage_page.dart';
import 'data_connection_page.dart';
import 'data_one_page.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class DataSyncPage extends StatefulWidget {
  const DataSyncPage({super.key});

  @override
  State<DataSyncPage> createState() => _DataSyncPageState();
}

class _DataSyncPageState extends State<DataSyncPage> {
  bool _syncExpanded = false;
  bool _storageExpanded = false;
  bool _connectionExpanded = false;

  static const Color _backgroundColor = AmaterasuColors.page;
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
          amaterasuImpostazioniTavoleEnabled
              ? l10n.settingsDataOffline
              : l10n.settingsDataSync,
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
        children: amaterasuImpostazioniTavoleEnabled
            ? dataOnePageChildren(l10n)
            : [
                AmaterasuSettingsCard(
                  icon: (amaterasuRoundedIconsEnabled
                      ? Icons.sync_rounded
                      : Icons.sync_outlined),
                  title: l10n.dataSyncSection,
                  subtitle: l10n.dataSyncSectionSubtitle,
                  isExpanded: _syncExpanded,
                  onTap: () {
                    setState(() {
                      _syncExpanded = !_syncExpanded;
                    });
                  },
                  children: const [DataSyncSettingsPage()],
                ),
                const SizedBox(height: AmaterasuSpacing.legacy10),
                AmaterasuSettingsCard(
                  icon: (amaterasuRoundedIconsEnabled
                      ? Icons.storage_rounded
                      : Icons.storage_outlined),
                  title: l10n.dataStorageSection,
                  subtitle: l10n.dataStorageSectionSubtitle,
                  isExpanded: _storageExpanded,
                  onTap: () {
                    setState(() {
                      _storageExpanded = !_storageExpanded;
                    });
                  },
                  children: const [DataStoragePage()],
                ),
                const SizedBox(height: AmaterasuSpacing.legacy10),
                AmaterasuSettingsCard(
                  icon: (amaterasuRoundedIconsEnabled
                      ? Icons.wifi_rounded
                      : Icons.wifi_outlined),
                  title: l10n.dataConnectionSection,
                  subtitle: l10n.dataConnectionSectionSubtitle,
                  isExpanded: _connectionExpanded,
                  onTap: () {
                    setState(() {
                      _connectionExpanded = !_connectionExpanded;
                    });
                  },
                  children: const [DataConnectionPage()],
                ),
              ],
      ),
    );
  }
}
