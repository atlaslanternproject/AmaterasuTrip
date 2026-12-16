// Forza della password mentre si scrive (blocco G, tavola AccountPassword):
// debole, media o forte con un consiglio. Solo un aiuto: le regole vere
// restano quelle di oggi (lunghezza minima controllata al salvataggio).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// 0 empty, 1 weak, 2 medium, 3 strong.
int amaterasuPasswordStrength(String p) {
  if (p.isEmpty) return 0;
  final kinds = [
    RegExp('[a-z]'),
    RegExp('[A-Z]'),
    RegExp('[0-9]'),
    RegExp(r'[^a-zA-Z0-9]'),
  ].where((r) => r.hasMatch(p)).length;
  if (p.length >= 10 && kinds >= 3) return 3;
  if (p.length >= 8 && kinds >= 2) return 2;
  return 1;
}

class AmaterasuPasswordStrength extends StatelessWidget {
  const AmaterasuPasswordStrength({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, value, _) {
        final s = amaterasuPasswordStrength(value.text);
        if (s == 0) return const SizedBox.shrink();
        final (text, color) = switch (s) {
          3 => (l10n.passwordStrong, AmaterasuColors.success),
          2 => (l10n.passwordMedium, AmaterasuColors.accentGold),
          _ => (l10n.passwordWeak, AmaterasuColors.error),
        };
        return Padding(
          padding: const EdgeInsets.only(top: AmaterasuSpacing.xs),
          child: Text(
            text,
            key: Key('password-strength-$s'),
            style: TextStyle(color: color),
          ),
        );
      },
    );
  }
}
