// Card di registrazione: username, email, password e conferma,
// con i controlli dei campi e i messaggi di errore.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/core/navigation/invite_auth_return.dart';
import 'package:amaterasutrip/features/auth/providers/auth_controller.dart';
import '../../../../core/config/amaterasu_flags.dart';
import '../../../../core/widgets/buttons/amaterasu_discord_button.dart';
import '../../../../core/widgets/buttons/amaterasu_google_button.dart';
import '../../../../core/widgets/buttons/amaterasu_button.dart';
import '../../../../core/widgets/cards/amaterasu_card.dart';
import '../../../../core/widgets/common/amaterasu_divider.dart';
import '../../../../core/widgets/inputs/amaterasu_password_field.dart';
import '../../../../core/widgets/inputs/amaterasu_text_field.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/links/amaterasu_privacy_url.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'auth_form_layout.dart';
import 'register_consent.dart';
import 'package:amaterasutrip/core/widgets/inputs/amaterasu_password_strength.dart';

part 'register_card_parts.dart';

class RegisterCard extends ConsumerStatefulWidget {
  const RegisterCard({super.key, this.returnTo});

  final String? returnTo;
  @override
  ConsumerState<RegisterCard> createState() => _RegisterCardState();
}

class _RegisterCardState extends ConsumerState<RegisterCard> {
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  String? registerError;

  /// "Ho letto l'informativa" (sesto giro, G10).
  final consent = ValueNotifier(false);
  @override
  void dispose() {
    consent.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (amaterasuAuthV2Enabled) return _v2(l10n);
    return AmaterasuCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.authCreateAccount,
            style: const TextStyle(
              fontSize: AmaterasuTextSize.legacy26,
              fontWeight: FontWeight.bold,
              color: AmaterasuColors.white,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.lg),
          ..._fields(l10n),
          const SizedBox(height: AmaterasuSpacing.sm),
          if (registerError != null) ...[
            _registerErrorBox(),
            const SizedBox(height: AmaterasuSpacing.md),
          ],
          AmaterasuButton.large(label: l10n.authRegister, onPressed: _register),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          const AmaterasuDivider(),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          AmaterasuGoogleButton(
            onPressed: () {
              context.go(
                InviteAuthReturn.route('/google-auth', widget.returnTo),
              );
            },
          ),
          if (amaterasuDiscordEnabled) ...[
            const SizedBox(height: AmaterasuSpacing.sm2),
            AmaterasuDiscordButton(onPressed: () {}),
          ],
          const SizedBox(height: AmaterasuSpacing.md),
          _signInLink(l10n),
          _privacyLink(l10n),
        ],
      ),
    );
  }
}
