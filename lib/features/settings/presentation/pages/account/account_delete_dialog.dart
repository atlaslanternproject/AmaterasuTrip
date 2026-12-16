// Dialogo di conferma della cancellazione dell'account
// (con nuovo accesso se serve).

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/account/account_delete_reauthentication.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/account/account_delete_type_confirm.dart';
import 'package:amaterasutrip/features/settings/data/services/account_deletion_service.dart';
import 'package:amaterasutrip/features/settings/domain/account_deletion_trip_guard.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_tones.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_dialog_frame.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';

class AccountDeleteDialog extends ConsumerStatefulWidget {
  const AccountDeleteDialog({super.key});

  @override
  ConsumerState<AccountDeleteDialog> createState() =>
      _AccountDeleteDialogState();
}

class _AccountDeleteDialogState extends ConsumerState<AccountDeleteDialog> {
  bool _confirmed = false;
  bool _isDeleting = false;

  static const Color _backgroundColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textSecondary;
  static const Color _dangerColor = AmaterasuLegacyTones.cFFD35C4A;

  Future<void> _deleteAccount() async {
    if (!_confirmed || _isDeleting) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _isDeleting = true;
    });

    debugPrint('');
    debugPrint('==========================================');
    debugPrint('[ACCOUNT DELETE UI] DELETE FLOW START');
    debugPrint('==========================================');

    try {
      debugPrint('[ACCOUNT DELETE UI] Starting identity verification...');

      final reauthenticated =
          await AccountDeleteReauthentication.reauthenticate(
            context: context,
            ref: ref,
          );

      if (!reauthenticated) {
        debugPrint('[ACCOUNT DELETE UI] Reauthentication cancelled or failed.');
        debugPrint('[ACCOUNT DELETE UI] Account deletion NOT started.');
        debugPrint('==========================================');
        debugPrint('');

        return;
      }

      debugPrint('[ACCOUNT DELETE UI] Reauthentication successful.');

      if (!mounted) {
        debugPrint(
          '[ACCOUNT DELETE UI] Widget unmounted after reauthentication.',
        );
        return;
      }

      debugPrint('[ACCOUNT DELETE UI] Starting REAL account deletion...');

      await AccountDeletionService.deleteAccount();

      debugPrint('[ACCOUNT DELETE UI] Account deletion service completed.');

      if (!mounted) {
        debugPrint('[ACCOUNT DELETE UI] Widget unmounted after deletion.');
        return;
      }

      debugPrint('[ACCOUNT DELETE UI] Redirecting to login route "/".');

      debugPrint('==========================================');
      debugPrint('[ACCOUNT DELETE UI] DELETE FLOW COMPLETED');
      debugPrint('==========================================');
      debugPrint('');

      context.go('/');
    } catch (error, stackTrace) {
      debugPrint('');
      debugPrint('==========================================');
      debugPrint('[ACCOUNT DELETE UI] DELETE FLOW ERROR');
      debugPrint('[ACCOUNT DELETE UI] $error');
      debugPrint('[ACCOUNT DELETE UI] $stackTrace');
      debugPrint('==========================================');
      debugPrint('');

      if (!mounted) {
        return;
      }

      // Se l'utente ha ancora viaggi il motivo è noto: lo diciamo.
      final message = error is AccountDeletionBlockedByTripsError
          ? l10n.accountDeleteBlockedByTrips
          : l10n.accountDeleteError;

      showAmaterasuMessage(context, message);
    } finally {
      if (mounted) {
        setState(() {
          _isDeleting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: !_isDeleting,
      child: AmaterasuDialogFrame(
        mood: HikariMoods.confirmDelete,
        backgroundColor: _backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
          side: const BorderSide(color: _borderColor),
        ),
        title: Row(
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              color: _dangerColor,
              size: 28,
            ),
            const SizedBox(width: AmaterasuSpacing.sm2),
            Expanded(
              child: Text(
                l10n.accountDeleteDialogTitle,
                style: const TextStyle(
                  color: _titleColor,
                  fontSize: AmaterasuTextSize.title,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.accountDeleteDialogIntro,
                style: const TextStyle(
                  color: _titleColor,
                  fontSize: AmaterasuTextSize.body,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm2),
              Text(
                l10n.accountDeleteDialogData,
                style: const TextStyle(
                  color: _subtitleColor,
                  fontSize: AmaterasuTextSize.bodySmall,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
              Text(
                l10n.accountDeleteDialogIrreversible,
                style: const TextStyle(
                  color: _subtitleColor,
                  fontSize: AmaterasuTextSize.bodySmall,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.legacy18),
              if (amaterasuModuliApprovati2Enabled)
                AccountDeleteTypeConfirm(
                  enabled: !_isDeleting,
                  onChanged: (ok) => setState(() => _confirmed = ok),
                )
              else
                InkWell(
                  onTap: _isDeleting
                      ? null
                      : () {
                          setState(() {
                            _confirmed = !_confirmed;
                          });
                        },
                  borderRadius: BorderRadius.circular(AmaterasuRadius.sm),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AmaterasuSpacing.xs,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Checkbox(
                          value: _confirmed,
                          onChanged: _isDeleting
                              ? null
                              : (value) {
                                  setState(() {
                                    _confirmed = value ?? false;
                                  });
                                },
                          activeColor: _dangerColor,
                        ),
                        const SizedBox(width: AmaterasuSpacing.xs),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: AmaterasuSpacing.sm2,
                            ),
                            child: Text(
                              l10n.accountDeleteDialogConfirmation,
                              style: const TextStyle(
                                color: _titleColor,
                                fontSize: AmaterasuTextSize.bodySmall,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              if (_isDeleting) ...[
                const SizedBox(height: AmaterasuSpacing.legacy18),
                Center(
                  child: Column(
                    children: [
                      const AmaterasuLoader(),
                      const SizedBox(height: AmaterasuSpacing.sm2),
                      Text(
                        l10n.accountDeleteLoading,
                        style: const TextStyle(
                          color: _subtitleColor,
                          fontSize: AmaterasuTextSize.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: _isDeleting
                ? null
                : () {
                    Navigator.of(context).pop();
                  },
            child: Text(l10n.accountDeleteCancel),
          ),
          FilledButton(
            onPressed: _confirmed && !_isDeleting ? _deleteAccount : null,
            style: FilledButton.styleFrom(
              backgroundColor: _dangerColor,
              foregroundColor: AmaterasuColors.white,
              disabledBackgroundColor: _dangerColor.withValues(alpha: 0.25),
              disabledForegroundColor: AmaterasuColors.white.withValues(
                alpha: 0.45,
              ),
            ),
            child: Text(l10n.accountDeleteConfirmButton),
          ),
        ],
      ),
    );
  }
}
