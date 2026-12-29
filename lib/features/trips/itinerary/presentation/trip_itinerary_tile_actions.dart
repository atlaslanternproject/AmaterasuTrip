// Giro 20 (punto 4): i pulsanti a destra di una voce dell'Itinerario
// (frecce, Info, Modifica, cestino) e la regola dello spazio: il titolo ha
// sempre almeno tripItineraryTitleMin punti; sotto, "Modifica" diventa solo
// matita e, se non basta, i pulsanti vanno sotto il titolo.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_edit_button.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_detail.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The narrowest a title may be before the buttons give way.
const double tripItineraryTitleMin = 140;

/// How the buttons of an item fit next to its title.
enum TripItineraryTileFit { wide, compact, below }

/// [width]: the whole row; [fixed]: thumbnail and spaces; [buttons]: how
/// many 48-point buttons (arrows column, info, delete) besides Modifica.
TripItineraryTileFit tripItineraryTileFit(
  double width, {
  required double fixed,
  required int buttons,
}) {
  const icon = 48.0, word = 116.0;
  final rest = width - fixed - buttons * icon;
  if (rest - word >= tripItineraryTitleMin) return TripItineraryTileFit.wide;
  if (rest - icon >= tripItineraryTitleMin) {
    return TripItineraryTileFit.compact;
  }
  return TripItineraryTileFit.below;
}

class TripItineraryTileActions extends StatelessWidget {
  const TripItineraryTileActions({
    super.key,
    required this.id,
    required this.compact,
    this.onEdit,
    this.onUp,
    this.onDown,
    this.onInfo,
    this.onDelete,
  });

  final String id;
  final bool compact;
  final VoidCallback? onEdit;
  final VoidCallback? onUp, onDown, onInfo, onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (onUp != null || onDown != null)
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (key, icon, tap, tip) in [
                (
                  'up',
                  Icons.keyboard_arrow_up_rounded,
                  onUp,
                  l10n.itineraryMoveUp,
                ),
                (
                  'down',
                  Icons.keyboard_arrow_down_rounded,
                  onDown,
                  l10n.itineraryMoveDown,
                ),
              ])
                IconButton(
                  key: Key('itinerary-$key-$id'),
                  tooltip: tip,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(icon),
                  color: AmaterasuColors.textSecondary,
                  onPressed: tap,
                ),
            ],
          ),
        if (onInfo != null)
          IconButton(
            key: Key('itinerary-info-$id'),
            tooltip: l10n.sectionsInfo,
            color: AmaterasuColors.textSecondary,
            icon: Icon(tripSectionDetailIcon),
            onPressed: onInfo,
          ),
        if (onEdit case final edit?)
          AmaterasuEditButton(
            key: Key('itinerary-edit-$id'),
            compact: compact,
            onPressed: edit,
          ),
        if (onDelete != null)
          IconButton(
            key: Key('itinerary-delete-$id'),
            tooltip: l10n.itineraryDelete,
            color: AmaterasuColors.accentErrorSoft,
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: onDelete,
          ),
      ],
    );
  }
}
