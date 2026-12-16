// Card del login: email o username, password, "ricordami",
// recupero password e accesso con Google (Discord nascosto finché non è
// attivo, 1.115.1).

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_form_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/core/navigation/invite_auth_return.dart';
import 'package:amaterasutrip/features/auth/providers/auth_controller.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'auth_form_layout.dart';
import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/links/amaterasu_privacy_url.dart';
import '../../../../core/config/amaterasu_flags.dart';
import '../../../../core/widgets/buttons/amaterasu_discord_button.dart';
import '../../../../core/widgets/buttons/amaterasu_google_button.dart';
import '../../../../core/widgets/buttons/amaterasu_button.dart';
import '../../../../core/widgets/cards/amaterasu_card.dart';
import '../../../../core/widgets/common/amaterasu_divider.dart';
import '../../../../core/widgets/inputs/amaterasu_password_field.dart';
import '../../../../core/widgets/inputs/amaterasu_text_field.dart';
import '../../../../core/storage/remember_me_storage.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';

part 'login_card_login.dart';
part 'login_card_parts.dart';

class LoginCard extends ConsumerStatefulWidget {
  const LoginCard({super.key, this.returnTo});

  final String? returnTo;
  @override
  ConsumerState<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends ConsumerState<LoginCard> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final resetEmailController = TextEditingController();
  String? loginError;
  bool rememberMe = false;
  bool loading = false;
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    resetEmailController.dispose();
    super.dispose();
  }

  void _forgotPassword() {
    final l10n = AppLocalizations.of(context)!;
    showAmaterasuFormDialog(
      context,
      title: (context) => Text(l10n.authForgotPassword),
      content: (context) => TextField(
        controller: resetEmailController,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(hintText: l10n.authInsertEmail),
      ),
      actions: (context) {
        Future<void> send() async {
          try {
            await FirebaseAuth.instance.sendPasswordResetEmail(
              email: resetEmailController.text.trim(),
            );
            if (!context.mounted) return;
            Navigator.pop(context);
            showAmaterasuMessage(context, l10n.authPasswordResetEmailSent);
          } on FirebaseAuthException catch (e) {
            debugPrint("RESET PASSWORD ERRORE: ${e.code}");
          }
        }

        final label = Text(l10n.authContinue);
        return [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.authCancel),
          ),
          // Sesto giro, blocco F: "Continua" è il pulsante pieno.
          if (amaterasuAncoraDaFareEnabled)
            FilledButton(
              key: const Key('reset-continue'),
              onPressed: send,
              child: label,
            )
          else
            TextButton(onPressed: send, child: label),
        ];
      },
    );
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
            l10n.authWelcomeBack,
            style: const TextStyle(
              fontSize: AmaterasuTextSize.legacy26,
              fontWeight: FontWeight.bold,
              color: AmaterasuColors.white,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.lg),
          AmaterasuTextField(
            hintText: l10n.authEmailHint,
            controller: emailController,
            // Quinto giro, blocco I: password managers and the Enter key.
            autofillHints: amaterasuAccessoResiduiEnabled
                ? const [AutofillHints.email]
                : null,
            keyboardType: amaterasuAccessoResiduiEnabled
                ? TextInputType.emailAddress
                : TextInputType.text,
            textInputAction: amaterasuAccessoResiduiEnabled
                ? TextInputAction.next
                : null,
            prefixIcon: (amaterasuRoundedIconsEnabled
                ? Icons.person_rounded
                : Icons.person_outline),
            onChanged: (_) {
              setState(() {
                loginError = null;
              });
            },
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuPasswordField(
            hintText: l10n.authPasswordHint,
            controller: passwordController,
            autofillHints: amaterasuAccessoResiduiEnabled
                ? const [AutofillHints.password]
                : null,
            textInputAction: amaterasuAccessoResiduiEnabled
                ? TextInputAction.done
                : null,
            onSubmitted: amaterasuAccessoResiduiEnabled
                ? (_) => loading ? null : login()
                : null,
          ),
          _forgotLink(l10n),
          _rememberRow(l10n),
          if (loginError != null) _loginErrorBox(l10n),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuButton.large(
            label: loading ? l10n.authSigningIn : l10n.authSignIn,
            onPressed: loading ? null : login,
          ),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          const AmaterasuDivider(),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          AmaterasuGoogleButton(onPressed: _googleSignIn),
          if (amaterasuDiscordEnabled) ...[
            const SizedBox(height: AmaterasuSpacing.sm2),
            const AmaterasuDiscordButton(),
          ],
          const SizedBox(height: AmaterasuSpacing.legacy20),
          _registerLink(l10n),
        ],
      ),
    );
  }
}
