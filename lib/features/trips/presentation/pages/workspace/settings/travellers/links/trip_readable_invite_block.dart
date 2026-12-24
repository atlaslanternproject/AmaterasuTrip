// Blocco "Invito leggibile" (giro 11, J, 2.1.0): link /invito/... con
// Copia, Rigenera e Revoca, e chi chiede di entrare con Approva / Rifiuta
// (solo lo username). Il vecchio invito /invite/... resta com'è.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/links/amaterasu_site_url.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_action_grid.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_readable_links_repository.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_readable_link_row.dart';
import 'trip_readable_links_actions.dart';

class TripReadableInviteBlock extends ConsumerWidget {
  const TripReadableInviteBlock({
    super.key,
    required this.tripId,
    required this.links,
  });

  final String tripId;
  final TripReadableLinks links;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final repo = ref.read(tripReadableLinksRepositoryProvider);
    Future<void> run(Future<void> Function() action) =>
        runReadableLinkAction(context, ref, tripId, action);
    final invite = links.invite;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.readableLinksInviteHint,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        if (invite == null)
          AmaterasuButton.primary(
            key: const Key('readable-invite-create'),
            icon: Icons.link_rounded,
            label: l10n.readableLinksCreateInvite,
            onPressed: () => run(() => repo.create(tripId, 'invite')),
          )
        else ...[
          TripReadableLinkRow(
            keyPrefix: 'readable-invite',
            url: amaterasuSiteUrl('/invito/$invite'),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          AmaterasuActionGrid(
            buttons: [
              AmaterasuButton.secondary(
                key: const Key('readable-invite-regenerate'),
                icon: Icons.refresh_rounded,
                label: l10n.readableLinksRegenerate,
                onPressed: () => run(() => repo.create(tripId, 'invite')),
              ),
              AmaterasuButton.destructive(
                key: const Key('readable-invite-revoke'),
                icon: Icons.link_off_rounded,
                label: l10n.readableLinksRevoke,
                onPressed: () async {
                  if (!await confirmAmaterasuAction(
                    context,
                    title: l10n.readableLinksOffTitle,
                    body: l10n.readableLinksOffBody,
                    confirmLabel: l10n.readableLinksRevoke,
                    destructive: true,
                    keyPrefix: 'readable-invite-off',
                  )) {
                    return;
                  }
                  await run(() => repo.revoke(tripId, 'invite'));
                },
              ),
            ],
          ),
        ],
        const SizedBox(height: AmaterasuSpacing.md),
        Text(
          l10n.readableLinksRequestsTitle,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (links.requests.isEmpty)
          Text(
            l10n.readableLinksNoRequests,
            style: const TextStyle(color: AmaterasuColors.textMuted),
          ),
        for (final r in links.requests)
          Padding(
            key: Key('readable-request-${r.uid}'),
            padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '@${r.username}',
                  style: const TextStyle(color: AmaterasuColors.textPrimary),
                ),
                const SizedBox(height: AmaterasuSpacing.xs),
                AmaterasuActionGrid(
                  buttons: [
                    AmaterasuButton.primary(
                      key: Key('readable-approve-${r.uid}'),
                      icon: Icons.check_rounded,
                      label: l10n.readableLinksApprove,
                      onPressed: () =>
                          run(() => repo.decide(tripId, r.uid, approve: true)),
                    ),
                    AmaterasuButton.secondary(
                      key: Key('readable-reject-${r.uid}'),
                      icon: Icons.close_rounded,
                      label: l10n.readableLinksReject,
                      onPressed: () =>
                          run(() => repo.decide(tripId, r.uid, approve: false)),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
