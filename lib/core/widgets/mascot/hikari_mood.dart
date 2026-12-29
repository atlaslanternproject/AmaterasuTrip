// Espressioni della mascotte Hikari (nome stabile -> immagine) e l'UNICO
// posto con gli abbinamenti argomento -> espressione. Immagini generate con
// AI per conto del proprietario (Yato): da sostituire con immagini con
// diritti chiari prima della 2.0.0.

/// The 10 expressions; [asset] is `assets/mascot/hikari_<name>.webp`.
enum HikariMood {
  neutra,
  saluta,
  indica,
  pensa,
  confusa,
  seria,
  preoccupata,
  festeggia,
  pronta,
  sorpresa;

  String get asset => 'assets/mascot/hikari_$name.webp';
}

/// Topic -> expression. Change the pairs only here.
abstract final class HikariMoods {
  static const confirmDelete = HikariMood.seria;
  static const networkError = HikariMood.preoccupata;
  static const emptySection = HikariMood.indica;
  static const emptySearch = HikariMood.confusa;
  static const whatsNew = HikariMood.saluta;
  static const guide = HikariMood.indica;
  static const tip = HikariMood.pensa;
  static const celebrate = HikariMood.festeggia;

  /// Short messages (step 6q): happy, the closest is "festeggia".
  static const toast = HikariMood.festeggia;

  /// Giro 20 (punto 30): a message that is not a success (an error, a
  /// warning) never has Hikari celebrating.
  static const toastInfo = HikariMood.neutra;
  static const toastWarning = HikariMood.preoccupata;
  static const countdown = HikariMood.pronta;
  static const deadlineSoon = HikariMood.sorpresa;

  /// Crea username: Hikari si presenta.
  static const welcome = HikariMood.saluta;

  /// Finestre dei moduli approvati (giro 2, blocco D): un modulo da
  /// compilare, una scelta da fare.
  static const form = HikariMood.neutra;
  static const choice = HikariMood.pensa;
}
