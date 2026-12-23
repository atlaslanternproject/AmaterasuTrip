// Contenuto della card "Suggerimenti di Hikari" in Impostazioni > Aspetto:
// interruttore dei suggerimenti e "Ripristina i suggerimenti". Scelte solo
// sul dispositivo; la card compare solo con la mascotte accesa.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_tips_store.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class AppearanceHikariTips extends StatefulWidget {
  const AppearanceHikariTips({super.key});

  @override
  State<AppearanceHikariTips> createState() => _AppearanceHikariTipsState();
}

class _AppearanceHikariTipsState extends State<AppearanceHikariTips> {
  bool _enabled = true;
  bool _reset = false;

  @override
  void initState() {
    super.initState();
    HikariTipsStore.enabled()
        .then((v) {
          if (mounted) setState(() => _enabled = v);
        })
        .catchError((_) {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (amaterasuImpostazioniUnicheEnabled)
          Padding(
            padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
            child: AmaterasuSettingsTile(
              key: const Key('appearance-hikari-tips'),
              icon: Icons.lightbulb_rounded,
              title: l10n.appearanceHikariTips,
              value: _enabled,
              onChanged: (v) {
                setState(() => _enabled = v);
                HikariTipsStore.setEnabled(v);
              },
            ),
          )
        else
          SwitchListTile(
            key: const Key('appearance-hikari-tips'),
            contentPadding: EdgeInsets.zero,
            activeThumbColor: AmaterasuColors.accentSettings,
            title: Text(
              l10n.appearanceHikariTips,
              style: const TextStyle(color: AmaterasuColors.textPrimary),
            ),
            value: _enabled,
            onChanged: (v) {
              setState(() => _enabled = v);
              HikariTipsStore.setEnabled(v);
            },
          ),
        AmaterasuButton.secondary(
          key: const Key('appearance-hikari-reset'),
          label: _reset
              ? l10n.appearanceHikariTipsResetDone
              : l10n.appearanceHikariTipsReset,
          onPressed: _reset
              ? null
              : () async {
                  await HikariTipsStore.resetAll();
                  if (mounted) setState(() => _reset = true);
                },
        ),
      ],
    );
  }
}
