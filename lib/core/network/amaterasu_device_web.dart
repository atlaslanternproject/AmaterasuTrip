// Versione web: chiede al browser quanto spazio usa il sito e ricarica la
// pagina (web/amaterasu_online.js). Se qualcosa manca, niente errori.

import 'dart:js_interop';

@JS('amaterasuStorageUsed')
external JSPromise<JSNumber> _used();

@JS('amaterasuReload')
external void _reload();

/// Bytes used by the site on this device, null when unknown.
Future<int?> amaterasuStorageUsed() async {
  try {
    final n = (await _used().toDart).toDartDouble;
    return n < 0 ? null : n.round();
  } catch (_) {
    return null;
  }
}

void amaterasuReloadPage() {
  try {
    _reload();
  } catch (_) {}
}
