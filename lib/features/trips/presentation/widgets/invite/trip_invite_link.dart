// Invito al viaggio (giro 15, 2.1.4): un solo invito, quello leggibile
// (/invito/...). Copiare o condividere riusa l'invito che c'è; si crea solo
// se manca e cambia solo con Rigenera. Rigenera e Revoca spengono anche il
// vecchio link /invite/ (createTripInvite non si usa più).

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/links/amaterasu_site_url.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The address of the readable invite [slug].
String tripInviteAddress(String slug) => amaterasuSiteUrl('/invito/$slug');

/// True when the old /invite/ link of [tripId] is still on.
final tripOldInviteActiveProvider = FutureProvider.autoDispose
    .family<bool, String>((ref, tripId) async {
      final status = await ref
          .watch(tripInviteRepositoryProvider)
          .getTripInviteStatus(tripId: tripId);
      return status == TripInviteStatus.active;
    });

/// The invite of [tripId]: the one there is, or a new one if none.
Future<String> ensureTripInvite(WidgetRef ref, String tripId) async {
  final links = await ref.read(tripReadableLinksProvider(tripId).future);
  final known = links.invite;
  if (known != null) return tripInviteAddress(known);
  final slug = await ref
      .read(tripReadableLinksRepositoryProvider)
      .create(tripId, 'invite');
  ref.invalidate(tripReadableLinksProvider(tripId));
  return tripInviteAddress(slug);
}

/// Switches the old /invite/ link off (nothing to do when it is off).
Future<void> switchOffOldInvite(WidgetRef ref, String tripId) async {
  await ref.read(tripInviteRepositoryProvider).revokeTripInvite(tripId: tripId);
  ref.invalidate(tripOldInviteActiveProvider(tripId));
}

/// Copies [url] and says so.
Future<void> copyTripInvite(BuildContext context, String url) async {
  final l10n = AppLocalizations.of(context)!;
  try {
    await Clipboard.setData(ClipboardData(text: url));
  } catch (_) {
    // Giro 20 (punto 26): the link is made, only the copy failed.
    if (!amaterasuPulsantiVeriEnabled) rethrow;
    if (context.mounted) {
      showAmaterasuMessage(context, l10n.tripInviteNotCopied);
    }
    return;
  }
  if (context.mounted) {
    showAmaterasuMessage(context, l10n.tripTravellersInviteCopied);
  }
}

/// Shares [url]; on the web it is copied.
Future<void> shareTripInvite(
  BuildContext context,
  String url,
  String tripName,
) async {
  final l10n = AppLocalizations.of(context)!;
  if (kIsWeb) return copyTripInvite(context, url);
  await SharePlus.instance.share(
    ShareParams(
      subject: l10n.tripCreatedInviteShareSubject(tripName),
      text: l10n.tripCreatedInviteShareText(tripName, url),
    ),
  );
}
