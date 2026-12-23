// Spunta "Ho letto l'informativa privacy" in Registrati (sesto giro, G10
// della valutazione, amaterasuVerificaEnabled): senza la spunta l'account
// non si crea. Il link apre l'informativa sul dominio dell'app.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/links/amaterasu_privacy_url.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class RegisterConsent extends StatelessWidget {
  const RegisterConsent({super.key, required this.accepted});

  final ValueNotifier<bool> accepted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ValueListenableBuilder<bool>(
      valueListenable: accepted,
      builder: (context, value, _) => Row(
        children: [
          Checkbox(
            key: const Key('register-consent'),
            value: value,
            activeColor: AmaterasuColors.primary,
            onChanged: (v) => accepted.value = v ?? false,
            semanticLabel: l10n.authConsent,
          ),
          Expanded(
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => accepted.value = !value,
                  child: Text(
                    l10n.authConsent,
                    style: const TextStyle(color: AmaterasuColors.textPrimary),
                  ),
                ),
                TextButton(
                  key: const Key('register-consent-read'),
                  onPressed: () => AmaterasuLinkOpener.openWebLink(
                    context,
                    amaterasuPrivacyPolicyUrl,
                    invalidMessage: l10n.commonLinkInvalid,
                    failedMessage: l10n.commonLinkOpenFailed,
                    copyLabel: l10n.commonLinkCopy,
                  ),
                  child: Text(l10n.authConsentRead),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
