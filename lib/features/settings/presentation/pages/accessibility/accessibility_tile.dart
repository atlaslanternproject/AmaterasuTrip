// Interruttore di Accessibilità con l'unica card delle impostazioni
// (giro 11, E1): icona arancio nel quadrato, titolo, sottotitolo e
// interruttore, uguale alle altre pagine. Una card per voce.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';

const _icons = <String, IconData>{
  'dyslexia': Icons.font_download_rounded,
  'spacing': Icons.format_line_spacing_rounded,
  'bold': Icons.format_bold_rounded,
  'motion': Icons.motion_photos_off_rounded,
  'toasts': Icons.timer_rounded,
};

Widget accessibilityTile(
  String key,
  String title,
  String? subtitle,
  bool value,
  ValueChanged<bool> onChanged,
) => Padding(
  padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
  child: AmaterasuSettingsTile(
    key: Key('access-$key'),
    icon: _icons[key] ?? Icons.accessibility_new_rounded,
    title: title,
    subtitle: subtitle,
    value: value,
    onChanged: onChanged,
  ),
);
