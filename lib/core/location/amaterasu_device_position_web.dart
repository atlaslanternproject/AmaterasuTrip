// Posizione del dispositivo sul web: navigator.geolocation del browser,
// che chiede il permesso all'utente; null se rifiuta o dopo 15 secondi.

import 'dart:async';
import 'dart:js_interop';

@JS('navigator.geolocation')
external _Geolocation? get _geolocation;

extension type _Geolocation._(JSObject _) implements JSObject {
  external void getCurrentPosition(JSFunction success, JSFunction error);
}

extension type _Position._(JSObject _) implements JSObject {
  external _Coordinates get coords;
}

extension type _Coordinates._(JSObject _) implements JSObject {
  external double get latitude;
  external double get longitude;
}

Future<(double, double)?> devicePosition() {
  final geo = _geolocation;
  if (geo == null) return Future.value(null);
  final done = Completer<(double, double)?>();
  geo.getCurrentPosition(
    ((_Position p) {
      if (!done.isCompleted) {
        done.complete((p.coords.latitude, p.coords.longitude));
      }
    }).toJS,
    ((JSAny? _) {
      if (!done.isCompleted) done.complete(null);
    }).toJS,
  );
  return done.future.timeout(
    const Duration(seconds: 15),
    onTimeout: () => null,
  );
}
