// Ritaglio delle immagini (passo 6u del 15/12/2026): la rotazione di 90
// gradi scambia larghezza e altezza; un file non leggibile non si ruota.

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_image_crop.dart';

void main() {
  test('rotate swaps width and height', () {
    final png = img.encodePng(img.Image(width: 40, height: 20));
    final rotated = img.decodeImage(amaterasuRotateImage(png)!)!;
    expect(rotated.width, 20);
    expect(rotated.height, 40);
  });

  test('unreadable bytes are not rotated', () {
    expect(amaterasuRotateImage(Uint8List.fromList([1, 2, 3])), isNull);
  });
}
