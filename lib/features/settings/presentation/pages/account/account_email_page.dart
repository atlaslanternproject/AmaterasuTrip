// Sezione Email delle impostazioni account: email attuale,
// stato di verifica e cambio email.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/core/widgets/auth/amaterasu_email_verification_card.dart';
import 'package:amaterasutrip/features/auth/providers/auth_controller.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_dialog_frame.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';

part 'account_email_actions.dart';
part 'account_email_dialogs.dart';
part 'account_email_widgets.dart';

class AccountEmailPage extends ConsumerStatefulWidget {
  const AccountEmailPage({super.key});

  @override
  ConsumerState<AccountEmailPage> createState() => _AccountEmailPageState();
}

class _AccountEmailPageState extends ConsumerState<AccountEmailPage>
    with _AccountEmailActions {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final user = ref.watch(authControllerProvider).currentUser;

    final email = user?.email ?? l10n.accountEmailUnavailable;

    return Column(
      children: [
        _AccountSubItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.alternate_email_rounded
              : Icons.alternate_email),
          title: l10n.accountEmailCurrent,
          subtitle: email,
          onTap: () {},
        ),
        _AccountSubItem(
          icon: _verified
              ? (amaterasuRoundedIconsEnabled
                    ? Icons.verified_rounded
                    : Icons.verified_outlined)
              : (amaterasuRoundedIconsEnabled
                    ? Icons.mark_email_unread_rounded
                    : Icons.mark_email_unread_outlined),
          title: _verified
              ? l10n.accountEmailVerified
              : l10n.accountEmailNotVerified,
          subtitle: _verified
              ? l10n.accountEmailVerifiedDescription
              : l10n.accountEmailVerify,
          onTap: _verified
              ? _refreshVerificationStatus
              : _resendVerificationEmail,
        ),
        _AccountSubItem(
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.edit_rounded
              : Icons.edit_outlined),
          title: l10n.accountEmailChange,
          subtitle: l10n.accountEmailChangeDescription,
          onTap: _showChangeEmailDialog,
        ),
        if (_loading)
          const Padding(
            padding: EdgeInsets.only(top: AmaterasuSpacing.sm),
            child: AmaterasuLoader(),
          ),
      ],
    );
  }
}
