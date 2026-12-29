// Consiglio breve di Hikari dentro una pagina (tavole VerificaEmail,
// CreaUsername, NuovoViaggio4, DriveCartella, Invito): Hikari piccola a
// sinistra e il fumetto con nome e testo (sempre dai file di traduzione).
// Senza l'interruttore della mascotte resta solo il fumetto.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class AmaterasuHikariNote extends StatelessWidget {
  const AmaterasuHikariNote({
    super.key,
    required this.text,
    this.mood = HikariMoods.guide,
    this.named = true,
  });

  final String text;
  final HikariMood mood;

  /// The name "Hikari" above the text; off where Hikari is already in
  /// view (giro 20, S8).
  final bool named;

  @override
  Widget build(BuildContext context) {
    return Row(
      key: const Key('hikari-note'),
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (amaterasuMascotEnabled) ...[
          AmaterasuMascot(mood: mood, size: 64),
          const SizedBox(width: AmaterasuSpacing.sm2),
        ],
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
            decoration: BoxDecoration(
              color: AmaterasuColors.surfaceRaised,
              borderRadius: BorderRadius.circular(AmaterasuRadius.md),
              border: Border.all(color: AmaterasuColors.borderWarm),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (named) ...[
                  Text(
                    AppLocalizations.of(context)!.mascotLabel,
                    style: const TextStyle(
                      color: AmaterasuColors.accentAmber,
                      fontSize: AmaterasuTextSize.label,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AmaterasuSpacing.xs),
                ],
                Text(
                  text,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.bodySmall,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
