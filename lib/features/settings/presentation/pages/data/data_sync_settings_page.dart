// Opzioni di sincronizzazione: attivazione, stato, ultima
// sincronizzazione e comando "sincronizza ora".

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';

class DataSyncSettingsPage extends StatefulWidget {
  const DataSyncSettingsPage({super.key});

  @override
  State<DataSyncSettingsPage> createState() => _DataSyncSettingsPageState();
}

class _DataSyncSettingsPageState extends State<DataSyncSettingsPage> {
  static const String _syncEnabledKey = 'data_sync_enabled';

  static const Color _sectionColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;
  static const Color _disabledColor = AmaterasuLegacyTones.cFF6F665F;

  bool _syncEnabled = true;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final preferences = await SharedPreferences.getInstance();

    if (!mounted) {
      return;
    }

    setState(() {
      _syncEnabled = preferences.getBool(_syncEnabledKey) ?? true;
      _loading = false;
    });
  }

  Future<void> _setSyncEnabled(bool value) async {
    setState(() {
      _syncEnabled = value;
    });

    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_syncEnabledKey, value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AmaterasuSpacing.md),
        child: Center(child: AmaterasuLoader()),
      );
    }

    return Column(
      children: [
        _SwitchItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.sync_rounded
              : Icons.sync),
          title: l10n.dataSyncEnabled,
          subtitle: l10n.dataSyncEnabledSubtitle,
          value: _syncEnabled,
          onChanged: _setSyncEnabled,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _InfoItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.sync_rounded
              : Icons.sync_outlined),
          title: l10n.dataSyncNow,
          subtitle: l10n.dataSyncNowSubtitle,
          enabled: false,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _InfoItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.history_rounded
              : Icons.history),
          title: l10n.dataSyncLast,
          subtitle: l10n.dataSyncNever,
          enabled: false,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _InfoItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.cloud_rounded
              : Icons.cloud_outlined),
          title: l10n.dataSyncStatus,
          subtitle: l10n.dataSyncStatusUnavailable,
          enabled: false,
        ),
      ],
    );
  }
}

class _SwitchItem extends StatelessWidget {
  const _SwitchItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _DataSyncSettingsPageState._sectionColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
        border: Border.all(color: _DataSyncSettingsPageState._borderColor),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.legacy14,
        vertical: AmaterasuSpacing.legacy11,
      ),
      child: Row(
        children: [
          _SettingsIcon(icon: icon),
          const SizedBox(width: AmaterasuSpacing.legacy14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: _DataSyncSettingsPageState._titleColor,
                    fontSize: AmaterasuTextSize.legacy15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.xs),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: _DataSyncSettingsPageState._subtitleColor,
                    fontSize: AmaterasuTextSize.label,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AmaterasuSpacing.legacy10),
          Switch(
            value: value,
            activeThumbColor: _DataSyncSettingsPageState._accentColor,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  const _InfoItem({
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
    final titleColor = enabled
        ? _DataSyncSettingsPageState._titleColor
        : _DataSyncSettingsPageState._disabledColor;

    final subtitleColor = enabled
        ? _DataSyncSettingsPageState._subtitleColor
        : _DataSyncSettingsPageState._disabledColor;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _DataSyncSettingsPageState._sectionColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
        border: Border.all(color: _DataSyncSettingsPageState._borderColor),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.legacy14,
        vertical: AmaterasuSpacing.legacy13,
      ),
      child: Row(
        children: [
          _SettingsIcon(icon: icon, enabled: enabled),
          const SizedBox(width: AmaterasuSpacing.legacy14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: titleColor,
                    fontSize: AmaterasuTextSize.legacy15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.xs),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: subtitleColor,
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

class _SettingsIcon extends StatelessWidget {
  const _SettingsIcon({required this.icon, this.enabled = true});

  final IconData icon;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final color = enabled
        ? _DataSyncSettingsPageState._accentColor
        : _DataSyncSettingsPageState._disabledColor;

    if (amaterasuImpostazioniTavoleEnabled) {
      return AmaterasuIconBadge(
        icon: icon,
        color: color,
        size: 40,
        iconSize: 20,
      );
    }
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color.withValues(alpha: 0.65)),
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }
}
