// Una sola regola per "comprato" (nono giro G8, poi giro 11 A1). Dal giro
// 11 comprato è SOLO il campo bought salvato: una spesa collegata può
// essere anche solo prevista. La usano card, pulsante, contatore, filtro e
// checklist di ritorno, così non si contraddicono più.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'trip_shopping_item.dart';

/// True when [i] reads as bought on screen.
bool tripShoppingBoughtShown(TripShoppingItem i) =>
    i.bought ||
    (!amaterasuDatiScorrimentoEnabled &&
        amaterasuShoppingV2Enabled &&
        i.expenseId != null);

/// True when "Comprato" cannot be taken back from the card. Giro 11: never
/// (the button always works, the linked expense stays a line of its own).
bool tripShoppingBoughtLocked(TripShoppingItem i) =>
    !amaterasuDatiScorrimentoEnabled &&
    amaterasuDatiGiustiEnabled &&
    amaterasuShoppingV2Enabled &&
    i.expenseId != null;
