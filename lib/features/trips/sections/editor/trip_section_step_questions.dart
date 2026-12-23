// Giro 11, blocco M (tavola NuovoFasi): i titoli dei passi di "Nuovo …"
// scritti come domande ("Hai già prenotato?"). Un titolo senza domanda
// (per esempio dei moduli approvati) resta com'è.

import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The question shown for the block [title], or [title] itself.
String tripSectionStepQuestion(AppLocalizations l10n, String title) {
  final pairs = <(String, String)>[
    (l10n.itineraryBlockWhat, l10n.itineraryBlockWhatQ),
    (l10n.itineraryBlockWhen, l10n.itineraryBlockWhenQ),
    (l10n.itineraryBlockWhere, l10n.itineraryBlockWhereQ),
    (l10n.sectionsBlockCost, l10n.sectionsBlockCostQ),
    (l10n.sectionsBlockStatus, l10n.sectionsBlockStatusQ),
    (l10n.transportBlockType, l10n.transportBlockTypeQ),
    (l10n.transportBlockRoute, l10n.transportBlockRouteQ),
    (l10n.transportBlockTimes, l10n.transportBlockTimesQ),
    (l10n.transportBlockService, l10n.transportBlockServiceQ),
    (l10n.transportBlockBooking, l10n.transportBlockBookingQ),
    (l10n.reservationBlockMain, l10n.reservationBlockMainQ),
    (l10n.reservationBlockWhenWhere, l10n.reservationBlockWhenWhereQ),
    (l10n.reservationBlockBooking, l10n.reservationBlockBookingQ),
    (l10n.restaurantBlockPlace, l10n.restaurantBlockPlaceQ),
    (l10n.restaurantBlockKind, l10n.restaurantBlockKindQ),
    (l10n.restaurantBlockReservation, l10n.restaurantBlockReservationQ),
    (l10n.savedPlaceBlockPlace, l10n.savedPlaceBlockPlaceQ),
    (l10n.savedPlaceBlockCategory, l10n.savedPlaceBlockCategoryQ),
    (l10n.savedPlaceBlockVisit, l10n.savedPlaceBlockVisitQ),
    (l10n.shoppingBlockItem, l10n.shoppingBlockItemQ),
    (l10n.packingBlockItem, l10n.packingBlockItemQ),
    (l10n.memoryBlockKind, l10n.memoryBlockKindQ),
    (l10n.noteBlockText, l10n.noteBlockTextQ),
    (l10n.checklistBlockList, l10n.checklistBlockListQ),
  ];
  for (final (block, question) in pairs) {
    if (block == title) return question;
  }
  return title;
}
