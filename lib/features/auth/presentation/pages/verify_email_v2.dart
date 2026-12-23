// "Verifica email" come la tavola VerificaEmail (amaterasuAuthV2Enabled):
// "Controlla la posta" con l'indirizzo nascosto in parte, il consiglio di
// Hikari su Spam e Promozioni, "Ho verificato, continua" e "Mandami di
// nuovo il link" con l'attesa di 60 secondi tra un invio e l'altro.

part of 'verify_email_page.dart';

/// "n••••@esempio.it": only the first letter and the domain.
String maskedEmail(String email) {
  final at = email.indexOf('@');
  if (at < 1) return email;
  return '${email[0]}••••${email.substring(at)}';
}

extension _VerifyEmailV2 on _VerifyEmailPageState {
  void _startWait() {
    _timer?.cancel();
    _set(() => _wait = _VerifyEmailPageState.waitSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _wait <= 1) timer.cancel();
      if (mounted) _set(() => _wait = _wait > 0 ? _wait - 1 : 0);
    });
  }

  Future<void> _resendV2() async {
    if (_wait > 0) return;
    _startWait();
    await resendEmail();
  }

  Widget _v2(AppLocalizations l10n) {
    final email = FirebaseAuth.instance.currentUser?.email ?? '';
    final message = verifyError;
    return AuthFormLayout(
      title: l10n.authVerifyCheckMail,
      subtitle: l10n.authVerifySentTo(maskedEmail(email)),
      children: [
        AmaterasuHikariNote(text: l10n.authVerifyHikari),
        const SizedBox(height: AmaterasuSpacing.lg),
        AmaterasuButton.primary(
          key: const Key('verify-email-continue'),
          label: l10n.authVerifyContinue,
          onPressed: checkVerification,
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        AmaterasuButton.secondary(
          key: const Key('verify-email-resend'),
          label: l10n.authVerifyResendLink,
          onPressed: _wait > 0 ? null : _resendV2,
        ),
        if (_wait > 0) ...[
          const SizedBox(height: AmaterasuSpacing.sm),
          Text(
            l10n.authVerifyWait(_wait),
            key: const Key('verify-email-wait'),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.bodySmall,
            ),
          ),
        ],
        if (message != null) ...[
          const SizedBox(height: AmaterasuSpacing.md),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.bodySmall,
            ),
          ),
        ],
      ],
    );
  }
}
