// Foto Google in testa alle card (alloggi e sezioni), con le regole di
// costo (AmaterasuPhotoBudget): all'apertura delle liste nessuna richiesta,
// solo l'icona del luogo e "Mostra foto"; al tocco UNA foto, ricordata per
// la sessione (un'altra card dello stesso luogo la riusa). Se la quota è
// esaurita o la foto non si carica resta l'icona e non si riprova.
// Toccando la foto si apre il visore (autori della foto e "Google Maps").

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/places/amaterasu_photo_budget.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_info.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_place_photo_marks.dart';
import 'amaterasu_place_photo_parts.dart';
import 'amaterasu_place_photo_viewer.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'amaterasu_place_photo_show.dart';

class AmaterasuPlacePhotoCarousel extends ConsumerStatefulWidget {
  const AmaterasuPlacePhotoCarousel({
    super.key,
    required this.placeId,
    this.placeholderIcon = (amaterasuRoundedIconsEnabled
        ? Icons.place_rounded
        : Icons.place_outlined),
    this.keyPrefix = 'place',
    required this.height,
    this.controls = true,
  });

  final String? placeId;

  /// Icon of the placeholder (e.g. the type of stay).
  final IconData placeholderIcon;

  /// Start of the widget keys (e.g. "stay" gives "stay-photos").
  final String keyPrefix;
  final double height;

  /// False in the small photo of the "Elenco" view: no button, no viewer.
  final bool controls;

  @override
  ConsumerState<AmaterasuPlacePhotoCarousel> createState() => _CarouselState();
}

class _CarouselState extends ConsumerState<AmaterasuPlacePhotoCarousel> {
  List<AmaterasuPlacePhoto> _photos = const [];
  bool _loading = false;

  String get _id => widget.placeId?.trim() ?? '';

  /// One photo, only on the user's tap.
  Future<void> _ask() async {
    final id = _id;
    if (id.isEmpty || !AmaterasuPhotoBudget.take()) {
      setState(() {});
      return;
    }
    setState(() => _loading = true);
    try {
      final found = await ref
          .read(amaterasuPlaceInfoProvider)
          .photos(
            id,
            languageCode: Localizations.localeOf(context).languageCode,
          );
      final first = found.isEmpty ? null : found.first;
      AmaterasuPhotoBudget.remember(id, first);
      if (mounted) setState(() => _photos = [?first]);
    } catch (_) {
      AmaterasuPhotoBudget.block(id);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final prefix = widget.keyPrefix;
    final id = _id;
    final placeholder = AmaterasuPhotoPlaceholder(
      icon: widget.placeholderIcon,
      keyPrefix: prefix,
    );
    // Already seen in this session (also from another card): no request.
    final photos = _photos.isNotEmpty
        ? _photos
        : [?AmaterasuPhotoBudget.photoOf<AmaterasuPlacePhoto>(id)];
    final url = photos.isEmpty ? null : photos.first.url;
    final canAsk =
        widget.controls &&
        id.isNotEmpty &&
        !AmaterasuPhotoBudget.known(id) &&
        AmaterasuPhotoBudget.canAsk;
    // Nono giro, blocco C: no photo, no empty box (only "Mostra foto").
    if (amaterasuPannelliMappaEnabled && url == null && !_loading) {
      return canAsk
          ? AmaterasuPlacePhotoShow(
              key: Key('$prefix-photo-load'),
              onPressed: _ask,
            )
          : const SizedBox.shrink();
    }
    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: url == null
          ? Stack(
              fit: StackFit.expand,
              children: [
                placeholder,
                if (_loading)
                  const Center(child: AmaterasuLoader(size: 24))
                else if (canAsk)
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.all(AmaterasuSpacing.sm),
                      child: TextButton.icon(
                        key: Key('$prefix-photo-load'),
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
                        label: Text(l10n.placesPhotoShow),
                      ),
                    ),
                  ),
              ],
            )
          : GestureDetector(
              key: Key('$prefix-photos'),
              onTap: widget.controls
                  ? () => showAmaterasuPhotoViewer(
                      context,
                      photos: photos,
                      keyPrefix: prefix,
                      placeholderIcon: widget.placeholderIcon,
                    )
                  : null,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    url,
                    fit: BoxFit.cover,
                    // Quota exhausted (429) or an error: stop for the session.
                    errorBuilder: (_, _, _) {
                      AmaterasuPhotoBudget.block(id);
                      return placeholder;
                    },
                  ),
                  if (widget.controls) const AmaterasuGoogleMark(),
                ],
              ),
            ),
    );
  }
}
