// "Incolla un link" del pannello Aggiungi (blocco D, tavola PopAggiungi):
// dal link di Google Maps o del sito del locale ricava solo un testo da
// cercare. Nessuna chiamata esterna: la ricerca parte al tocco su Cerca.

/// Il nome da cercare contenuto in [link], oppure null se non si capisce.
String? amaterasuPlaceQueryFromLink(String link) {
  final uri = Uri.tryParse(link.trim());
  if (uri == null || !uri.hasScheme || uri.host.isEmpty) return null;
  final host = uri.host.toLowerCase();
  if (host.contains('google.') || host.startsWith('maps.')) {
    final segments = uri.pathSegments;
    final place = segments.indexOf('place');
    if (place >= 0 && place + 1 < segments.length) {
      return _clean(segments[place + 1]);
    }
    final q = uri.queryParameters['q'] ?? uri.queryParameters['query'];
    if (q != null && q.trim().isNotEmpty) return _clean(q);
    // Link brevi (maps.app.goo.gl): servirebbe aprirli, quindi no.
    return null;
  }
  if (host == 'goo.gl' || host.endsWith('.goo.gl')) return null;
  // Sito del locale: il nome del dominio, senza www e senza estensione.
  final parts = host.split('.')..removeWhere((p) => p == 'www');
  if (parts.length < 2) return null;
  return _clean(parts[parts.length - 2]);
}

String? _clean(String raw) {
  final text = Uri.decodeComponent(
    raw.replaceAll('+', ' '),
  ).replaceAll(RegExp(r'[-_]+'), ' ').trim();
  if (text.length < 3 || RegExp(r'^[\d.,\s@-]+$').hasMatch(text)) return null;
  return text;
}
