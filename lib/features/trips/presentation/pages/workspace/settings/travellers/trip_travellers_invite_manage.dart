// Viaggiatori: revoca e rigenerazione del link di invito e menu
// delle azioni (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

extension _TravellersInviteManage on _TripTravellersSettingsPageState {
  Future<void> _revokeInvite() async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AmaterasuDialogFrame(
          mood: HikariMoods.choice,
          title: Text(l10n.tripTravellersRevokeInviteTitle),
          content: Text(l10n.tripTravellersRevokeInviteBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(l10n.tripTravellersCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.tripTravellersRevoke),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) {
      return;
    }

    _set(() {
      _inviteBusy = true;
    });

    try {
      final callable = FirebaseFunctions.instanceFor(
        region: 'europe-west1',
      ).httpsCallable('revokeTripInvite');

      await callable.call<Map<String, dynamic>>({'tripId': widget.tripId});

      _activeInvite = null;

      if (mounted) {
        _showMessage(l10n.tripTravellersInviteRevoked);
      }
    } catch (_) {
      if (mounted) {
        _showMessage(l10n.tripTravellersInviteActionError);
      }
    } finally {
      if (mounted) {
        _set(() {
          _inviteBusy = false;
        });
      }
    }
  }

  Future<void> _regenerateInvite(String tripName) async {
    final l10n = AppLocalizations.of(context)!;

    _set(() {
      _inviteBusy = true;
    });

    try {
      final callable = FirebaseFunctions.instanceFor(
        region: 'europe-west1',
      ).httpsCallable('revokeTripInvite');

      await callable.call<Map<String, dynamic>>({'tripId': widget.tripId});

      _activeInvite = null;

      final invite = await _ensureInvite(forceNew: true);

      final url = _buildInvitationUrl(invite);

      if (!mounted) {
        return;
      }

      _showMessage(l10n.tripTravellersInviteRegenerated);

      if (kIsWeb) {
        await Clipboard.setData(ClipboardData(text: url));
        if (!mounted) return;
        _showMessage(l10n.tripTravellersInviteCopied);
        return;
      }

      await SharePlus.instance.share(
        ShareParams(
          subject: l10n.tripCreatedInviteShareSubject(tripName),
          text: l10n.tripCreatedInviteShareText(tripName, url),
        ),
      );
    } catch (_) {
      if (mounted) {
        _showMessage(l10n.tripTravellersInviteActionError);
      }
    } finally {
      if (mounted) {
        _set(() {
          _inviteBusy = false;
        });
      }
    }
  }

  Future<void> _handleInviteAction({
    required _InviteAction action,
    required String tripName,
  }) async {
    switch (action) {
      case _InviteAction.copy:
        await _copyInvitation();

      case _InviteAction.share:
        await _shareInvitation(tripName);

      case _InviteAction.regenerate:
        await _regenerateInvite(tripName);

      case _InviteAction.revoke:
        await _revokeInvite();
    }
  }
}
