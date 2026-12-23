// Zoom della mappa sul telefono (decimo giro, punto 2): le +/- di Google
// stanno in basso a destra, proprio sotto il "+" arancione della pagina.
// Sul telefono si usano due pulsanti nostri in alto a destra.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// True on the phone: Google's zoom buttons are hidden, ours are shown.
bool tripMapOwnZoom(double width) =>
    amaterasuZoomMappaEnabled && width < AmaterasuLayout.tabletFrom;

class TripMapZoomButtons extends StatelessWidget {
  const TripMapZoomButtons({
    super.key,
    required this.onZoomIn,
    required this.onZoomOut,
  });

  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton.filledTonal(
          key: const Key('map-zoom-in'),
          tooltip: l10n.mapZoomInL,
          onPressed: onZoomIn,
          icon: const Icon(Icons.add_rounded),
        ),
        const SizedBox(height: AmaterasuSpacing.xs),
        IconButton.filledTonal(
          key: const Key('map-zoom-out'),
          tooltip: l10n.mapZoomOutL,
          onPressed: onZoomOut,
          icon: const Icon(Icons.remove_rounded),
        ),
      ],
    );
  }
}
