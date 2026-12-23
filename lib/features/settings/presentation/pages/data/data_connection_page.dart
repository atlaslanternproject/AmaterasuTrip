// Opzioni di connessione: download automatici, uso dei dati mobili
// e scaricamento solo con Wi-Fi.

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

class DataConnectionPage extends StatefulWidget {
  const DataConnectionPage({super.key});

  @override
  State<DataConnectionPage> createState() => _DataConnectionPageState();
}

class _DataConnectionPageState extends State<DataConnectionPage> {
  static const String _wifiOnlyKey = 'data_sync_wifi_only';
  static const String _automaticDownloadsKey = 'data_automatic_downloads';

  static const Color _sectionColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;

  bool _wifiOnly = true;
  bool _automaticDownloads = false;
  bool _loading = true;

  bool get _mobileData => !_wifiOnly;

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
      _wifiOnly = preferences.getBool(_wifiOnlyKey) ?? true;
      _automaticDownloads =
          preferences.getBool(_automaticDownloadsKey) ?? false;
      _loading = false;
    });
  }

  Future<void> _setWifiOnly(bool value) async {
    setState(() {
      _wifiOnly = value;
    });

    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_wifiOnlyKey, value);
  }

  Future<void> _setMobileData(bool value) async {
    await _setWifiOnly(!value);
  }

  Future<void> _setAutomaticDownloads(bool value) async {
    setState(() {
      _automaticDownloads = value;
    });

    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_automaticDownloadsKey, value);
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
        _ConnectionSwitchItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.wifi_rounded
              : Icons.wifi),
          title: l10n.dataWifiOnly,
          subtitle: l10n.dataWifiOnlySubtitle,
          value: _wifiOnly,
          onChanged: _setWifiOnly,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _ConnectionSwitchItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.signal_cellular_alt_rounded
              : Icons.signal_cellular_alt),
          title: l10n.dataMobileData,
          subtitle: l10n.dataMobileDataSubtitle,
          value: _mobileData,
          onChanged: _setMobileData,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        _ConnectionSwitchItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.download_rounded
              : Icons.download_outlined),
          title: l10n.dataAutomaticDownloads,
          subtitle: l10n.dataAutomaticDownloadsSubtitle,
          value: _automaticDownloads,
          onChanged: _setAutomaticDownloads,
        ),
      ],
    );
  }
}

class _ConnectionSwitchItem extends StatelessWidget {
  const _ConnectionSwitchItem({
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
        color: _DataConnectionPageState._sectionColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
        border: Border.all(color: _DataConnectionPageState._borderColor),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.legacy14,
        vertical: AmaterasuSpacing.legacy11,
      ),
      child: Row(
        children: [
          amaterasuImpostazioniTavoleEnabled
              ? AmaterasuIconBadge(
                  icon: icon,
                  color: _DataConnectionPageState._accentColor,
                  size: 40,
                  iconSize: 20,
                )
              : Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _DataConnectionPageState._accentColor.withValues(
                        alpha: 0.65,
                      ),
                    ),
                  ),
                  child: const Icon(
                    (amaterasuRoundedIconsEnabled
                        ? Icons.circle_rounded
                        : Icons.circle),
                    color: _DataConnectionPageState._accentColor,
                    size: 20,
                  ),
                ),
          const SizedBox(width: AmaterasuSpacing.legacy14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: _DataConnectionPageState._titleColor,
                    fontSize: AmaterasuTextSize.legacy15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.xs),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: _DataConnectionPageState._subtitleColor,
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
            activeThumbColor: _DataConnectionPageState._accentColor,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
