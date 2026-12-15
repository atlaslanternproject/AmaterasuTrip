// Bottone "Accedi con Google" nello stile dell'app. Con
// amaterasuAuthV2Enabled è come nella tavola Accedi: "Continua con Google",
// fondo crema e testo scuro, alto 48.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_button.dart';

class AmaterasuGoogleButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const AmaterasuGoogleButton({super.key, this.onPressed});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final logo = Image.asset('assets/icons/google.png', width: 22, height: 22);
    if (!amaterasuAuthV2Enabled) {
      return AmaterasuButton.large(
        label: l10n.commonGoogleSignIn,
        leading: logo,
        onPressed: onPressed,
      );
    }
    return SizedBox(
      height: AmaterasuLayout.minTouch,
      child: FilledButton.icon(
        key: const Key('auth-google'),
        onPressed: onPressed,
        icon: logo,
        label: Text(l10n.authContinueGoogle),
        style: FilledButton.styleFrom(
          backgroundColor: AmaterasuColors.textPrimary,
          foregroundColor: AmaterasuColors.background,
          textStyle: const TextStyle(
            fontSize: AmaterasuTextSize.legacy15,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AmaterasuRadius.md),
          ),
        ),
      ),
    );
  }
}
