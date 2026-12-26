// Riga della vista "Elenco" (giro 11, D2), uguale in tutte le sezioni:
// segno a sinistra (icona o voto), nome, data o zona · stato, freccia ›.
// Niente foto né pulsanti: la riga si tocca tutta e apre la scheda.
// Lo stato non si taglia mai (giro 14); la riga sotto tiene solo parti
// intere (giro 16, trip_section_list_line.dart).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_section_list_line.dart';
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
    final statusText = switch (status) {
      (final label, _) => hasSubtitle ? ' · $label' : label,
      null => null,
    };
    final statusStyle = small.copyWith(
      color: status?.$2,
      fontWeight: FontWeight.w700,
    );
    // Giro 16 (punto 8): whole parts only; what does not fit goes away
    // with its dot (never "Su… ·").
    final line = LayoutBuilder(
      builder: (context, box) {
        final scaler = MediaQuery.textScalerOf(context);
        // Measured with the real font of the page, as it is drawn.
        final base = DefaultTextStyle.of(context).style;
        var room = box.maxWidth;
        if (statusText != null) {
          final painter = TextPainter(
            text: TextSpan(text: statusText, style: base.merge(statusStyle)),
            textScaler: scaler,
            textDirection: TextDirection.ltr,
            maxLines: 1,
          )..layout();
          room -= painter.width;
          painter.dispose();
        }
        return Row(
          children: [
            if (hasSubtitle)
              Flexible(
                child: Text(
                  tripSectionFitLine(
                    subtitle!,
                    room,
                    base.merge(small),
                    scaler,
                  ),
                  key: Key('$keyPrefix-listrow-sub-$id'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: small,
                ),
              ),
            if (statusText != null)
              Text(statusText, maxLines: 1, style: statusStyle),
          ],
        );
      },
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
