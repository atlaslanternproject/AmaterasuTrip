// Segni sulla foto della card: quante foto ci sono (si aprono toccando) e
// la piccola scritta "Google Maps" richiesta quando si mostrano dati Google
// fuori da una mappa Google.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';

const _veil = AmaterasuLegacyVeils.cA6000000;

class AmaterasuPhotoCount extends StatelessWidget {
  const AmaterasuPhotoCount({
    super.key,
    required this.count,
    required this.tooltip,
  });

  final int count;
  final String tooltip;

  @override
  Widget build(BuildContext context) => Positioned(
    top: 8,
    right: 8,
    child: Tooltip(
      message: tooltip,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AmaterasuSpacing.sm,
          vertical: AmaterasuSpacing.legacy3,
        ),
        decoration: BoxDecoration(
          color: _veil,
          borderRadius: BorderRadius.circular(AmaterasuRadius.sm),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              (amaterasuRoundedIconsEnabled
                  ? Icons.photo_library_rounded
                  : Icons.photo_library_outlined),
              size: 14,
              color: AmaterasuColors.textCream,
            ),
            const SizedBox(width: AmaterasuSpacing.xs),
            Text(
              '$count',
              style: const TextStyle(
                color: AmaterasuColors.textCream,
                fontSize: AmaterasuTextSize.label,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class AmaterasuGoogleMark extends StatelessWidget {
  const AmaterasuGoogleMark({super.key});

  @override
  Widget build(BuildContext context) => Positioned(
    left: 6,
    bottom: 6,
    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AmaterasuSpacing.legacy5,
        vertical: AmaterasuSpacing.legacy1,
      ),
      decoration: BoxDecoration(
        color: _veil,
        borderRadius: BorderRadius.circular(AmaterasuRadius.sm),
      ),
      child: Text(
        AppLocalizations.of(context)!.placesGoogleMark,
        style: const TextStyle(
          color: AmaterasuColors.textCream,
          fontSize: AmaterasuTextSize.legacy9,
        ),
      ),
    ),
  );
}
