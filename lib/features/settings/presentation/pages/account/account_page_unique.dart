// Parte di AccountPage (giro 11, E1-E2): le voci con l'unica card delle
// impostazioni. Email e Password uguali alle altre; con Google il motivo
// sta nel sottotitolo. "Accessi collegati" dice con cosa entri; tolta
// "Sessione", che non faceva niente (Esci sta in Impostazioni).

// ignore_for_file: invalid_use_of_protected_member
part of 'account_page.dart';

extension _AccountUnique on _AccountPageState {
  List<Widget> _uniqueItems(
    AppLocalizations l10n,
    User? user, {
    required bool canManageEmail,
    required bool canManagePassword,
  }) {
    final ways = <String>{
      for (final p in user?.providerData ?? const <UserInfo>[])
        if (p.providerId == 'password')
          l10n.accountWayPassword
        else if (p.providerId == 'google.com')
          l10n.accountWayGoogle,
    };
    Widget expandable({
      required Key key,
      required IconData icon,
      required String title,
      required String subtitle,
      required bool can,
      required bool open,
      required VoidCallback toggle,
      required Widget child,
    }) => AmaterasuSettingsTile(
      key: key,
      icon: icon,
      title: title,
      // Google: the reason, and no arrow (it does not open).
      subtitle: can ? subtitle : l10n.accountGoogleManaged,
      onTap: can ? toggle : null,
      expanded: can && open,
      below: can && open ? child : null,
    );
    return [
      expandable(
        key: const Key('account-email'),
        icon: Icons.email_rounded,
        title: l10n.accountEmail,
        subtitle: l10n.accountEmailSubtitle,
        can: canManageEmail,
        open: _emailExpanded,
        toggle: () => setState(() => _emailExpanded = !_emailExpanded),
        child: const AccountEmailPage(),
      ),
      expandable(
        key: const Key('account-password'),
        icon: Icons.password_rounded,
        title: l10n.accountPassword,
        subtitle: l10n.accountPasswordSubtitle,
        can: canManagePassword,
        open: _passwordExpanded,
        toggle: () => setState(() => _passwordExpanded = !_passwordExpanded),
        child: const AccountPasswordPage(),
      ),
      if (ways.isNotEmpty)
        AmaterasuSettingsTile(
          key: const Key('account-ways'),
          icon: Icons.link_rounded,
          title: l10n.accountLinkedAccounts,
          subtitle: l10n.accountSignInWith(ways.join(', ')),
        ),
      AmaterasuSettingsTile(
        key: const Key('account-delete'),
        icon: Icons.manage_accounts_rounded,
        title: l10n.accountDelete,
        subtitle: l10n.accountDeleteDescription,
        danger: true,
        onTap: () => setState(() => _deleteExpanded = !_deleteExpanded),
        expanded: _deleteExpanded,
        below: _deleteExpanded ? const AccountDeletePage() : null,
      ),
    ];
  }
}
