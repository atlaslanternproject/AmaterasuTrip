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
  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
          AmaterasuTextField(
            hintText: l10n.authUsernameHint,
            controller: usernameController,
            prefixIcon: (amaterasuRoundedIconsEnabled
                ? Icons.person_rounded
                : Icons.person_outline),
            onChanged: (_) {
              setState(() {
                registerError = null;
              });
            },
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuTextField(
            hintText: l10n.authEmailHint,
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            prefixIcon: (amaterasuRoundedIconsEnabled
                ? Icons.email_rounded
                : Icons.email_outlined),
            onChanged: (_) {
              setState(() {
                registerError = null;
              });
            },
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuPasswordField(
            hintText: l10n.authPasswordHint,
            controller: passwordController,
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuPasswordField(
            hintText: l10n.authConfirmPasswordHint,
            controller: confirmPasswordController,
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          if (registerError != null) ...[
            Container(
              padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
                border: Border.all(
                  color: Colors.redAccent.withValues(alpha: 0.40),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(width: AmaterasuSpacing.legacy10),
                  Expanded(
                    child: Text(
                      registerError!,
                      style: const TextStyle(color: AmaterasuColors.white),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.md),
          ],
          AmaterasuButton.large(
            label: l10n.authRegister,
            onPressed: () async {
              setState(() {
                registerError = null;
              });
              if (usernameController.text.trim().isEmpty ||
                  emailController.text.trim().isEmpty ||
                  passwordController.text.isEmpty ||
                  confirmPasswordController.text.isEmpty) {
                setState(() {
                  registerError = l10n.authRegisterFillFields;
                });
                return;
              }
              if (passwordController.text != confirmPasswordController.text) {
                setState(() {
                  registerError = l10n.authRegisterPasswordsMismatch;
                });
                return;
              }
              try {
                await ref
                    .read(authControllerProvider)
                    .register(
                      username: usernameController.text.trim(),
                      email: emailController.text.trim(),
                      password: passwordController.text,
                    );
                debugPrint("REGISTER OK");
                if (!context.mounted) return;
                context.go(
                  InviteAuthReturn.route('/verify-email', widget.returnTo),
                );
              } on FirebaseAuthException catch (e) {
                debugPrint("ERRORE REGISTER: ${e.code}");
                if (!context.mounted) return;
                setState(() {
                  registerError = switch (e.code) {
                    'email-already-in-use' =>
                      l10n.authRegisterEmailAlreadyInUse,
                    'weak-password' => l10n.authRegisterWeakPassword,
                    'invalid-email' => l10n.authRegisterInvalidEmail,
                    _ => l10n.authRegisterGenericError,
                  };
                });
              }
            },
          ),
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
          TextButton(
            onPressed: () {
              context.go(InviteAuthReturn.route('/', widget.returnTo));
            },
            child: Text(l10n.authAlreadyHaveAccountSignIn),
          ),
          // 1.118.0: the privacy policy, on the app's own domain.
          TextButton(
            key: const Key('register-privacy'),
            onPressed: () => AmaterasuLinkOpener.openWebLink(
              context,
              amaterasuPrivacyPolicyUrl,
              invalidMessage: l10n.commonLinkInvalid,
              failedMessage: l10n.commonLinkOpenFailed,
              copyLabel: l10n.commonLinkCopy,
            ),
            child: Text(l10n.authPrivacyPolicy),
          ),
        ],
      ),
    );
  }
}
