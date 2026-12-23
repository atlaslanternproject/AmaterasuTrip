// Card grande di un elemento di una sezione, nello stile delle card degli
// alloggi e della bucket list: foto Google facoltativa, icona, titolo,
// sottotitolo, date evidenziate, etichette, dettagli, link e azioni.
// Ottavo giro, blocco F: con [summary] (pannello a destra sul computer) solo
// nome, date, stato e una riga; il resto lo aggiunge il pannello.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'trip_section_card_pills.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_chip.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_carousel.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_edit_button.dart';
import 'trip_section_card_parts.dart';
import 'trip_section_entry.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';

class TripSectionCard extends StatelessWidget {
  const TripSectionCard({
    super.key,
    required this.keyPrefix,
    required this.entry,
    required this.actions,
    this.footer,
    this.launch,
    this.onEdit,
    this.summary = false,
  });

  /// Only name, dates, status and one line: the panel adds the rest.
  final bool summary;

  final String keyPrefix;
  final TripSectionEntry entry;

  /// Map, contact, edit and delete (TripSectionQuickActions).
  final Widget actions;

  /// Linked expense or other content at the bottom.
  final Widget? footer;
  final AmaterasuLaunch? launch;

  /// Pencil at the top of the card.
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final muted = entry.inactive;
    return AmaterasuCardSurface(
      key: Key('$keyPrefix-card-${entry.id}'),
      padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
      photo: true,
      today: const AmaterasuCardLook(
        color: AmaterasuColors.surfaceSheet,
        radius: AmaterasuRadius.lg2,
        border: AmaterasuColors.borderAccent,
        borderWidth: 1.6,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide =
              constraints.maxWidth >= AmaterasuLayout.cardSideBySideFrom;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (entry.photoPlaceId != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
                  child: Opacity(
                    opacity: muted ? 0.5 : 1,
                    child: AmaterasuPlacePhotoCarousel(
                      placeId: entry.photoPlaceId,
                      placeholderIcon: entry.icon,
                      keyPrefix: keyPrefix,
                      height: wide ? 200 : 150,
                      // Nono giro, blocco C: the panel shows the photo.
                      controls: !(summary && amaterasuPannelliMappaEnabled),
                    ),
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.legacy14),
              ],
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TripSectionCardBadge(icon: entry.icon),
                  const SizedBox(width: AmaterasuSpacing.legacy10),
                  Expanded(
                    child: _Titles(entry: entry, wide: wide, summary: summary),
                  ),
                  if (onEdit != null && !summary)
                    AmaterasuEditButton(
                      key: Key('$keyPrefix-edit-${entry.id}'),
                      onPressed: onEdit,
                    ),
                ],
              ),
              if (entry.chips.isNotEmpty) ...[
                const SizedBox(height: AmaterasuSpacing.legacy10),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: summary
                      ? entry.chips.take(1).toList()
                      : entry.chips,
                ),
              ],
              if (!summary) ...[
                // Short lines as pills (step 6f, behind a switch).
                if (amaterasuCardPillsEnabled)
                  ...tripSectionPillsAndLines(entry.lines)
                else
                  for (final line in entry.lines) TripSectionCardLine(line),
                if (entry.links.isNotEmpty) ...[
                  const SizedBox(height: AmaterasuSpacing.legacy10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final (label, url) in entry.links)
                        AmaterasuLinkChip(
                          link: url,
                          label: label,
                          launch: launch,
                        ),
                    ],
                  ),
                ],
                ?footer,
                Align(alignment: Alignment.centerRight, child: actions),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Titles extends StatelessWidget {
  const _Titles({
    required this.entry,
    required this.wide,
    this.summary = false,
  });

  final TripSectionEntry entry;
  final bool wide;
  final bool summary;

  @override
  Widget build(BuildContext context) {
    final muted = entry.inactive;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          amaterasuShownName(entry.title),
          maxLines: amaterasuCardStretteEnabled ? 2 : null,
          overflow: amaterasuCardStretteEnabled ? TextOverflow.ellipsis : null,
          style: TextStyle(
            color: muted
                ? AmaterasuColors.textMuted
                : AmaterasuColors.textCream,
            fontSize: wide ? 20 : 18,
            fontFamily: AmaterasuFonts.title,
            fontWeight: FontWeight.w700,
            height: 1.15,
            decoration: muted ? TextDecoration.lineThrough : null,
          ),
        ),
        // Nono giro, blocco C: the address is in the panel.
        if (entry.subtitle case final subtitle?
            when !(summary && amaterasuPannelliMappaEnabled)) ...[
          const SizedBox(height: AmaterasuSpacing.xs),
          Text(
            subtitle,
            maxLines: summary ? 1 : (amaterasuCardStretteEnabled ? 2 : null),
            overflow: summary || amaterasuCardStretteEnabled
                ? TextOverflow.ellipsis
                : null,
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.bodySmall,
            ),
          ),
        ],
        if (entry.highlight case final highlight?) ...[
          const SizedBox(height: AmaterasuSpacing.xs),
          Text(
            highlight,
            maxLines: amaterasuCardStretteEnabled ? 2 : null,
            overflow: amaterasuCardStretteEnabled
                ? TextOverflow.ellipsis
                : null,
            style: const TextStyle(
              color: AmaterasuColors.accentGold,
              fontSize: AmaterasuTextSize.bodySmall,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }
}
