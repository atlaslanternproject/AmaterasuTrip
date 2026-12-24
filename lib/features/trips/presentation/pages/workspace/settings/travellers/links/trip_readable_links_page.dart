// Pagina "Link leggibili" dell'Organizzatore (giro 11, J, 2.1.0): invito
// leggibile con le richieste di entrare e link di sola lettura. Si apre da
// Viaggiatori. Tutto passa dalle functions del blocco J.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_error_box.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_frame.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_header.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_readable_invite_block.dart';
import 'trip_readable_view_block.dart';

class TripReadableLinksPage extends ConsumerWidget {
  const TripReadableLinksPage({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(tripReadableLinksProvider(tripId));
    Widget title(String text) => Padding(
      padding: const EdgeInsets.only(
        top: AmaterasuSpacing.lg,
        bottom: AmaterasuSpacing.sm,
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AmaterasuColors.textPrimary,
          fontSize: AmaterasuTextSize.title,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
    return Scaffold(
      body: AmaterasuPageFrame(
        kind: AmaterasuPageKind.list,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AmaterasuPageHeader(
              title: l10n.readableLinksOpen,
              onBack: () => context.go('/trips/$tripId/more/travellers'),
            ),
            Expanded(
              child: async.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => Padding(
                  padding: const EdgeInsets.all(AmaterasuSpacing.md),
                  child: AmaterasuErrorBox(
                    message: l10n.readableLinksError,
                    onRetry: () =>
                        ref.invalidate(tripReadableLinksProvider(tripId)),
                  ),
                ),
                data: (links) => ListView(
                  key: const Key('readable-links'),
                  padding: const EdgeInsets.all(AmaterasuSpacing.md),
                  children: [
                    title(l10n.readableLinksInviteTitle),
                    TripReadableInviteBlock(tripId: tripId, links: links),
                    title(l10n.readableLinksViewTitle),
                    TripReadableViewBlock(
                      key: ValueKey(links.view),
                      tripId: tripId,
                      links: links,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
