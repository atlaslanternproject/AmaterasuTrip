// Copertina in testa a una card (sesto giro, blocco E): la foto del viaggio
// alta [height] o, se manca o non si carica, la sfumatura "tramonto" dei
// preset. Usata dalla card comune del viaggio (Home e I miei viaggi).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_cover_presets.dart';

class AmaterasuCoverImage extends StatelessWidget {
  const AmaterasuCoverImage({super.key, this.url, this.height = 150});

  final String? url;
  final double height;

  @override
  Widget build(BuildContext context) {
    final fallback = DecoratedBox(
      decoration: BoxDecoration(gradient: AmaterasuCoverPreset.sunset.gradient),
    );
    final cover = url;
    return SizedBox(
      height: height,
      child: cover == null || cover.isEmpty
          ? fallback
          : Image.network(
              cover,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => fallback,
            ),
    );
  }
}
