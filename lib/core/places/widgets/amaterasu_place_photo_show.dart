// Nono giro, blocco C: senza foto niente riquadro vuoto. La foto Google si
// carica solo al tocco (regola dei costi), quindi prima resta solo questo
// piccolo pulsante "Mostra foto"; il riquadro compare con la foto vera.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class AmaterasuPlacePhotoShow extends StatelessWidget {
  const AmaterasuPlacePhotoShow({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: TextButton.icon(
      style: TextButton.styleFrom(
        foregroundColor: AmaterasuColors.textSecondary,
        visualDensity: VisualDensity.compact,
      ),
      onPressed: onPressed,
      icon: const Icon(
        (amaterasuRoundedIconsEnabled
            ? Icons.photo_camera_rounded
            : Icons.photo_camera_outlined),
        size: 16,
      ),
      label: Text(AppLocalizations.of(context)!.placesPhotoShow),
    ),
  );
}
