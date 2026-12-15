// Pannello "Vicino a te" della Mappa (tavola DuranteMappa, dietro
// amaterasuPhasesV2Enabled): dopo il tocco su "Vicino a me" chiede la
// posizione al browser e mostra i luoghi più vicini con i minuti a piedi;
// "Vai" apre il percorso in Google Maps (l'app non è un navigatore).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/core/location/amaterasu_device_position.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_map_near.dart';
import 'trip_map_point.dart';

Future<void> showTripMapNear(
  BuildContext context,
  List<TripMapPoint> points, {
  Future<(double, double)?> Function() position = amaterasuDevicePosition,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final here = await position();
  if (!context.mounted) return;
  if (here == null) {
    showAmaterasuMessage(context, l10n.mapNearNoPosition);
    return;
  }
  final near = tripMapNearest(points, here.$1, here.$2);
  await showAmaterasuSheet<void>(
    context,
    builder: (sheet) => Padding(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      child: Column(
        key: const Key('map-near'),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.mapNearYou,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (near.isEmpty)
            Text(
              l10n.mapNearEmpty,
              style: const TextStyle(color: AmaterasuColors.textSecondary),
            ),
          for (final (p, metres) in near)
            ListTile(
              key: Key('map-near-${p.id}'),
              contentPadding: EdgeInsets.zero,
              title: Text(
                p.title,
                style: const TextStyle(color: AmaterasuColors.textPrimary),
              ),
              subtitle: Text(
                [
                  if (p.section == TripSearchSection.bucketList)
                    l10n.mapNearFromBucket,
                  l10n.mapNearWalk(tripMapWalkMinutes(metres)),
                ].join(' · '),
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
              trailing: TextButton(
                onPressed: () => AmaterasuLinkOpener.openMaps(
                  sheet,
                  AmaterasuWebLink.directionsToPosition(
                    p.place.latitude!,
                    p.place.longitude!,
                  ),
                  failedMessage: l10n.commonLinkOpenFailed,
                ),
                child: Text(l10n.mapNearGo),
              ),
            ),
        ],
      ),
    ),
  );
}
