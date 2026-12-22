// Nono giro, blocco A (G8): una sola regola per "comprato". Un acquisto è
// comprato se è segnato oppure se ha una spesa collegata (solo come si
// mostra: il dato salvato non cambia). La usano card, pulsante, contatore
// e filtro, così non si contraddicono più.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'trip_shopping_item.dart';

/// True when [i] reads as bought on screen.
bool tripShoppingBoughtShown(TripShoppingItem i) =>
    i.bought || (amaterasuShoppingV2Enabled && i.expenseId != null);

/// True when [i] is bought because of its expense: "Comprato" cannot be
/// taken back from the card (the expense says it was bought).
bool tripShoppingBoughtLocked(TripShoppingItem i) =>
    amaterasuDatiGiustiEnabled &&
    amaterasuShoppingV2Enabled &&
    i.expenseId != null;
