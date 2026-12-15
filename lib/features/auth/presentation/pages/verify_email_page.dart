// Pagina che chiede di verificare l'email e controlla quando è verificata.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/core/navigation/invite_auth_return.dart';
import '../../../../core/widgets/layout/amaterasu_background.dart';
import '../../../../core/widgets/layout/amaterasu_hero.dart';
import '../../../../core/widgets/auth/amaterasu_email_verification_card.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class VerifyEmailPage extends StatefulWidget {
  const VerifyEmailPage({super.key, this.returnTo});

  final String? returnTo;
  @override
  State<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends State<VerifyEmailPage> {
  String? verifyError;
  Future<void> checkVerification() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return;
    }
    await user.reload();
    final updatedUser = FirebaseAuth.instance.currentUser;
    if (updatedUser?.emailVerified ?? false) {
      debugPrint("EMAIL VERIFICATA");
      if (!mounted) return;
      context.go(InviteAuthReturn.destinationOrHome(widget.returnTo));
    } else {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      setState(() {
        verifyError = l10n.authVerifyEmailNotVerified;
      });
    }
  }

  Future<void> resendEmail() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return;
    }
    await user.sendEmailVerification();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      verifyError = l10n.authVerifyEmailSent;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: AmaterasuBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: AmaterasuPageFrame(
              kind: AmaterasuPageKind.form,
              child: Column(
                children: [
                  const AmaterasuHero(),
                  const SizedBox(height: AmaterasuSpacing.lg),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AmaterasuSpacing.lg,
                    ),
                    child: AmaterasuEmailVerificationCard(
                      title: l10n.authVerifyEmailTitle,
                      description: l10n.authVerifyEmailDescription,
                      confirmedText: l10n.authVerifyEmailConfirmed,
                      resendText: l10n.authVerifyEmailResend,
                      message: verifyError,
                      onConfirmed: checkVerification,
                      onResend: resendEmail,
                      compact: true,
                    ),
                  ),
                  const SizedBox(height: AmaterasuSpacing.legacy40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
