// "Cerca su Google Maps" del pannello Aggiungi (passo 6d): segna che il
// prossimo campo di ricerca dei luoghi che si apre prende subito il focus,
// con un testo già scritto se arriva da "Incolla un link" (blocco D).
// Il segno vale una volta sola e si spegne appena letto.

bool _searchFirst = false;
String? _query;

/// Marks that the next place search field starts with the focus.
void amaterasuPlaceSearchFirst({String? query}) {
  _searchFirst = true;
  _query = query;
}

/// True once after [amaterasuPlaceSearchFirst]; then false again.
bool amaterasuTakePlaceSearchFirst() {
  final value = _searchFirst;
  _searchFirst = false;
  return value;
}

/// The text to start the search with (once), or empty.
String amaterasuTakePlaceSearchQuery() {
  final value = _query ?? '';
  _query = null;
  return value;
}
