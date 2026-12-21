// Nome mostrato a schermo (nato nelle scadenze del sesto giro, dal settimo
// giro per gli hotel ovunque): un nome tutto in MAIUSCOLO, copiato da una
// conferma (es. "HOTEL NIKKO HIMEJI"), si legge con le iniziali maiuscole.
// Solo come si mostra (le sigle di 2 lettere come "JR" restano): il dato no.

String amaterasuDisplayName(String name, {required bool soften}) {
  final hasLower = name.toUpperCase() != name.toLowerCase();
  if (!soften || !hasLower || name != name.toUpperCase()) return name;
  return name
      .split(' ')
      .map((w) => w.length <= 2 ? w : w[0] + w.substring(1).toLowerCase())
      .join(' ');
}
