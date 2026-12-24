// Un file scelto dal dispositivo: nome, tipo e contenuto. Resta solo in
// memoria e va direttamente al Drive dell'utente (mai su Firebase).

import 'dart:typed_data';

class AmaterasuPickedFile {
  const AmaterasuPickedFile({
    required this.name,
    required this.mimeType,
    required this.bytes,
  });

  final String name;
  final String mimeType;
  final Uint8List bytes;

  /// Extension with the dot (".jpg"), or '' when the name has none.
  String get extension {
    final dot = name.lastIndexOf('.');
    if (dot <= 0 || dot == name.length - 1) return '';
    return name.substring(dot).toLowerCase();
  }
}

/// Largest file accepted (20 MB).
const int amaterasuPickMaxBytes = 20 * 1024 * 1024;
