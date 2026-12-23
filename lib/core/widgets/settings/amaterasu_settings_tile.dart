// L'unica card delle impostazioni (app e viaggio, giro 11, E1), nello stile
// approvato di "Dati e offline > Connessione": icona arancio nel quadrato,
// titolo crema, sottotitolo grigio. Varianti: freccia (onTap), interruttore
// (onChanged), solo testo, spenta (enabled false), pericolosa (rossa).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';

class AmaterasuSettingsTile extends StatelessWidget {
  const AmaterasuSettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.value,
    this.onChanged,
    this.enabled = true,
    this.danger = false,
    this.expanded = false,
    this.trailing,
    this.below,
  });

  final IconData icon;
  final String title;
  final String? subtitle;

  /// Freccia: the card opens something.
  final VoidCallback? onTap;

  /// Interruttore: [value] and [onChanged] together.
  final bool? value;
  final ValueChanged<bool>? onChanged;

  /// Spenta: grey and not touchable (say why in [subtitle]).
  final bool enabled;

  /// Pericolosa (elimina): red icon and title.
  final bool danger;

  /// The arrow points down while [below] is shown.
  final bool expanded;

  /// Another action on the right (e.g. "Elimina cache"), instead of the arrow.
  final Widget? trailing;

  /// Content shown inside the card, under the row (expanded cards).
  final Widget? below;

  static const _iconColor = AmaterasuColors.accentSettings;

  @override
  Widget build(BuildContext context) {
    final accent = !enabled
        ? AmaterasuColors.textMuted
        : danger
        ? AmaterasuColors.error
        : _iconColor;
    final toggle = value != null && onChanged != null;
    final tap = !enabled
        ? null
        : toggle
        ? () => onChanged!(!value!)
        : onTap;
    final row = Row(
      children: [
        AmaterasuIconBadge(icon: icon, color: accent, size: 40, iconSize: 20),
        const SizedBox(width: AmaterasuSpacing.legacy14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: !enabled
                      ? AmaterasuColors.textMuted
                      : danger
                      ? AmaterasuColors.error
                      : AmaterasuColors.textCream,
                  fontSize: AmaterasuTextSize.legacy15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (subtitle case final text? when text.isNotEmpty) ...[
                const SizedBox(height: AmaterasuSpacing.xs),
                Text(
                  text,
                  style: const TextStyle(
                    color: AmaterasuColors.textMuted,
                    fontSize: AmaterasuTextSize.label,
                    height: 1.25,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: AmaterasuSpacing.legacy10),
        if (toggle)
          Switch(
            value: value!,
            activeThumbColor: _iconColor,
            onChanged: enabled ? onChanged : null,
          )
        else if (trailing != null)
          trailing!
        else if (onTap != null)
          Icon(
            expanded
                ? Icons.keyboard_arrow_down_rounded
                : Icons.chevron_right_rounded,
            color: enabled
                ? AmaterasuColors.textWarm
                : AmaterasuColors.textMuted,
            size: 24,
          ),
      ],
    );
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: tap,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
        child: Ink(
          decoration: BoxDecoration(
            color: AmaterasuColors.surface,
            borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
            border: Border.all(color: AmaterasuColors.borderWarm),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.legacy14,
              vertical: AmaterasuSpacing.legacy11,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ConstrainedBox(
                  // Same height for every card, with or without the switch.
                  constraints: const BoxConstraints(minHeight: 48),
                  child: row,
                ),
                if (below case final content?)
                  Padding(
                    padding: const EdgeInsets.only(top: AmaterasuSpacing.sm2),
                    child: content,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
