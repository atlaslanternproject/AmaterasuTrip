// Scelta e anteprima della copertina del viaggio.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';

class TripCoverPicker extends StatelessWidget {
  const TripCoverPicker({
    super.key,
    required this.changePhotoLabel,
    required this.onTap,
    this.localImage,
  });

  final String changePhotoLabel;
  final VoidCallback onTap;
  final XFile? localImage;

  static const Color _borderColor = AmaterasuColors.borderAccent;
  static const Color _creamColor = AmaterasuColors.textPrimary;

  bool get _hasLocalImage => localImage != null;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 205,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
        border: Border.all(color: _borderColor.withValues(alpha: 0.75)),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AmaterasuLegacyTones.cFF542116,
            AmaterasuLegacySurfaces.cFF21100C,
            AmaterasuLegacySurfaces.cFF0F0B09,
          ],
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (_hasLocalImage)
            _TripCoverLocalImage(image: localImage!)
          else
            const _TripCoverFallback(),

          if (_hasLocalImage)
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AmaterasuLegacyVeils.c08000000,
                    AmaterasuLegacyVeils.c18000000,
                    AmaterasuLegacyVeils.cA6000000,
                  ],
                ),
              ),
            ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy18),
              child: Material(
                color: AmaterasuLegacyVeils.cCC100C0A,
                borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                child: InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AmaterasuSpacing.legacy18,
                      vertical: AmaterasuSpacing.legacy11,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          (amaterasuRoundedIconsEnabled
                              ? Icons.photo_camera_rounded
                              : Icons.photo_camera_outlined),
                          size: 20,
                          color: _creamColor,
                        ),
                        const SizedBox(width: AmaterasuSpacing.legacy9),
                        Text(
                          changePhotoLabel,
                          style: const TextStyle(
                            color: _creamColor,
                            fontSize: AmaterasuTextSize.body,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripCoverLocalImage extends StatefulWidget {
  const _TripCoverLocalImage({required this.image});

  final XFile image;

  @override
  State<_TripCoverLocalImage> createState() => _TripCoverLocalImageState();
}

class _TripCoverLocalImageState extends State<_TripCoverLocalImage> {
  late Future<Uint8List> _bytesFuture;

  @override
  void initState() {
    super.initState();
    _bytesFuture = widget.image.readAsBytes();
  }

  @override
  void didUpdateWidget(covariant _TripCoverLocalImage oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!identical(oldWidget.image, widget.image)) {
      _bytesFuture = widget.image.readAsBytes();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Uint8List>(
      future: _bytesFuture,
      builder: (context, snapshot) {
        final bytes = snapshot.data;

        if (snapshot.connectionState != ConnectionState.done ||
            snapshot.hasError ||
            bytes == null ||
            bytes.isEmpty) {
          return const _TripCoverFallback();
        }

        return Image.memory(
          bytes,
          fit: BoxFit.cover,
          filterQuality: FilterQuality.high,
          gaplessPlayback: true,
          errorBuilder: (context, error, stackTrace) {
            return const _TripCoverFallback();
          },
        );
      },
    );
  }
}

// TODO(audit): C10 copertina di riserva simile in 3 file: unificare solo se l'aspetto resta identico.
class _TripCoverFallback extends StatelessWidget {
  const _TripCoverFallback();

  @override
  Widget build(BuildContext context) {
    return const Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AmaterasuLegacyTones.cFF542116,
                AmaterasuLegacySurfaces.cFF21100C,
                AmaterasuLegacySurfaces.cFF0F0B09,
              ],
            ),
          ),
        ),
        Positioned(
          right: 24,
          top: 24,
          child: Icon(
            amaterasuCopertinaNeutraEnabled
                ? Icons.luggage_rounded
                : Icons.temple_buddhist_rounded,
            size: 92,
            color: AmaterasuLegacyVeils.c22F59A5B,
          ),
        ),
        Positioned(
          left: 24,
          bottom: 24,
          child: Icon(
            Icons.landscape_rounded,
            size: 100,
            color: AmaterasuLegacyVeils.c18F2E7D5,
          ),
        ),
      ],
    );
  }
}
