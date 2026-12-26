// Chi chiede di entrare (giro 15, 2.1.4): in cima a Viaggiatori, solo per
// l'Organizzatore, "@username chiede di entrare" con Approva e Rifiuta. Si
// legge una volta all'apertura della pagina (niente controlli continui).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_action_grid.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripJoinRequests extends ConsumerWidget {
  const TripJoinRequests({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final requests =
        ref.watch(tripReadableLinksProvider(tripId)).asData?.value.requests ??
        const [];
    if (requests.isEmpty) return const SizedBox.shrink();
    Future<void> decide(String uid, bool approve) async {
      try {
        await ref
            .read(tripReadableLinksRepositoryProvider)
            .decide(tripId, uid, approve: approve);
      } catch (_) {
        if (context.mounted) {
          showAmaterasuMessage(context, l10n.readableLinksError);
        }
      }
      ref.invalidate(tripReadableLinksProvider(tripId));
    }

    return Column(
      key: const Key('join-requests'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final r in requests)
          AmaterasuCardSurface(
            key: Key('join-request-${r.uid}'),
            today: AmaterasuCardLook.common(),
            margin: const EdgeInsets.only(bottom: AmaterasuSpacing.cardGap),
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.tripJoinAsks(r.username),
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.sm),
                AmaterasuActionGrid(
                  buttons: [
                    AmaterasuButton.primary(
                      key: Key('join-approve-${r.uid}'),
                      icon: Icons.check_rounded,
                      label: l10n.readableLinksApprove,
                      onPressed: () => decide(r.uid, true),
                    ),
                    AmaterasuButton.secondary(
                      key: Key('join-reject-${r.uid}'),
                      icon: Icons.close_rounded,
                      label: l10n.readableLinksReject,
                      onPressed: () => decide(r.uid, false),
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
