// Ruolo di un viaggiatore nella sua scheda (giro 11, G, 2.1.0): il ruolo
// scritto per tutti; per l'Organizzatore anche il cambio tra "Può
// modificare" e "Solo lettura" e il passaggio del ruolo di Organizzatore
// (con conferma). Il controllo vero lo fanno le functions.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_action_grid.dart';
import 'package:amaterasutrip/features/trips/models/trip_member.dart';
import 'package:amaterasutrip/features/trips/models/trip_member_name.dart';
import 'package:amaterasutrip/features/trips/providers/trip_member_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The role of [member] in words (Organizzatore, Può modificare, Solo
/// lettura), from the member document the server keeps.
String tripMemberRoleName(AppLocalizations l10n, TripMember member) =>
    switch (member.role) {
      'admin' => l10n.tripRolesOrganizer,
      'viewer' => l10n.tripRolesViewer,
      _ => l10n.tripRolesEditor,
    };

class TripMemberRoleActions extends ConsumerStatefulWidget {
  const TripMemberRoleActions({
    super.key,
    required this.tripId,
    required this.member,
    this.onDone,
  });

  final String tripId;
  final TripMember member;

  /// Runs after a change (e.g. closes the sheet).
  final VoidCallback? onDone;

  @override
  ConsumerState<TripMemberRoleActions> createState() => _RoleActionsState();
}

class _RoleActionsState extends ConsumerState<TripMemberRoleActions> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() job, String done) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await job();
      if (!mounted) return;
      ref.invalidate(tripMembersProvider(widget.tripId));
      ref.invalidate(tripProvider(widget.tripId));
      showAmaterasuMessage(context, done);
      widget.onDone?.call();
    } catch (_) {
      if (mounted) showAmaterasuMessage(context, l10n.tripRolesError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _pass(AppLocalizations l10n, String name) async {
    final ok = await confirmAmaterasuAction(
      context,
      title: l10n.tripRolesPass,
      body: l10n.tripRolesPassConfirm(name),
      confirmLabel: l10n.tripRolesPass,
      keyPrefix: 'role-pass',
    );
    if (!ok || !mounted) return;
    await _run(
      () => ref
          .read(tripMemberRepositoryProvider)
          .transferOwnership(
            tripId: widget.tripId,
            targetUid: widget.member.uid,
          ),
      l10n.tripRolesPassed(name),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final member = widget.member;
    final name = tripMemberShownName(member) ?? l10n.tripRolesEditor;
    final viewer = member.role == 'viewer';
    final repo = ref.read(tripMemberRepositoryProvider);
    return Column(
      key: Key('role-actions-${member.uid}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.tripRolesChooseTitle(name),
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        AmaterasuActionGrid(
          buttons: [
            AmaterasuButton.secondary(
              key: const Key('role-switch'),
              icon: viewer ? Icons.edit_rounded : Icons.visibility_rounded,
              label: viewer ? l10n.tripRolesEditor : l10n.tripRolesViewer,
              onPressed: _busy
                  ? null
                  : () => _run(
                      () => repo.setRole(
                        tripId: widget.tripId,
                        targetUid: member.uid,
                        role: viewer ? 'editor' : 'viewer',
                      ),
                      l10n.tripRolesChanged,
                    ),
            ),
            AmaterasuButton.secondary(
              key: const Key('role-pass'),
              icon: Icons.workspace_premium_rounded,
              label: l10n.tripRolesPass,
              onPressed: _busy ? null : () => _pass(l10n, name),
            ),
          ],
        ),
        const SizedBox(height: AmaterasuSpacing.md),
      ],
    );
  }
}
