// Copertina pronta come immagine: disegna la sfumatura scelta in un PNG
// 960x540 nel dispositivo, così passa dal caricamento di oggi (stessa
// cartella e stesse regole di Storage di una foto propria).

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:amaterasutrip/core/theme/amaterasu_cover_presets.dart';

const int _coverWidth = 960;
const int _coverHeight = 540;

Future<XFile> tripCoverPresetImage(AmaterasuCoverPreset preset) async {
  final recorder = ui.PictureRecorder();
  final rect = Rect.fromLTWH(
    0,
    0,
    _coverWidth.toDouble(),
    _coverHeight.toDouble(),
  );
  Canvas(
    recorder,
  ).drawRect(rect, Paint()..shader = preset.gradient.createShader(rect));
  final image = await recorder.endRecording().toImage(
    _coverWidth,
    _coverHeight,
  );
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return XFile.fromData(
    data!.buffer.asUint8List(),
    name: 'cover_${preset.name}.png',
    path: 'cover_${preset.name}.png',
    mimeType: 'image/png',
  );
}
