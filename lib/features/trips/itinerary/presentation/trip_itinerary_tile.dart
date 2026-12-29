// Voce compatta dell'Itinerario: miniatura quadrata (icona della sezione,
// le foto arriveranno con i dati veri), titolo, ora, zona, chip di stato;
// matita e cestino (doppia conferma). "Previsto / fatto": la proposta è
// barrata e sotto c'è cosa si è fatto davvero.

import 'package:amaterasutrip/features/trips/presentation/widgets/trip_can_gate.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import 'trip_itinerary_thumb.dart';
import 'trip_itinerary_tile_actions.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';

export 'trip_itinerary_thumb.dart';

/// Title of an item as shown: "Partenza da Venezia" for a transport part.
String tripItineraryTitle(AppLocalizations l10n, TripItineraryItem i) {
  final name = amaterasuShownName(i.title);
  return switch (i.part) {
    TripItineraryPart.departure => l10n.itineraryPartDeparture(name),
    TripItineraryPart.stop =>
      amaterasuParoleItinerarioEnabled
          ? l10n.itineraryPartStopG(name)
          : l10n.itineraryPartStop(name),
    TripItineraryPart.arrival => l10n.itineraryPartArrival(name),
    TripItineraryPart.checkIn => l10n.itineraryPartCheckIn(name),
    TripItineraryPart.checkOut => l10n.itineraryPartCheckOut(name),
    null => name,
  };
}

class TripItineraryTile extends StatelessWidget {
  const TripItineraryTile({
    super.key,
    required this.item,
    required this.onEdit,
    required this.onDelete,
    this.number,
    this.onUp,
    this.onDown,
    this.onInfo,
  });

  final TripItineraryItem item;
  final VoidCallback onEdit;

  /// Place in the order of the day (1, 2, 3...), also on the map pin.
  final int? number;

  /// Quick reorder of an item without time (null: no arrow).
  final VoidCallback? onUp, onDown;

  /// "Info" (1.85.0): the important data, without the editor.
  final VoidCallback? onInfo;

  /// Null when the user may not delete (only author or owner).
  final VoidCallback? onDelete;

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await confirmAmaterasuAction(
      context,
      title: l10n.itineraryDeleteTitle,
      body: item.part == null
          ? l10n.itineraryDeleteBody(item.title)
          : l10n.itineraryDeleteLegsBody,
      confirmLabel: l10n.itineraryDelete,
      destructive: true,
      icon: Icons.delete_outline_rounded,
      keyPrefix: 'itinerary-delete',
    );
    if (ok) onDelete?.call();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final i = item;
    final changed = i.actual != null;
    final meta = [
      if (i.time != null) AmaterasuDates.time(context, i.time!),
      // Nono giro, blocco G: no "Senza zona" when there is no zone.
      if (i.zone != null || !amaterasuParoleItinerarioEnabled)
        i.zone ?? l10n.itineraryNoZone,
      if (i.endDay != null)
        l10n.itineraryUntil(AmaterasuDates.day(context, i.endDay!)),
      // P23: the section name never breaks in two lines.
      amaterasuPiccoliEnabled
          ? tripItinerarySectionLabel(l10n, i).replaceAll(' ', '\u00A0')
          : tripItinerarySectionLabel(l10n, i),
    ].join(' · ');
    final title = tripItineraryTitle(l10n, i);
    return Container(
      key: Key('itinerary-item-${i.id}'),
      margin: const EdgeInsets.only(bottom: AmaterasuSpacing.cardGap),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.legacy10,
        AmaterasuSpacing.legacy10,
        AmaterasuSpacing.legacy2,
        AmaterasuSpacing.legacy10,
      ),
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceWarm,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        border: Border.all(color: AmaterasuColors.borderWarm),
      ),
      // Giro 20 (punto 4): the title keeps its room; the buttons give way.
      child: LayoutBuilder(
        builder: (context, box) {
          final fit = tripItineraryTileFit(
            box.maxWidth,
            fixed: 76,
            buttons: [
              onUp != null || onDown != null,
              onInfo != null,
              onDelete != null,
            ].where((b) => b).length,
          );
          // Giro 20 (punto 52): Solo lettura sees only "Info".
          final actions = TripCanBuilder(
            tripId: i.tripId,
            action: TripAction.addEdit,
            builder: (context, can) => TripItineraryTileActions(
              id: i.id,
              compact: fit != TripItineraryTileFit.wide,
              onEdit: can ? onEdit : null,
              onUp: can ? onUp : null,
              onDown: can ? onDown : null,
              onInfo: onInfo,
              onDelete: onDelete == null || !can
                  ? null
                  : () => _confirmDelete(context),
            ),
          );
          final row = Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  TripItineraryThumb(icon: tripItineraryIcon(i)),
                  if (number != null)
                    Positioned(
                      left: -6,
                      top: -6,
                      child: Container(
                        key: Key('itinerary-number-${i.id}'),
                        padding: const EdgeInsets.symmetric(
                          horizontal: AmaterasuSpacing.legacy6,
                        ),
                        decoration: BoxDecoration(
                          color: AmaterasuColors.accentBudget,
                          borderRadius: BorderRadius.circular(
                            AmaterasuRadius.legacy10,
                          ),
                        ),
                        child: Text(
                          '$number',
                          style: const TextStyle(
                            color: AmaterasuColors.textPrimary,
                            fontSize: AmaterasuTextSize.label,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: AmaterasuSpacing.sm2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: changed
                            ? AmaterasuColors.textMuted
                            : AmaterasuColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        decoration: changed ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    if (changed)
                      Text(
                        l10n.itineraryActual(i.actual!),
                        key: Key('itinerary-actual-${i.id}'),
                        style: const TextStyle(
                          color: AmaterasuColors.accentGold,
                        ),
                      ),
                    Text(
                      meta,
                      style: const TextStyle(
                        color: AmaterasuColors.textMuted,
                        fontSize: AmaterasuTextSize.label,
                      ),
                    ),
                    if (i.status != null)
                      Padding(
                        padding: const EdgeInsets.only(
                          top: AmaterasuSpacing.xs,
                        ),
                        child: TripSectionChip(
                          label: TripSectionLabels.status(i.status!, l10n),
                          color: TripSectionLabels.statusColor(i.status!),
                        ),
                      ),
                  ],
                ),
              ),
              if (fit != TripItineraryTileFit.below) actions,
            ],
          );
          if (fit != TripItineraryTileFit.below) return row;
          // Very narrow: the buttons under the whole item.
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [row, actions],
          );
        },
      ),
    );
  }
}
