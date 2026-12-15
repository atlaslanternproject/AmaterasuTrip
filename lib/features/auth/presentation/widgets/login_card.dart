// Card del login: email o username, password, "ricordami",
// recupero password e accesso con Google (Discord nascosto finché non è
// attivo, 1.115.1).

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/core/navigation/invite_auth_return.dart';
import 'package:amaterasutrip/features/auth/providers/auth_controller.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text(l10n.authForgotPassword),
                      content: TextField(
                        controller: resetEmailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: l10n.authInsertEmail,
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(l10n.authCancel),
                        ),
                        TextButton(
                          onPressed: () async {
                            try {
                              await FirebaseAuth.instance
                                  .sendPasswordResetEmail(
                                    email: resetEmailController.text.trim(),
                                  );
                              if (!context.mounted) return;
                              Navigator.pop(context);
                              showAmaterasuMessage(
                                context,
                                l10n.authPasswordResetEmailSent,
                              );
                            } on FirebaseAuthException catch (e) {
                              debugPrint("RESET PASSWORD ERRORE: ${e.code}");
                            }
                          },
                          child: Text(l10n.authContinue),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text(l10n.authForgotPasswordQuestion),
            ),
          ),
          Row(
            children: [
              Checkbox(
                value: rememberMe,
                onChanged: (value) {
                  setState(() {
                    rememberMe = value ?? false;
                  });
                },
              ),
              Flexible(
                child: Text(
                  l10n.authStaySignedIn,
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
          if (loginError != null)
            Container(
              margin: const EdgeInsets.only(top: AmaterasuSpacing.sm),
              padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
              ),
              child: Text(
                getLoginErrorMessage(l10n, loginError!),
                style: const TextStyle(color: AmaterasuColors.white),
              ),
            ),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuButton.large(
            label: loading ? l10n.authSigningIn : l10n.authSignIn,
            onPressed: loading ? null : login,
          ),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          const AmaterasuDivider(),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          AmaterasuGoogleButton(
            onPressed: () async {
              try {
                final credential = await ref
                    .read(authControllerProvider)
                    .loginWithGoogle();

                if (!mounted) return;

                final user = credential?.user;
                if (user == null) return;

                final doc = await FirebaseFirestore.instance
                    .collection('viaggiatori')
                    .doc(user.uid)
                    .get();

                if (!mounted) return;

                if (doc.exists) {
                  this.context.go(
                    InviteAuthReturn.destinationOrHome(widget.returnTo),
                  );
                } else {
                  this.context.go(
                    InviteAuthReturn.route('/create-username', widget.returnTo),
                  );
                }
              } on FirebaseAuthException catch (e) {
                debugPrint('AMATERASU_GOOGLE_AUTH: ${e.code}');

                if (!mounted) return;

                showAmaterasuMessage(
                  this.context,
                  AppLocalizations.of(
                    this.context,
                  )!.authGoogleErrorCode(e.code),
                );
              } catch (e) {
                debugPrint('AMATERASU_GOOGLE_AUTH_ERROR: $e');

                if (!mounted) return;

                showAmaterasuMessage(
                  this.context,
                  AppLocalizations.of(this.context)!.authGoogleFailed,
                );
              }
            },
          ),
          if (amaterasuDiscordEnabled) ...[
            const SizedBox(height: AmaterasuSpacing.sm2),
            const AmaterasuDiscordButton(),
          ],
          const SizedBox(height: AmaterasuSpacing.legacy20),
          TextButton(
            onPressed: () {
              context.go(InviteAuthReturn.route('/register', widget.returnTo));
            },
            child: Text(l10n.authNoAccountRegister),
          ),
        ],
      ),
    );
  }
}
