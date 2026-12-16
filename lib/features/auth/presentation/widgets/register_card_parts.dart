// Parte di register_card.dart: campi, controlli e invio della
// registrazione, riquadro di errore e link, riusati identici dalla card di
// oggi e dall'ordine della tavola Registrati (amaterasuAuthV2Enabled:
// Google sopra, "oppure", campi, Crea account, informativa).

// ignore_for_file: invalid_use_of_protected_member
part of 'register_card.dart';

extension _RegisterCardParts on _RegisterCardState {
  List<Widget> _fields(AppLocalizations l10n) => [
    AmaterasuTextField(
      hintText: l10n.authUsernameHint,
      controller: usernameController,
      // Quinto giro, blocco I: password managers and the Enter key.
      autofillHints: amaterasuAccessoResiduiEnabled
          ? const [AutofillHints.newUsername]
          : null,
      textInputAction: amaterasuAccessoResiduiEnabled
          ? TextInputAction.next
          : null,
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
      autofillHints: amaterasuAccessoResiduiEnabled
          ? const [AutofillHints.email]
          : null,
      textInputAction: amaterasuAccessoResiduiEnabled
          ? TextInputAction.next
          : null,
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
      autofillHints: amaterasuAccessoResiduiEnabled
          ? const [AutofillHints.newPassword]
          : null,
      textInputAction: amaterasuAccessoResiduiEnabled
          ? TextInputAction.next
          : null,
    ),
    const SizedBox(height: AmaterasuSpacing.md),
    AmaterasuPasswordField(
      hintText: l10n.authConfirmPasswordHint,
      controller: confirmPasswordController,
      autofillHints: amaterasuAccessoResiduiEnabled
          ? const [AutofillHints.newPassword]
          : null,
      textInputAction: amaterasuAccessoResiduiEnabled
          ? TextInputAction.done
          : null,
    ),
  ];

  Widget _registerErrorBox() => Container(
    padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
    decoration: BoxDecoration(
      color: Colors.red.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
      border: Border.all(color: Colors.redAccent.withValues(alpha: 0.40)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.warning_amber_rounded, color: Colors.redAccent),
        const SizedBox(width: AmaterasuSpacing.legacy10),
        Expanded(
          child: Text(
            registerError!,
            style: const TextStyle(color: AmaterasuColors.white),
          ),
        ),
      ],
    ),
  );

  Future<void> _register() async {
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      registerError = null;
    });
    // Sesto giro (medio 16): say which fields are missing.
    final missing = [
      if (usernameController.text.trim().isEmpty) l10n.authUsernameHint,
      if (emailController.text.trim().isEmpty) l10n.authEmailHint,
      if (passwordController.text.isEmpty) l10n.authPasswordHint,
      if (confirmPasswordController.text.isEmpty) l10n.authConfirmPasswordHint,
    ];
    if (missing.isNotEmpty) {
      setState(() {
        registerError = amaterasuVerificaEnabled
            ? l10n.authRegisterMissing(missing.join(', '))
            : l10n.authRegisterFillFields;
      });
      return;
    }
    if (amaterasuVerificaEnabled && !consent.value) {
      setState(() => registerError = l10n.authConsentMissing);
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
      if (!mounted) return;
      context.go(InviteAuthReturn.route('/verify-email', widget.returnTo));
    } on FirebaseAuthException catch (e) {
      debugPrint("ERRORE REGISTER: ${e.code}");
      if (!mounted) return;
      setState(() {
        registerError = switch (e.code) {
          'email-already-in-use' => l10n.authRegisterEmailAlreadyInUse,
          'weak-password' => l10n.authRegisterWeakPassword,
          'invalid-email' => l10n.authRegisterInvalidEmail,
          _ => l10n.authRegisterGenericError,
        };
      });
    }
  }

  Widget _signInLink(AppLocalizations l10n) => TextButton(
    onPressed: () {
      context.go(InviteAuthReturn.route('/', widget.returnTo));
    },
    child: Text(l10n.authAlreadyHaveAccountSignIn),
  );

  Widget _privacyLink(AppLocalizations l10n) =>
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
      );

  void _google() =>
      context.go(InviteAuthReturn.route('/google-auth', widget.returnTo));

  /// The Registrati board.
  Widget _v2(AppLocalizations l10n) => AuthFormLayout(
    title: l10n.authCreateAccount,
    subtitle: l10n.authRegisterSubtitle,
    google: AmaterasuGoogleButton(onPressed: _google),
    footer: Column(children: [_signInLink(l10n), _privacyLink(l10n)]),
    children: [
      ..._fields(l10n),
      if (amaterasuVerificaEnabled) ...[
        const SizedBox(height: AmaterasuSpacing.sm),
        AmaterasuPasswordStrength(controller: passwordController),
        RegisterConsent(accepted: consent),
      ],
      const SizedBox(height: AmaterasuSpacing.sm),
      if (registerError != null) ...[
        _registerErrorBox(),
        const SizedBox(height: AmaterasuSpacing.md),
      ],
      AmaterasuButton.large(
        label: amaterasuVerificaEnabled
            ? l10n.authCreateAccountButton
            : l10n.authRegister,
        onPressed: _register,
      ),
    ],
  );
}
