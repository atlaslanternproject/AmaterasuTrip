// Viaggiatori: creazione, copia e condivisione del link di invito
// (parte di trip_travellers_settings_page.dart).

part of 'trip_travellers_settings_page.dart';

extension _TravellersInviteLink on _TripTravellersSettingsPageState {
  Future<TripInviteCredentials> _ensureInvite({bool forceNew = false}) async {
    if (forceNew) {
      _activeInvite = null;
    }

    final cached = _activeInvite;

    if (cached != null) {
      return cached;
    }

    final pending = _inviteRequest;

    if (pending != null) {
      return pending;
    }

    final request = ref
        .read(tripInviteRepositoryProvider)
        .createTripInvite(tripId: widget.tripId);

    _inviteRequest = request;

    try {
      final invite = await request;
      _activeInvite = invite;
      return invite;
    } finally {
      if (identical(_inviteRequest, request)) {
        _inviteRequest = null;
      }
    }
  }

  String _buildInvitationUrl(TripInviteCredentials invite) {
    final encodedTripId = Uri.encodeComponent(invite.tripId);

    final encodedToken = Uri.encodeQueryComponent(invite.token);

    return 'https://amaterasutrip.web.app/invite/'
        '$encodedTripId?token=$encodedToken';
  }

  Future<void> _copyInvitation() async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final invite = await _ensureInvite();
      final url = _buildInvitationUrl(invite);

      await Clipboard.setData(ClipboardData(text: url));

      if (!mounted) {
        return;
      }

      _showMessage(l10n.tripTravellersInviteCopied);
    } catch (_) {
      if (mounted) {
        _showMessage(l10n.tripCreatedInviteError);
      }
    }
  }

  Future<void> _shareInvitation(String tripName) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final invite = await _ensureInvite();
      final url = _buildInvitationUrl(invite);

      if (!mounted) {
        return;
      }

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
        _showMessage(l10n.tripCreatedInviteError);
      }
    }
  }
}
