// Viaggiatori: scheda di un membro, modifica del proprio profilo,
// rimozione e uscita (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

extension _TravellersMemberActions on _TripTravellersSettingsPageState {
  Future<void> _openMember(TripMember member, TripAccess? access) async {
    final currentUid = ref.read(firebaseAuthProvider).currentUser?.uid;

    final isCurrentUser = currentUid == member.uid;

    final canManage = access?.can(TripPermission.manageTravellers) ?? false;

    await showAmaterasuChoiceSheet<void>(
      context: context,
      backgroundColor: _surfaceColor,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return _memberSheet(
          member,
          isCurrentUser: isCurrentUser,
          canManage: canManage,
          close: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  /// The member's sheet: in the bottom sheet (phone) and, [embedded], in
  /// the info panel (computer). [close] runs before an action.
  Widget _memberSheet(
    TripMember member, {
    required bool isCurrentUser,
    required bool canManage,
    VoidCallback? close,
    bool embedded = false,
  }) => _MemberDetailsSheet(
    member: member,
    isCurrentUser: isCurrentUser,
    canManage: canManage,
    busy: _busyMemberUid == member.uid,
    embedded: embedded,
    // Giro 11 (G, 2.1.0): only the organiser, on someone else.
    roles:
        amaterasuRuoliEnabled &&
            !member.isAdmin &&
            !isCurrentUser &&
            (ref
                    .read(tripAccessProvider(widget.tripId))
                    ?.can(TripPermission.manageRoles) ??
                false)
        ? TripMemberRoleActions(
            tripId: widget.tripId,
            member: member,
            onDone: close,
          )
        : null,
    // Step 6y: no profile inside the trip (the page is only hidden, its
    // data stays).
    onEdit: isCurrentUser && !amaterasuSettingsTidyEnabled
        ? () {
            close?.call();
            _editMyProfile(member);
          }
        : null,
    onRemove: !member.isAdmin && (isCurrentUser || canManage)
        ? () {
            close?.call();
            _removeMember(member, isCurrentUser: isCurrentUser);
          }
        : null,
  );

  /// On computers a tap shows the member in the panel; elsewhere the sheet.
  void _tapMember(TripMember member, TripAccess? access) {
    if (amaterasuViaggiatoriV2Enabled && AmaterasuInfoLayout.shows(context)) {
      _set(() => _pickedUid = member.uid);
      return;
    }
    _openMember(member, access);
  }

  Future<void> _editMyProfile(TripMember member) async {
    final saved = await context.push<bool>(
      '/trips/${widget.tripId}/settings/travellers/profile/edit',
    );

    if (!mounted || saved != true) {
      return;
    }

    ref.invalidate(tripMembersProvider(widget.tripId));

    _showMessage(AppLocalizations.of(context)!.tripTravellersProfileUpdated);
  }

  Future<void> _removeMember(
    TripMember member, {
    required bool isCurrentUser,
  }) async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AmaterasuDialogFrame(
          mood: HikariMoods.confirmDelete,
          title: Text(
            isCurrentUser
                ? l10n.tripTravellersLeaveTitle
                : l10n.tripTravellersRemoveTitle,
          ),
          content: Text(
            isCurrentUser
                ? l10n.tripTravellersLeaveBody
                : l10n.tripTravellersRemoveBody(
                    tripMemberShownName(member) ??
                        l10n.tripTravellersTravelerRole,
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.tripTravellersCancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: _dangerColor),
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(
                isCurrentUser
                    ? l10n.tripTravellersLeaveConfirm
                    : l10n.tripTravellersRemoveConfirm,
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) {
      return;
    }

    _set(() {
      _busyMemberUid = member.uid;
    });

    try {
      final result = await ref
          .read(tripMemberRepositoryProvider)
          .removeMember(tripId: widget.tripId, targetUid: member.uid);

      if (!mounted) {
        return;
      }

      if (result.leftTrip) {
        context.go('/trips');
        return;
      }

      ref.invalidate(tripMembersProvider(widget.tripId));

      _showMessage(l10n.tripTravellersRemovedSuccess);
    } catch (_) {
      if (mounted) {
        _showMessage(l10n.tripTravellersRemoveError);
      }
    } finally {
      if (mounted) {
        _set(() {
          _busyMemberUid = null;
        });
      }
    }
  }

  // TODO(audit): C9 _showMessage (SnackBar) ripetuto in 6 file: valutare una funzione condivisa.
  void _showMessage(String message) {
    showAmaterasuMessage(context, message, replace: true);
  }

  Future<void> _refresh() async {
    ref.invalidate(tripMembersProvider(widget.tripId));

    await ref.read(tripMembersProvider(widget.tripId).future);
  }
}
