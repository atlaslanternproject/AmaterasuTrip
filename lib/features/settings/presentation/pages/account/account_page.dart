// Pagina Account delle impostazioni: email, password, sicurezza,
// logout e cancellazione.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/account/account_delete_page.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/account/account_email_page.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/account/account_password_page.dart';
import 'package:amaterasutrip/features/settings/providers/account_provider_access.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

part 'account_page_unique.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  bool _emailExpanded = false;
  bool _passwordExpanded = false;
  bool _deleteExpanded = false;

  static const Color _backgroundColor = AmaterasuColors.page;
  static const Color _titleColor = AmaterasuColors.textPrimary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = FirebaseAuth.instance.currentUser;

    final canManageEmail = AccountProviderAccess.isEmailManagementEnabled(user);

    final canManagePassword = AccountProviderAccess.isPasswordManagementEnabled(
      user,
    );

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        elevation: 0,
        title: Text(
          l10n.settingsAccount,
          style: const TextStyle(
            color: _titleColor,
            fontSize: AmaterasuTextSize.display,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.sm2,
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.xl,
        ),
        children: amaterasuImpostazioniUnicheEnabled
            ? [
                for (final (i, w) in _uniqueItems(
                  l10n,
                  user,
                  canManageEmail: canManageEmail,
                  canManagePassword: canManagePassword,
                ).indexed) ...[
                  if (i > 0) const SizedBox(height: AmaterasuSpacing.legacy10),
                  w,
                ],
              ]
            : [
                AmaterasuSettingsCard(
                  icon: (amaterasuRoundedIconsEnabled
                      ? Icons.email_rounded
                      : Icons.email_outlined),
                  title: l10n.accountEmail,
                  subtitle: l10n.accountEmailSubtitle,
                  enabled: canManageEmail,
                  isExpanded: canManageEmail && _emailExpanded,
                  onTap: () {
                    if (!canManageEmail) {
                      return;
                    }

                    setState(() {
                      _emailExpanded = !_emailExpanded;
                    });
                  },
                  children: const [AccountEmailPage()],
                ),
                const SizedBox(height: AmaterasuSpacing.legacy10),
                AmaterasuSettingsCard(
                  icon: (amaterasuRoundedIconsEnabled
                      ? Icons.password_rounded
                      : Icons.password_outlined),
                  title: l10n.accountPassword,
                  subtitle: l10n.accountPasswordSubtitle,
                  enabled: canManagePassword,
                  isExpanded: canManagePassword && _passwordExpanded,
                  onTap: () {
                    if (!canManagePassword) {
                      return;
                    }

                    setState(() {
                      _passwordExpanded = !_passwordExpanded;
                    });
                  },
                  children: const [AccountPasswordPage()],
                ),
                const SizedBox(height: AmaterasuSpacing.legacy10),
                AmaterasuSettingsCard(
                  icon: (amaterasuRoundedIconsEnabled
                      ? Icons.link_rounded
                      : Icons.link_outlined),
                  title: l10n.accountLinkedAccounts,
                  subtitle: l10n.accountLinkedAccountsSubtitle,
                  onTap: () {},
                ),
                const SizedBox(height: AmaterasuSpacing.legacy10),
                AmaterasuSettingsCard(
                  icon: (amaterasuRoundedIconsEnabled
                      ? Icons.devices_rounded
                      : Icons.devices_outlined),
                  title: l10n.accountSession,
                  subtitle: l10n.accountSessionSubtitle,
                  onTap: () {},
                ),

                const SizedBox(height: AmaterasuSpacing.legacy10),
                AmaterasuSettingsCard(
                  icon: (amaterasuRoundedIconsEnabled
                      ? Icons.manage_accounts_rounded
                      : Icons.manage_accounts_outlined),
                  title: l10n.accountDelete,
                  subtitle: l10n.accountDeleteDescription,
                  isExpanded: _deleteExpanded,
                  onTap: () {
                    setState(() {
                      _deleteExpanded = !_deleteExpanded;
                    });
                  },
                  children: const [AccountDeletePage()],
                ),
              ],
      ),
    );
  }
}
