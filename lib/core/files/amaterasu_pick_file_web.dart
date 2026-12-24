// Versione web: chiama amaterasuPickFile di web/amaterasu_files.js, che
// apre la scelta del file (foto o PDF, al massimo 20 MB) e ne legge i byte.

import 'dart:js_interop';

import 'amaterasu_picked_file.dart';

extension type _Picked._(JSObject _) implements JSObject {
  external JSString get name;
  external JSString get type;
  external JSUint8Array get bytes;
}

@JS('amaterasuPickFile')
external JSPromise<_Picked?> _pick(JSString accept, JSNumber maxBytes);

/// Picks a photo or PDF; null when cancelled or too big.
Future<AmaterasuPickedFile?> amaterasuPickFile() async {
  try {
    final picked = await _pick(
      'image/*,application/pdf,.pdf'.toJS,
      amaterasuPickMaxBytes.toJS,
    ).toDart;
    if (picked == null) return null;
    return AmaterasuPickedFile(
      name: picked.name.toDart,
      mimeType: picked.type.toDart,
      bytes: picked.bytes.toDart,
    );
  } catch (_) {
    return null;
  }
}
