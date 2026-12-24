// Riga della vista "Elenco" (giro 11, D2), uguale in tutte le sezioni:
// segno a sinistra (icona o voto), nome, data o zona · stato, freccia ›.
// Niente foto né pulsanti: la riga si tocca tutta e apre la scheda.
// Lo stato non si taglia mai (giro 14).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_section_quick_button.dart';

class TripSectionListRow extends StatelessWidget {
  const TripSectionListRow({
    super.key,
    required this.keyPrefix,
    required this.id,
    required this.leading,
    required this.title,
    this.subtitle,
    this.status,
    this.inactive = false,
    this.onOpen,
  });

  final String keyPrefix;
  final String id;
  final Widget leading;
  final String title;

  /// Date or area, e.g. "14 apr" or "Shinjuku".
  final String? subtitle;

  /// Short colored status, e.g. ("Prenotato", green).
  final (String, Color)? status;
  final bool inactive;

  /// Opens the sheet; null when a panel beside the list shows it.
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    // Giro 14 (punto 21): the status is always whole; when there is no
    // room the date or area gets shorter, never the status.
    const small = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    final hasSubtitle = (subtitle ?? '').isNotEmpty;
    final line = Row(
      children: [
        if (hasSubtitle)
          Flexible(
            child: Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: small,
            ),
          ),
        if (status case (final label, final color))
          Text(
            hasSubtitle ? ' · $label' : label,
            maxLines: 1,
            style: small.copyWith(color: color, fontWeight: FontWeight.w700),
          ),
      ],
    );
    final row = AmaterasuCardSurface(
      key: Key('$keyPrefix-listrow-$id'),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.xs,
        AmaterasuSpacing.sm,
      ),
      inner: true,
      today: const AmaterasuCardLook(
        color: AmaterasuColors.surfaceRaised,
        radius: AmaterasuRadius.md,
        border: AmaterasuColors.borderWarm,
      ),
      child: Row(
        children: [
          leading,
          const SizedBox(width: AmaterasuSpacing.sm2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  amaterasuShownName(title),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: inactive
                        ? AmaterasuColors.textMuted
                        : AmaterasuColors.textCream,
                    fontWeight: FontWeight.w700,
                    decoration: inactive ? TextDecoration.lineThrough : null,
                  ),
                ),
                if ((subtitle ?? '').isNotEmpty || status != null) line,
              ],
            ),
          ),
          if (onOpen != null)
            TripSectionQuickButton(
              key: Key('$keyPrefix-quick-detail-$id'),
              icon: Icons.chevron_right_rounded,
              tooltip: AppLocalizations.of(context)!.sectionsInfo,
              onPressed: onOpen!,
            ),
        ],
      ),
    );
    final open = onOpen;
    if (open == null) return row;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: open,
      child: row,
    );
  }
}
