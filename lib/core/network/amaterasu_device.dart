// Spazio occupato dal sito sul dispositivo e ricarica della pagina (blocco
// F, Dati offline): sul web da web/amaterasu_online.js, altrove niente.

export 'amaterasu_device_stub.dart'
    if (dart.library.js_interop) 'amaterasu_device_web.dart';
