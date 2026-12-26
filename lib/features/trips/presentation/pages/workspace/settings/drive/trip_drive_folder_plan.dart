// Cartella Drive (giro 18): dallo stato della cartella decide l'aspetto
// dell'icona, l'unico pulsante principale e le altre azioni in righe, mai
// due volte la stessa. Funzioni pure, provate da trip_drive_folder_test.

import 'package:amaterasutrip/features/trips/data/services/trip_archive_management_service.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// How the status icon looks: tick, amber warning, struck/red or none.
enum TripDriveFolderLook { ok, warning, broken, none }

/// What a button of the page does.
enum TripDriveFolderAction { open, reconnect, choose, verify, change }

class TripDriveFolderPlan {
  const TripDriveFolderPlan(this.look, this.primary, this.rows);
  final TripDriveFolderLook look;
  final TripDriveFolderAction primary;
  final List<TripDriveFolderAction> rows;
}

/// The plan for a trip folder: [linked] when a folder is saved, [google]
/// when it is on Google Drive, [checking] while the check runs.
TripDriveFolderPlan tripDriveFolderPlan({
  required bool linked,
  required bool google,
  required TripArchiveStatus status,
  bool checking = false,
}) {
  const none = TripDriveFolderLook.none;
  const warn = TripDriveFolderLook.warning;
  const broken = TripDriveFolderLook.broken;
  const open = TripDriveFolderAction.open;
  const verify = TripDriveFolderAction.verify;
  const change = TripDriveFolderAction.change;
  const choose = TripDriveFolderAction.choose;
  if (!linked) return const TripDriveFolderPlan(none, choose, []);
  if (!google) return const TripDriveFolderPlan(warn, choose, []);
  if (checking) return const TripDriveFolderPlan(warn, open, [verify, change]);
  return switch (status) {
    TripArchiveStatus.available => const TripDriveFolderPlan(
      TripDriveFolderLook.ok,
      open,
      [verify, change],
    ),
    TripArchiveStatus.authorizationRequired => const TripDriveFolderPlan(
      warn,
      TripDriveFolderAction.reconnect,
      [verify, change],
    ),
    TripArchiveStatus.inaccessible => const TripDriveFolderPlan(
      broken,
      TripDriveFolderAction.reconnect,
      [verify, change],
    ),
    TripArchiveStatus.notFound => const TripDriveFolderPlan(broken, choose, [
      verify,
    ]),
    _ => const TripDriveFolderPlan(warn, open, [verify, change]),
  };
}

/// The status line under the folder name.
String tripDriveFolderStatusText(
  AppLocalizations l10n, {
  required bool linked,
  required bool google,
  required TripArchiveStatus status,
  bool checking = false,
}) {
  if (!linked) return l10n.tripDriveFolderNone;
  if (!google) return l10n.tripDriveFolderUnsupported;
  if (checking) return l10n.tripDriveFolderChecking;
  return switch (status) {
    TripArchiveStatus.available => l10n.tripDriveFolderOk,
    TripArchiveStatus.unchecked => l10n.tripDriveFolderUnchecked,
    TripArchiveStatus.authorizationRequired =>
      l10n.tripDriveFolderNeedsPermission,
    TripArchiveStatus.inaccessible => l10n.tripDriveFolderNoAccess,
    TripArchiveStatus.notFound => l10n.tripDriveFolderNotFound,
    TripArchiveStatus.insufficientSpace => l10n.tripDriveFolderNoSpace,
    TripArchiveStatus.networkUnavailable => l10n.tripDriveFolderOffline,
    TripArchiveStatus.error => l10n.tripDriveFolderError,
  };
}
