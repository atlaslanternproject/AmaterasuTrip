// Foto del luogo di un'attività con l'autore della foto. Regole di costo
// (30/11/2026, AmaterasuPhotoBudget): nessuna richiesta all'apertura della
// lista, la foto si chiede al tocco di "Mostra foto", una per luogo e
// ricordata per la sessione; al primo errore resta l'icona, senza riprovare.

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'bucket_place_photo_loader.dart' as loader;
import 'package:amaterasutrip/core/places/amaterasu_photo_budget.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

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
      _photo = loader
          .loadBucketPlacePhoto(id, languageCode: widget.languageCode)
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
      color: const Color(0xFF38271E),
      child: SizedBox(
        height: widget.height,
        child: const Center(
          child: Icon(
            Icons.landscape_outlined,
            size: 56,
            color: Color(0xFF8A6250),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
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
                        padding: const EdgeInsets.all(8),
                        child: TextButton.icon(
                          key: const Key('bucket-photo-load'),
                          style: TextButton.styleFrom(
                            backgroundColor: AmaterasuColors.surfaceCard,
                            foregroundColor: AmaterasuColors.textPrimary,
                          ),
                          onPressed: _ask,
                          icon: const Icon(
                            Icons.photo_camera_outlined,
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
                                horizontal: 5,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xE81F1714),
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
                                          fontSize: 10,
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
