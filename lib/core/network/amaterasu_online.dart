// Rete del dispositivo (decisione 11): sul web dagli eventi del browser,
// altrove sempre "in rete". Nessuna chiamata esterna.

export 'amaterasu_online_stub.dart'
    if (dart.library.js_interop) 'amaterasu_online_web.dart';
