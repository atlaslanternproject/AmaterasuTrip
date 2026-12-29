// Finestra "Info" di un elemento delle sezioni (1.85.0, Giro 5): una card
// semplice con le informazioni importanti, senza entrare in Modifica.
// Costruita dallo stesso TripSectionEntry della card (titolo, luogo, date,
// etichette, righe, link) con gli stessi pezzi; la foto solo al tocco.
// Blocco C: con amaterasuInfoSheetEnabled è la scheda TripSectionDetail, a
// pagina intera sul telefono e nel popup sugli schermi larghi.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_chip.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_carousel.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'trip_section_card_parts.dart';
import 'trip_section_detail.dart';
import 'trip_section_detail_page.dart';
import 'trip_section_entry.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

Future<void> showTripSectionInfo(
  BuildContext context, {
  required String keyPrefix,
  required TripSectionEntry entry,
  List<Widget> actions = const [],
}) {
  if (amaterasuInfoSheetEnabled) {
    final phone =
        AmaterasuLayout.formatOf(MediaQuery.sizeOf(context).width) ==
        AmaterasuFormat.phone;
    if (phone) {
      return openTripSectionDetail(
        context,
        keyPrefix: keyPrefix,
        entry: entry,
        actionsOf: (_) => actions,
      );
    }
    return showAmaterasuSheet<void>(
      context,
      mood: null,
      builder: (_) => SingleChildScrollView(
        padding: const EdgeInsets.all(AmaterasuSpacing.md),
        child: TripSectionDetail(
          keyPrefix: keyPrefix,
          entry: entry,
          actions: actions,
        ),
      ),
    );
  }
  return _oldInfo(
    context,
    keyPrefix: keyPrefix,
    entry: entry,
    actions: actions,
  );
}

Future<void> _oldInfo(
  BuildContext context, {
  required String keyPrefix,
  required TripSectionEntry entry,
  required List<Widget> actions,
}) => showAmaterasuSheet<void>(
  context,
  builder: (_) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AmaterasuSpacing.md,
      AmaterasuSpacing.sm,
      AmaterasuSpacing.md,
      AmaterasuSpacing.md,
    ),
    child: SingleChildScrollView(
      child: Column(
        key: Key('$keyPrefix-info-${entry.id}'),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (entry.photoPlaceId != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(AmaterasuRadius.md),
              child: AmaterasuPlacePhotoCarousel(
                placeId: entry.photoPlaceId,
                placeholderIcon: entry.icon,
                keyPrefix: '$keyPrefix-info',
                height: 140,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.legacy10),
          ],
          Row(
            children: [
              Icon(entry.icon, color: AmaterasuColors.accentBudget),
              const SizedBox(width: AmaterasuSpacing.legacy10),
              Expanded(
                child: Text(
                  entry.title,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.legacy18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (entry.subtitle != null)
            Padding(
              padding: const EdgeInsets.only(top: AmaterasuSpacing.xs),
              child: Text(
                entry.subtitle!,
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
            ),
          if (entry.highlight != null)
            Padding(
              padding: const EdgeInsets.only(top: AmaterasuSpacing.xs),
              child: Text(
                entry.highlight!,
                style: const TextStyle(
                  color: AmaterasuColors.accentGold,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          if (entry.chips.isNotEmpty) ...[
            const SizedBox(height: AmaterasuSpacing.sm),
            Wrap(spacing: 7, runSpacing: 7, children: entry.chips),
          ],
          for (final line in entry.lines) TripSectionCardLine(line, full: true),
          if (entry.links.isNotEmpty) ...[
            const SizedBox(height: AmaterasuSpacing.legacy10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final (label, url) in entry.links)
                  AmaterasuLinkChip(link: url, label: label),
              ],
            ),
          ],
          for (final a in actions) ...[
            const SizedBox(height: AmaterasuSpacing.sm2),
            a,
          ],
        ],
      ),
    ),
  ),
);
