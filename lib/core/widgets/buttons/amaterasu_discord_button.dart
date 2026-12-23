// Bottone "Accedi con Discord" nello stile dell'app.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_button.dart';

class AmaterasuDiscordButton extends StatelessWidget {
  final VoidCallback? onPressed;
  const AmaterasuDiscordButton({super.key, this.onPressed});
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AmaterasuButton.large(
      label: l10n.commonDiscordSignIn,
      leading: Image.asset('assets/icons/discord.png', width: 22, height: 22),
      onPressed: onPressed,
    );
  }
}
