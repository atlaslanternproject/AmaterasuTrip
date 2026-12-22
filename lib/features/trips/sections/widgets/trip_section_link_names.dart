// Nomi dei link nelle card (decimo giro, punto 3): solo il sito,
// "amazon.it", mai codici come "ref=ox_sc...". Più link dello stesso sito
// si distinguono con le parole del nome della pagina ("amazon.it ·
// moleskine taccuino classico") o, se mancano, con "secondo link".

/// "amazon.it" from "www.amazon.it".
String tripSectionLinkSite(String label) =>
    label.startsWith('www.') ? label.substring(4) : label;

/// Readable words of a page, from the first piece of the address made of
/// at least two words ("Moleskine-Taccuino-Classico"); null when the
/// address has only codes.
String? tripSectionLinkWords(String url) {
  final uri = Uri.tryParse(url.trim());
  final word = RegExp(r'^[A-Za-zÀ-ÿ]{3,}$');
  for (final piece in uri?.pathSegments ?? const <String>[]) {
    if (piece.contains('=')) continue;
    final parts = piece.split(RegExp(r'[-_+]'));
    final words = parts.where(word.hasMatch).toList();
    if (words.length >= 2 && words.length * 2 >= parts.length) {
      final text = words.take(4).join(' ').toLowerCase();
      return text.length > 32 ? '${text.substring(0, 32)}…' : text;
    }
  }
  return null;
}

/// Labels for (label, url) links without repeated addresses: the site
/// alone, or the site and clear words when the same site comes back.
/// [nth] names the n-th link of a site ("secondo link").
List<(String, String)> tripSectionClearLinks(
  List<(String, String)> links,
  String Function(int n) nth,
) {
  final count = <String, int>{};
  for (final (label, _) in links) {
    final site = tripSectionLinkSite(label);
    count[site] = (count[site] ?? 0) + 1;
  }
  final seen = <String, int>{};
  final used = <String>{};
  return [
    for (final (label, url) in links)
      () {
        final site = tripSectionLinkSite(label);
        if (count[site] == 1) return (site, url);
        final n = seen[site] = (seen[site] ?? 0) + 1;
        final words = tripSectionLinkWords(url);
        final name = words != null && used.add('$site $words')
            ? '$site · $words'
            : '$site · ${nth(n)}';
        return (name, url);
      }(),
  ];
}
