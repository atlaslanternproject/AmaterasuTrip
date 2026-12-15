// Ritaglia e zoom prima del caricamento (passo 6u, amaterasuImageCropEnabled):
// un popup al centro come su WhatsApp. Trascina per spostare, pizzica o
// rotellina per lo zoom, Ruota, formati Copertina 16:9 / Quadrato / Libero,
// Annulla / Usa. Tutto nel browser (crop_your_image, solo Dart, Apache-2.0):
// si carica solo la foto ritagliata, nessuna copia dell'originale.

import 'dart:typed_data';

import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// [file] cropped by the user; null when cancelled.
Future<XFile?> amaterasuCropImage(BuildContext context, XFile file) async {
  final bytes = await file.readAsBytes();
  if (!context.mounted) return null;
  final cropped = await showDialog<Uint8List>(
    context: context,
    barrierDismissible: false,
    builder: (_) => Dialog(
      backgroundColor: AmaterasuColors.surfaceCard,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.popupMaxWidth,
        ),
        child: AmaterasuImageCrop(image: bytes),
      ),
    ),
  );
  if (cropped == null) return null;
  return XFile.fromData(cropped, name: file.name, mimeType: file.mimeType);
}

/// Rotates [bytes] by 90 degrees (encoded as PNG); null if unreadable.
Uint8List? amaterasuRotateImage(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return null;
  return img.encodePng(img.copyRotate(decoded, angle: 90));
}

class AmaterasuImageCrop extends StatefulWidget {
  const AmaterasuImageCrop({super.key, required this.image});

  final Uint8List image;

  @override
  State<AmaterasuImageCrop> createState() => _ImageCropState();
}

class _ImageCropState extends State<AmaterasuImageCrop> {
  final _controller = CropController();
  late Uint8List _image = widget.image;
  double? _ratio = 16 / 9;
  bool _busy = false;
  bool _failed = false;

  void _ratioTo(double? value) {
    setState(() => _ratio = value);
    _controller.aspectRatio = value;
  }

  void _rotate() {
    final rotated = amaterasuRotateImage(_image);
    if (rotated == null) return setState(() => _failed = true);
    setState(() => _image = rotated);
    _controller.image = rotated;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    Widget ratio(String label, double? value) => ChoiceChip(
      key: Key('crop-ratio-$label'),
      label: Text(label),
      selected: _ratio == value,
      onSelected: (_) => _ratioTo(value),
    );
    return Padding(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.cropTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            l10n.cropHint,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          SizedBox(
            height: 320,
            child: Crop(
              key: const Key('amaterasu-crop'),
              image: _image,
              controller: _controller,
              aspectRatio: _ratio,
              interactive: true,
              baseColor: AmaterasuColors.surfaceDeep,
              onCropped: (result) {
                switch (result) {
                  case CropSuccess(:final croppedImage):
                    Navigator.pop(context, croppedImage);
                  case CropFailure():
                    setState(() {
                      _busy = false;
                      _failed = true;
                    });
                }
              },
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          Wrap(
            spacing: AmaterasuSpacing.sm,
            runSpacing: AmaterasuSpacing.sm,
            children: [
              ratio(l10n.cropCover, 16 / 9),
              ratio(l10n.cropSquare, 1),
              ratio(l10n.cropFree, null),
              ActionChip(
                key: const Key('crop-rotate'),
                avatar: const Icon(Icons.rotate_right_rounded, size: 18),
                label: Text(l10n.cropRotate),
                onPressed: _busy ? null : _rotate,
              ),
            ],
          ),
          if (_failed)
            Text(
              l10n.cropError,
              style: const TextStyle(color: AmaterasuColors.accentErrorSoft),
            ),
          const SizedBox(height: AmaterasuSpacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AmaterasuButton.tertiary(
                label: MaterialLocalizations.of(context).cancelButtonLabel,
                onPressed: _busy ? null : () => Navigator.pop(context),
              ),
              const SizedBox(width: AmaterasuSpacing.sm),
              AmaterasuButton.primary(
                key: const Key('crop-use'),
                label: l10n.cropUse,
                onPressed: _busy
                    ? null
                    : () {
                        setState(() => _busy = true);
                        _controller.crop();
                      },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
