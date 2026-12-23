// "Link di invito" in Impostazioni viaggio > Privacy (giro 11, E3): un
// popup al centro con Copia, Condividi, Rigenera e Revoca. Stesse funzioni
// sul server (createTripInvite, revokeTripInvite) e stessi testi della
// pagina Viaggiatori; non porta più a Viaggiatori.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_form_dialog.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_action_grid.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The address a friend opens to join the trip.
String tripInviteUrl(TripInviteCredentials invite) =>
    'https://amaterasutrip.web.app/invite/'
    '${Uri.encodeComponent(invite.tripId)}'
    '?token=${Uri.encodeQueryComponent(invite.token)}';

Future<void> showTripInviteLinkPopup(
  BuildContext context, {
  required String tripId,
  required String tripName,
  required String status,
}) => showAmaterasuFormDialog<void>(
  context,
  key: const Key('invite-popup'),
  mood: HikariMoods.choice,
  title: (dialogContext) =>
      Text(AppLocalizations.of(dialogContext)!.tripPrivacyInviteLink),
  content: (_) =>
      _InvitePopup(tripId: tripId, tripName: tripName, status: status),
  actions: (dialogContext) => [
    TextButton(
      key: const Key('invite-popup-close'),
      onPressed: () => Navigator.of(dialogContext).pop(),
      child: Text(MaterialLocalizations.of(dialogContext).closeButtonLabel),
    ),
  ],
);

class _InvitePopup extends ConsumerStatefulWidget {
  const _InvitePopup({
    required this.tripId,
    required this.tripName,
    required this.status,
  });

  final String tripId;
  final String tripName;
  final String status;

  @override
  ConsumerState<_InvitePopup> createState() => _InvitePopupState();
}

class _InvitePopupState extends ConsumerState<_InvitePopup> {
  String? _url;
  bool _busy = false;

  TripInviteRepository get _repo => ref.read(tripInviteRepositoryProvider);

  Future<void> _run(Future<void> Function(AppLocalizations l10n) job) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy = true);
    try {
      await job(l10n);
    } catch (_) {
      if (mounted) showAmaterasuMessage(context, l10n.tripCreatedInviteError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<String> _link({bool fresh = false}) async {
    if (!fresh && _url != null) return _url!;
    final url = tripInviteUrl(
      await _repo.createTripInvite(tripId: widget.tripId),
    );
    if (mounted) setState(() => _url = url);
    return url;
  }

  Future<void> _copy(String url, AppLocalizations l10n) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (mounted) showAmaterasuMessage(context, l10n.tripTravellersInviteCopied);
  }

  Future<void> _share(AppLocalizations l10n) async {
    final url = await _link();
    // On the web the link is copied, as in Viaggiatori.
    if (kIsWeb) return _copy(url, l10n);
    await SharePlus.instance.share(
      ShareParams(
        subject: l10n.tripCreatedInviteShareSubject(widget.tripName),
        text: l10n.tripCreatedInviteShareText(widget.tripName, url),
      ),
    );
  }

  Future<void> _regenerate(AppLocalizations l10n) async {
    await _repo.revokeTripInvite(tripId: widget.tripId);
    final url = await _link(fresh: true);
    // One notice only: the new link is already copied.
    await Clipboard.setData(ClipboardData(text: url));
    if (mounted) {
      showAmaterasuMessage(context, l10n.tripTravellersInviteRegenerated);
    }
  }

  Future<void> _revoke(AppLocalizations l10n) async {
    final ok = await confirmAmaterasuAction(
      context,
      title: l10n.tripTravellersRevokeInviteTitle,
      body: l10n.tripTravellersRevokeInviteBody,
      confirmLabel: l10n.tripTravellersRevoke,
      destructive: true,
      keyPrefix: 'invite-revoke',
    );
    if (!ok) return;
    await _repo.revokeTripInvite(tripId: widget.tripId);
    if (!mounted) return;
    setState(() => _url = null);
    showAmaterasuMessage(context, l10n.tripTravellersInviteRevoked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final url = _url;
    VoidCallback? go(Future<void> Function(AppLocalizations) job) =>
        _busy ? null : () => _run(job);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.tripPrivacyInviteLinkWithStatus(widget.status)),
        if (url != null) ...[
          const SizedBox(height: AmaterasuSpacing.sm2),
          SelectableText(url, key: const Key('invite-popup-url')),
        ],
        const SizedBox(height: AmaterasuSpacing.md),
        AmaterasuActionGrid(
          buttons: [
            AmaterasuButton.primary(
              key: const Key('invite-popup-copy'),
              icon: Icons.copy_rounded,
              label: l10n.tripTravellersCopyInvite,
              onPressed: go((l) async => _copy(await _link(), l)),
            ),
            AmaterasuButton.secondary(
              key: const Key('invite-popup-share'),
              icon: Icons.share_rounded,
              label: l10n.tripTravellersShareInvite,
              onPressed: go(_share),
            ),
            AmaterasuButton.secondary(
              key: const Key('invite-popup-regenerate'),
              icon: Icons.autorenew_rounded,
              label: l10n.tripTravellersRegenerateInvite,
              onPressed: go(_regenerate),
            ),
            AmaterasuButton.destructive(
              key: const Key('invite-popup-revoke'),
              icon: Icons.link_off_rounded,
              label: l10n.tripTravellersRevokeInvite,
              onPressed: go(_revoke),
            ),
          ],
        ),
      ],
    );
  }
}
