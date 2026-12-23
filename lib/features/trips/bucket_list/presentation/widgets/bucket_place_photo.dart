// Foto del luogo di un'attività con l'autore della foto. Regole di costo
// (30/11/2026, AmaterasuPhotoBudget): nessuna richiesta all'apertura della
// lista, la foto si chiede al tocco di "Mostra foto", una per luogo e
// ricordata per la sessione; al primo errore resta l'icona, senza riprovare.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/core/places/amaterasu_photo_budget.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_show.dart';

class BucketPhotoAuthor {
  const BucketPhotoAuthor({required this.name, this.uri});
  final String name;
  final Uri? uri;
}

class BucketPlacePhotoData {
  const BucketPlacePhotoData({required this.url, required this.authors});

  final String url;
  final List<BucketPhotoAuthor> authors;
}

/// The place photo is retrieved only on the user's tap.
/// URLs are never written to Firestore.
class BucketPlacePhoto extends StatefulWidget {
  const BucketPlacePhoto({
    super.key,
    required this.placeId,
    required this.height,
    required this.languageCode,
  });

  final String? placeId;
  final double height;
  final String languageCode;

  @override
  State<BucketPlacePhoto> createState() => _BucketPlacePhotoState();
}

class _BucketPlacePhotoState extends State<BucketPlacePhoto> {
  Future<BucketPlacePhotoData?>? _photo;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(covariant BucketPlacePhoto oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.placeId != widget.placeId ||
        oldWidget.languageCode != widget.languageCode) {
      _load();
    }
  }

  String get _id => widget.placeId?.trim() ?? '';

  /// No request here: only a photo already seen in this session.
  void _load() {
    final seen = AmaterasuPhotoBudget.photoOf<BucketPlacePhotoData>(_id);
    _photo = seen == null ? null : Future.value(seen);
  }

  /// One photo, on the user's tap.
  void _ask() {
    final id = _id;
    if (id.isEmpty || !AmaterasuPhotoBudget.take()) return setState(() {});
    setState(() {
      // Shared place service (COERENZA E4): same request and session cache
      // as the other sections, first photo with its authors.
      _photo = ProviderScope.containerOf(context, listen: false)
          .read(amaterasuPlaceInfoProvider)
          .photos(id, languageCode: widget.languageCode)
          .then(
            (photos) => photos.isEmpty
                ? null
                : BucketPlacePhotoData(
                    url: photos.first.url,
                    authors: [
                      for (final a in photos.first.authors)
                        BucketPhotoAuthor(name: a.name, uri: a.uri),
                    ],
                  ),
          )
          .then(
            (photo) {
              AmaterasuPhotoBudget.remember(id, photo);
              return photo;
            },
            onError: (Object _) {
              AmaterasuPhotoBudget.block(id);
              return null;
            },
          );
    });
  }

  Widget _fallback() {
    return ColoredBox(
      color: AmaterasuLegacySurfaces.cFF38271E,
      child: SizedBox(
        height: widget.height,
        child: const Center(
          child: Icon(
            (amaterasuRoundedIconsEnabled
                ? Icons.landscape_rounded
                : Icons.landscape_outlined),
            size: 56,
            color: AmaterasuLegacyTones.cFF8A6250,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Nono giro, blocco C: no photo, no empty box (only "Mostra foto").
    if (amaterasuPannelliMappaEnabled && _photo == null) {
      return _id.isNotEmpty &&
              !AmaterasuPhotoBudget.known(_id) &&
              AmaterasuPhotoBudget.canAsk
          ? AmaterasuPlacePhotoShow(
              key: const Key('bucket-photo-load'),
              onPressed: _ask,
            )
          : const SizedBox.shrink();
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: _photo == null
            ? Stack(
                fit: StackFit.expand,
                children: [
                  _fallback(),
                  if (_id.isNotEmpty &&
                      !AmaterasuPhotoBudget.known(_id) &&
                      AmaterasuPhotoBudget.canAsk)
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.all(AmaterasuSpacing.sm),
                        child: TextButton.icon(
                          key: const Key('bucket-photo-load'),
                          style: TextButton.styleFrom(
                            backgroundColor: AmaterasuColors.surfaceCard,
                            foregroundColor: AmaterasuColors.textPrimary,
                          ),
                          onPressed: _ask,
                          icon: const Icon(
                            (amaterasuRoundedIconsEnabled
                                ? Icons.photo_camera_rounded
                                : Icons.photo_camera_outlined),
                            size: 16,
                          ),
                          label: Text(
                            AppLocalizations.of(context)!.placesPhotoShow,
                          ),
                        ),
                      ),
                    ),
                ],
              )
            : FutureBuilder<BucketPlacePhotoData?>(
                future: _photo,
                builder: (context, snapshot) {
                  final photo = snapshot.data;

                  if (snapshot.connectionState != ConnectionState.done) {
                    return _fallback();
                  }

                  if (snapshot.hasError || photo == null) {
                    return _fallback();
                  }

                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        photo.url,
                        fit: BoxFit.cover,
                        // Quota exhausted (429) or an error: stop for the session.
                        errorBuilder: (_, _, _) {
                          AmaterasuPhotoBudget.block(_id);
                          return _fallback();
                        },
                      ),
                      if (photo.authors.isNotEmpty)
                        Positioned(
                          left: 4,
                          right: 4,
                          bottom: 4,
                          child: Align(
                            alignment: Alignment.bottomLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AmaterasuSpacing.legacy5,
                                vertical: AmaterasuSpacing.legacy2,
                              ),
                              decoration: BoxDecoration(
                                color: AmaterasuLegacyVeils.cE81F1714,
                                borderRadius: BorderRadius.circular(
                                  AmaterasuRadius.sm,
                                ),
                              ),
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 4,
                                children: [
                                  for (final author in photo.authors)
                                    InkWell(
                                      onTap: author.uri == null
                                          ? null
                                          : () => launchUrl(
                                              author.uri!,
                                              mode: LaunchMode.platformDefault,
                                            ),
                                      child: Text(
                                        author.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: AmaterasuColors.textCream,
                                          fontSize: AmaterasuTextSize.legacy10,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
      ),
    );
  }
}
