// Scheda di un elemento (correzioni del 16/12, blocco C, "stile Duel
// Links"): immagine grande in alto, nome grande, riga con date ed
// etichette, il testo COMPLETO (tutte le righe, i link) e le azioni in
// fondo, una volta sola. La usano il pannello a destra sul computer e la
// pagina intera sul telefono. La foto Google resta al tocco (costi).

import 'package:flutter/material.dart';

export 'trip_section_detail_photo.dart' show tripSectionDetailImageHeight;

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_chip.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'trip_section_card_parts.dart';
import 'trip_section_detail_photo.dart';
import 'trip_section_detail_when.dart';
import 'trip_section_entry.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';

class TripSectionDetail extends StatelessWidget {
  const TripSectionDetail({
    super.key,
    required this.keyPrefix,
    required this.entry,
    this.extra,
    this.actions = const [],
    this.top,
    this.photoBox = true,
  });

  /// The box with the section icon when there is no photo.
  final bool photoBox;

  final String keyPrefix;
  final TripSectionEntry entry;

  /// Content of the section under the text (e.g. votes, the expense).
  final Widget? extra;

  /// Buttons at the bottom, shown once.
  final List<Widget> actions;

  /// Button in the top corner of the picture (e.g. Modifica).
  final Widget? top;

  @override
  Widget build(BuildContext context) {
    final sub = entry.subtitle;
    final when = entry.highlight;
    final corner = top;
    final more = extra;
    return Column(
      key: Key('$keyPrefix-detail-${entry.id}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Giro 20 (S49): no photo and no [photoBox], no empty box.
        if (entry.photoPlaceId != null || photoBox) ...[
          tripSectionDetailPhoto(entry, keyPrefix, corner),
          const SizedBox(height: AmaterasuSpacing.md),
        ],
        Text(
          amaterasuShownName(entry.title),
          style: TextStyle(
            color: AmaterasuColors.textPrimary,
            fontFamily: AmaterasuFonts.title,
            fontSize: AmaterasuTextSize.display,
            fontWeight: FontWeight.w700,
            decoration: entry.inactive ? TextDecoration.lineThrough : null,
          ),
        ),
        if (sub != null) ...[
          const SizedBox(height: AmaterasuSpacing.xs),
          Text(
            sub,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        ],
        if (amaterasuInfoPanelV2Enabled) ...[
          if (when != null)
            TripSectionDetailWhen(keyPrefix: keyPrefix, text: when),
          if (entry.chips.isNotEmpty) ...[
            const SizedBox(height: AmaterasuSpacing.sm),
            Wrap(
              key: Key('$keyPrefix-detail-stats'),
              spacing: AmaterasuSpacing.sm,
              runSpacing: AmaterasuSpacing.sm,
              children: entry.chips,
            ),
          ],
        ] else if (when != null || entry.chips.isNotEmpty) ...[
          const SizedBox(height: AmaterasuSpacing.sm2),
          Wrap(
            key: Key('$keyPrefix-detail-stats'),
            spacing: AmaterasuSpacing.sm,
            runSpacing: AmaterasuSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (when != null)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.schedule_rounded,
                      size: AmaterasuSpacing.md,
                      color: AmaterasuColors.accentGold,
                    ),
                    const SizedBox(width: AmaterasuSpacing.xs),
                    Text(
                      when,
                      style: const TextStyle(
                        color: AmaterasuColors.accentGold,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ...entry.chips,
            ],
          ),
        ],
        if (entry.lines.isNotEmpty) ...[
          const SizedBox(height: AmaterasuSpacing.sm2),
          const Divider(color: AmaterasuColors.borderWarm),
          for (final line in entry.lines) TripSectionCardLine(line, full: true),
        ],
        if (entry.links.isNotEmpty) ...[
          const SizedBox(height: AmaterasuSpacing.sm2),
          Wrap(
            spacing: AmaterasuSpacing.sm,
            runSpacing: AmaterasuSpacing.sm,
            children: [
              for (final (label, url)
                  in amaterasuRitocchiEnabled
                      ? tripSectionUniqueLinks(
                          entry.links,
                          nth: (n) => AppLocalizations.of(
                            context,
                          )!.sectionsLinkNthL('$n'),
                        )
                      : entry.links)
                AmaterasuLinkChip(link: url, label: label),
            ],
          ),
        ],
        if (more != null) ...[
          const SizedBox(height: AmaterasuSpacing.sm2),
          more,
        ],
        if (actions.isNotEmpty) ...[
          const SizedBox(height: AmaterasuSpacing.lg),
          Wrap(
            key: Key('$keyPrefix-detail-actions'),
            spacing: AmaterasuSpacing.sm,
            runSpacing: AmaterasuSpacing.sm,
            alignment: amaterasuInfoPanelV2Enabled
                ? WrapAlignment.start
                : WrapAlignment.end,
            children: actions,
          ),
        ],
      ],
    );
  }
}

/// Icon of the buttons that open the sheet: the arrow › (blocco C), the
/// circle (i) while the switch is off.
const IconData tripSectionDetailIcon = amaterasuInfoSheetEnabled
    ? Icons.chevron_right_rounded
    : Icons.info_outline_rounded;
