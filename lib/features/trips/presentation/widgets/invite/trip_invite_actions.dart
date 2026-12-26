// Invito al viaggio (giro 15, 2.1.4): UN solo componente con Copia,
// Condividi, Rigenera e Revoca, usato nel popup di Privacy, in Viaggiatori
// e in "Inviti e link". Mostra l'indirizzo quando c'è e, se è attivo solo
// il vecchio link /invite/, l'avviso con il pulsante per spegnerlo.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_action_grid.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_invite_link.dart';

class TripInviteActions extends ConsumerStatefulWidget {
  const TripInviteActions({
    super.key,
    required this.tripId,
    required this.tripName,
  });

  final String tripId;
  final String tripName;

  @override
  ConsumerState<TripInviteActions> createState() => _TripInviteActionsState();
}

class _TripInviteActionsState extends ConsumerState<TripInviteActions> {
  bool _busy = false;

  String get _id => widget.tripId;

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

  Future<void> _copy(AppLocalizations l10n) async {
    final url = await ensureTripInvite(ref, _id);
    if (mounted) await copyTripInvite(context, url);
  }

  Future<void> _share(AppLocalizations l10n) async {
    final url = await ensureTripInvite(ref, _id);
    if (mounted) await shareTripInvite(context, url, widget.tripName);
  }

  Future<void> _regenerate(AppLocalizations l10n) async {
    final slug = await ref
        .read(tripReadableLinksRepositoryProvider)
        .create(_id, 'invite');
    await switchOffOldInvite(ref, _id);
    ref.invalidate(tripReadableLinksProvider(_id));
    if (!mounted) return;
    // One notice only: the new link is already copied.
    await copyTripInvite(context, tripInviteAddress(slug));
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
    await ref.read(tripReadableLinksRepositoryProvider).revoke(_id, 'invite');
    await switchOffOldInvite(ref, _id);
    ref.invalidate(tripReadableLinksProvider(_id));
    if (mounted) {
      showAmaterasuMessage(context, l10n.tripTravellersInviteRevoked);
    }
  }

  Future<void> _oldOff(AppLocalizations l10n) async {
    await switchOffOldInvite(ref, _id);
    if (mounted) showAmaterasuMessage(context, l10n.tripInviteOldOffDone);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final slug = ref.watch(tripReadableLinksProvider(_id)).asData?.value.invite;
    final old = ref.watch(tripOldInviteActiveProvider(_id)).asData?.value;
    VoidCallback? go(Future<void> Function(AppLocalizations) job) =>
        _busy ? null : () => _run(job);
    return Column(
      key: const Key('invite-actions'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (slug != null) ...[
          SelectableText(
            tripInviteAddress(slug),
            key: const Key('invite-url'),
            style: const TextStyle(color: AmaterasuColors.textPrimary),
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
        ],
        AmaterasuActionGrid(
          buttons: [
            AmaterasuButton.primary(
              key: const Key('invite-copy'),
              icon: Icons.copy_rounded,
              label: l10n.tripTravellersCopyInvite,
              onPressed: go(_copy),
            ),
            AmaterasuButton.secondary(
              key: const Key('invite-share'),
              icon: Icons.share_rounded,
              label: l10n.tripTravellersShareInvite,
              onPressed: go(_share),
            ),
            if (slug != null) ...[
              AmaterasuButton.secondary(
                key: const Key('invite-regenerate'),
                icon: Icons.autorenew_rounded,
                label: l10n.tripTravellersRegenerateInvite,
                onPressed: go(_regenerate),
              ),
              AmaterasuButton.destructive(
                key: const Key('invite-revoke'),
                icon: Icons.link_off_rounded,
                label: l10n.tripTravellersRevokeInvite,
                onPressed: go(_revoke),
              ),
            ],
          ],
        ),
        if (old == true && slug == null) ...[
          const SizedBox(height: AmaterasuSpacing.md),
          Text(
            l10n.tripInviteOldActive,
            key: const Key('invite-old-active'),
            style: const TextStyle(color: AmaterasuColors.accentAmber),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          AmaterasuButton.secondary(
            key: const Key('invite-old-off'),
            icon: Icons.link_off_rounded,
            label: l10n.tripInviteOldOff,
            onPressed: go(_oldOff),
          ),
        ],
      ],
    );
  }
}
