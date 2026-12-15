// "Cerca su Google Maps" del pannello Aggiungi (passo 6d): segna che il
// prossimo campo di ricerca dei luoghi che si apre prende subito il focus.
// Il segno vale una volta sola e si spegne appena letto.

bool _searchFirst = false;

/// Marks that the next place search field starts with the focus.
void amaterasuPlaceSearchFirst() => _searchFirst = true;

/// True once after [amaterasuPlaceSearchFirst]; then false again.
bool amaterasuTakePlaceSearchFirst() {
  final value = _searchFirst;
  _searchFirst = false;
  return value;
}
