// Hikari in testa ai popup (passo 6o, amaterasuHikariPopupsEnabled): mezzo
// busto che "esce" dal bordo alto della card, con il suo nome in un
// piccolo fumetto sotto. Il respiro è quello di AmaterasuMascot (fermo con
// "Riduci animazioni").

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_mascot.dart';
import 'hikari_mood.dart';

class AmaterasuHikariHead extends StatelessWidget {
  const AmaterasuHikariHead({super.key, required this.mood, this.size = 110});

  final HikariMood mood;
  final double size;

  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Half of Hikari sits above the card: painted outside its edge.
        SizedBox(
          height: size * 0.55,
          child: OverflowBox(
            alignment: Alignment.bottomCenter,
            maxHeight: size,
            child: Transform.translate(
              offset: Offset(0, -size * 0.2),
              child: AmaterasuMascot(mood: mood, size: size),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AmaterasuSpacing.sm2,
            vertical: AmaterasuSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: AmaterasuColors.accentBudget.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(AmaterasuRadius.pill),
          ),
          child: Text(
            AppLocalizations.of(context)!.mascotLabel,
            style: const TextStyle(
              color: AmaterasuColors.accentAmber,
              fontSize: AmaterasuTextSize.label,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
      ],
    ),
  );
}
