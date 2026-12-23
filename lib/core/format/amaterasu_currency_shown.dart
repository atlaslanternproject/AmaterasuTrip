// Valuta come si mostra (nono giro, blocco F): il codice in maiuscolo e il
// nome come è salvato, "EUR · euro" (prima tutto maiuscolo, "EUR · EURO").

String amaterasuCurrencyShown(String label) {
  final i = label.indexOf(' · ');
  return i < 0
      ? label.toUpperCase()
      : label.substring(0, i).toUpperCase() + label.substring(i);
}
