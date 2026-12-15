// Intestazione delle schermate di accesso, registrazione e verifica email:
// il logo finale (logo A del 15/12/2026, sole con torii e scritta).
// L'immagine panoramica di prima (banner_login.png) resta nel progetto.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Height of the logo on the sign-in pages.
const double amaterasuHeroLogoHeight = 220;

class AmaterasuHero extends StatelessWidget {
  const AmaterasuHero({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AmaterasuSpacing.sm2),
        Semantics(
          image: true,
          label: 'Amaterasu Trip',
          child: Image.asset(
            'assets/branding/amaterasu_logo_completo.png',
            key: const Key('amaterasu-hero-logo'),
            height: amaterasuHeroLogoHeight,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.legacy20),
      ],
    );
  }
}
