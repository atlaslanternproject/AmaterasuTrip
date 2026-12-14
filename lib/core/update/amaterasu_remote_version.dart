// Versione pubblicata sul sito: sul web legge version.json dal nostro
// Hosting, altrove non fa nulla. Nessun servizio esterno: è un file del
// nostro sito (costi: docs/audit/COSTI.md).

export 'amaterasu_remote_version_stub.dart'
    if (dart.library.js_interop) 'amaterasu_remote_version_web.dart';
