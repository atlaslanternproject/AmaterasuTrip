// Impaginazione comune di Accedi e Registrati come le tavole (blocco B del
// 15/12/2026 notte, amaterasuAuthV2Enabled): titolo serif centrato,
// sottotitolo, "Continua con Google" sopra, "oppure", poi i campi e in fondo
// il link all'altra pagina. Sul telefono senza bordo; da tablet in su in
// una card comune stretta (la colonna la dà AmaterasuPageFrame).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_divider.dart';

class AuthFormLayout extends StatelessWidget {
  const AuthFormLayout({
    super.key,
    required this.title,
    required this.subtitle,
    this.google,
    required this.children,
    this.footer,
  });

  final String title;
  final String subtitle;

  /// "Continua con Google" e "oppure"; null nelle pagine senza Google
  /// (Verifica email, Crea username).
  final Widget? google;
  final List<Widget> children;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final column = Column(
      key: const Key('auth-v2-form'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AmaterasuFonts.cover,
            color: AmaterasuColors.textPrimary,
            fontSize: AmaterasuTextSize.legacy28,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AmaterasuColors.textSecondary,
            fontSize: AmaterasuTextSize.legacy15,
            height: 1.45,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.lg),
        if (google case final google?) ...[
          google,
          const SizedBox(height: AmaterasuSpacing.md),
          const AmaterasuDivider(),
          const SizedBox(height: AmaterasuSpacing.md),
        ],
        ...children,
        if (footer case final footer?) ...[
          const SizedBox(height: AmaterasuSpacing.md),
          footer,
        ],
      ],
    );
    final wide = MediaQuery.sizeOf(context).width >= AmaterasuLayout.tabletFrom;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AmaterasuSpacing.lg),
      child: wide
          ? AmaterasuCardSurface(
              common: true,
              today: AmaterasuCardLook.common(),
              padding: const EdgeInsets.all(AmaterasuSpacing.xl),
              child: column,
            )
          : column,
    );
  }
}
