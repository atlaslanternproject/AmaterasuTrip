// Sito: legge il numero di build da version.json (scritto da flutter build
// web) con un parametro sempre diverso, così non arriva una copia vecchia.
// Usa fetch del browser (dart:js_interop, nessuna libreria nuova). Se
// qualcosa va storto restituisce null: nessun avviso, nessun errore.

import 'dart:convert';
import 'dart:js_interop';

@JS('fetch')
external JSPromise<_Response> _fetch(JSString url);

@JS('location.reload')
external void _reload();

extension type _Response._(JSObject _) implements JSObject {
  external bool get ok;
  external JSPromise<JSString> text();
}

/// Build published on the site, or null when unknown.
Future<int?> fetchDeployedBuild() async {
  try {
    final url = 'version.json?t=${DateTime.now().millisecondsSinceEpoch}';
    final response = await _fetch(url.toJS).toDart;
    if (!response.ok) return null;
    final json = jsonDecode((await response.text().toDart).toDart);
    if (json is! Map) return null;
    return int.tryParse('${json['build_number']}');
  } catch (_) {
    return null;
  }
}

/// Reloads the page.
void reloadPage() => _reload();
