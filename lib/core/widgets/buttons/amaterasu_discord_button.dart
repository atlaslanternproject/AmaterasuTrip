// Bottone "Accedi con Discord" nello stile dell'app.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_primary_button.dart';

/// Discord sign-in is not active yet (decision of 01/12/2026): the
/// button stays hidden in login and sign-up until it works.
const amaterasuDiscordEnabled = false;

class AmaterasuDiscordButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const AmaterasuDiscordButton({super.key, this.onPressed});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AmaterasuPrimaryButton(
      text: l10n.commonDiscordSignIn,
      icon: Image.asset('assets/icons/discord.png', width: 22, height: 22),
      onPressed: onPressed,
    );
  }
}
