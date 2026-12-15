// Posizione del dispositivo per "Vicino a me" (tavola DuranteMappa): la
// chiede il browser solo dopo un tocco dell'utente, nessun servizio
// esterno, nessun salvataggio. Fuori dal web (test) risponde null.

import 'amaterasu_device_position_stub.dart'
    if (dart.library.js_interop) 'amaterasu_device_position_web.dart'
    as impl;

/// (latitude, longitude) of the device, or null if refused or unavailable.
Future<(double, double)?> amaterasuDevicePosition() => impl.devicePosition();
