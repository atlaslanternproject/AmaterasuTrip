// Parte di login_card.dart: pezzi riusati identici dall'accesso di oggi e
// da quello nuovo (amaterasuAuthV2Enabled): "Password dimenticata?",
// "Resta collegato", riquadro di errore, link alla registrazione e l'ordine
// della tavola Accedi (Google sopra, poi email e password).

// ignore_for_file: invalid_use_of_protected_member
part of 'login_card.dart';

extension _LoginCardParts on _LoginCardState {
  Widget _forgotLink(AppLocalizations l10n) => Align(
    alignment: Alignment.centerRight,
    child: TextButton(
      onPressed: _forgotPassword,
      child: Text(l10n.authForgotPasswordQuestion),
    ),
  );

  Widget _rememberRow(AppLocalizations l10n) => Row(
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
  );

  Widget _loginErrorBox(AppLocalizations l10n) => Container(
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
  );

  Widget _registerLink(AppLocalizations l10n) => TextButton(
    onPressed: () {
      context.go(InviteAuthReturn.route('/register', widget.returnTo));
    },
    child: Text(l10n.authNoAccountRegister),
  );

  /// The Accedi board: Google first, "oppure", then email and password.
  Widget _v2(AppLocalizations l10n) => AuthFormLayout(
    title: l10n.authWelcomeBack,
    subtitle: l10n.authSignInSubtitle,
    google: AmaterasuGoogleButton(onPressed: _googleSignIn),
    // Sesto giro (piccolo 2): the privacy policy here too.
    footer: amaterasuVerificaEnabled
        ? Column(children: [_registerLink(l10n), _privacyLink(l10n)])
        : _registerLink(l10n),
    children: [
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
        prefixIcon: Icons.mail_rounded,
        onChanged: (_) => setState(() => loginError = null),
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
    ],
  );

  Widget _privacyLink(AppLocalizations l10n) => TextButton(
    key: const Key('login-privacy'),
    onPressed: () => AmaterasuLinkOpener.openWebLink(
      context,
      amaterasuPrivacyPolicyUrl,
      invalidMessage: l10n.commonLinkInvalid,
      failedMessage: l10n.commonLinkOpenFailed,
      copyLabel: l10n.commonLinkCopy,
    ),
    child: Text(l10n.authPrivacyPolicy),
  );
}
