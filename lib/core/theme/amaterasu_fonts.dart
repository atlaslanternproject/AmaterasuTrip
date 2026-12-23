// Font dei titoli (passo 6a del 15/12/2026): con amaterasuSerifTitlesEnabled
// titoli di pagina e nomi nelle card usano Noto Serif Bold, incluso
// nell'app (assets/fonts, licenza SIL OFL 1.1), mai scaricato dalla rete.
// Spento: il font di oggi (null) e il 'serif' generico della copertina.

import '../config/amaterasu_flags.dart';

abstract final class AmaterasuFonts {
  /// Page titles and names in the cards.
  static const String? title = amaterasuSerifTitlesEnabled ? 'NotoSerif' : null;

  /// Name of the trip on the cover of the trip home.
  static const String cover = amaterasuSerifTitlesEnabled
      ? 'NotoSerif'
      : 'serif';
}
