// Blocco "Link di sola lettura" (giro 11, J, 2.1.0; tavola
// LinkSolaLettura): si sceglie cosa mostrare (Itinerario, Alloggi e
// trasporti, Bucket list; Codici di prenotazione spento di serie), poi
// Copia e "Disattiva link". Spese e note non ci sono mai (lo decide il server).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/links/amaterasu_site_url.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_readable_links_repository.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_readable_link_row.dart';
import 'trip_readable_links_actions.dart';

class TripReadableViewBlock extends ConsumerStatefulWidget {
  const TripReadableViewBlock({
    super.key,
    required this.tripId,
    required this.links,
  });

  final String tripId;
  final TripReadableLinks links;

  @override
  ConsumerState<TripReadableViewBlock> createState() => _State();
}

class _State extends ConsumerState<TripReadableViewBlock> {
  late TripViewParts _parts = widget.links.viewParts;

  Widget _switch(String key, String label, bool value, TripViewParts next) =>
      SwitchListTile(
        key: Key('readable-view-$key'),
        contentPadding: EdgeInsets.zero,
        title: Text(label),
        value: value,
        onChanged: (_) => setState(() => _parts = next),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final repo = ref.read(tripReadableLinksRepositoryProvider);
    final tripId = widget.tripId;
    final view = widget.links.view;
    Future<void> run(Future<void> Function() action) =>
        runReadableLinkAction(context, ref, tripId, action);
    final p = _parts;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.readableLinksViewHint,
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        ),
        // Giro 11 (M, tavola LinkSolaLettura): "Cosa si vede" sopra le parti.
        AmaterasuGroupLabel(l10n.readableLinksWhatShows),
        _switch(
          'itinerary',
          l10n.readableLinksPartItinerary,
          p.itinerary,
          p.copyWith(itinerary: !p.itinerary),
        ),
        _switch(
          'stays',
          l10n.readableLinksPartStays,
          p.staysTransports,
          p.copyWith(staysTransports: !p.staysTransports),
        ),
        _switch(
          'bucket',
          l10n.readableLinksPartBucket,
          p.bucket,
          p.copyWith(bucket: !p.bucket),
        ),
        _switch(
          'codes',
          l10n.readableLinksPartCodes,
          p.bookingCodes,
          p.copyWith(bookingCodes: !p.bookingCodes),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        if (view != null) ...[
          TripReadableLinkRow(
            keyPrefix: 'readable-view',
            url: amaterasuSiteUrl('/vedi/$view'),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
        ],
        Wrap(
          spacing: AmaterasuSpacing.sm,
          runSpacing: AmaterasuSpacing.sm,
          children: [
            AmaterasuButton.primary(
              key: const Key('readable-view-create'),
              icon: Icons.visibility_rounded,
              label: view == null
                  ? l10n.readableLinksCreateView
                  : l10n.readableLinksNewView,
              onPressed: () =>
                  run(() => repo.create(tripId, 'view', parts: _parts)),
            ),
            if (view != null)
              AmaterasuButton.destructive(
                key: const Key('readable-view-off'),
                icon: Icons.link_off_rounded,
                label: l10n.readableLinksDisable,
                onPressed: () async {
                  if (!await confirmAmaterasuAction(
                    context,
                    title: l10n.readableLinksOffTitle,
                    body: l10n.readableLinksOffBody,
                    confirmLabel: l10n.readableLinksDisable,
                    destructive: true,
                    keyPrefix: 'readable-view-confirm',
                  )) {
                    return;
                  }
                  await run(() => repo.revoke(tripId, 'view'));
                },
              ),
          ],
        ),
      ],
    );
  }
}
