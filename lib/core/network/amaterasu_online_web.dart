// Versione web della rete: chiama web/amaterasu_online.js (navigator.onLine
// e gli eventi online / offline della finestra).

import 'dart:js_interop';

@JS('amaterasuIsOnline')
external JSBoolean _isOnline();

@JS('amaterasuOnOnlineChange')
external void _onChange(JSFunction callback);

bool amaterasuIsOnline() {
  try {
    return _isOnline().toDart;
  } catch (_) {
    return true;
  }
}

void amaterasuListenOnline(void Function(bool online) onChange) {
  try {
    _onChange(((JSBoolean on) => onChange(on.toDart)).toJS);
  } catch (_) {}
}
