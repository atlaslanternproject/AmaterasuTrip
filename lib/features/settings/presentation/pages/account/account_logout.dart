// Sezione dell'account per uscire (logout) con conferma nel pannello comune
// (confirmAmaterasuAction) e messaggio comune se l'uscita non riesce.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/widgets/dialogs/amaterasu_confirm.dart';
import '../../../../../core/widgets/dialogs/amaterasu_message.dart';
import '../../../../auth/providers/auth_controller.dart';
import '../../../../../l10n/app_localizations.dart';

class AccountLogoutPage extends ConsumerWidget {
  const AccountLogoutPage({super.key});
  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(authControllerProvider).logout();

      if (!context.mounted) return;
      context.go('/');
    } catch (error) {
      debugPrint('AMATERASU_LOGOUT_ERROR: $error');

      if (!context.mounted) return;
      showAmaterasuMessage(
        context,
        AppLocalizations.of(context)!.accountLogoutFailed,
      );
    }
  }

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmAmaterasuAction(
      context,
      title: l10n.accountLogoutTitle,
      body: l10n.accountLogoutDescription,
      confirmLabel: l10n.accountLogoutConfirm,
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.logout_rounded
          : Icons.logout),
      keyPrefix: 'logout',
    );
    if (confirmed && context.mounted) await _logout(context, ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(
        (amaterasuRoundedIconsEnabled ? Icons.logout_rounded : Icons.logout),
        color: colorScheme.error,
      ),
      title: Text(
        l10n.accountLogout,
        style: TextStyle(color: colorScheme.error, fontWeight: FontWeight.w600),
      ),
      onTap: () => _confirmLogout(context, ref),
    );
  }
}
