// Ruoli e permessi nel viaggio (proprietario, viaggiatore) e cosa può fare ciascuno.
// Giro 11 (G, 2.1.0), con amaterasuRuoliEnabled: anche "Solo lettura"
// (viewer) e i permessi dalla tabella unica (trip_permission_table.dart).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'trip_permission_table.dart';

enum TripRole { owner, traveler, viewer }

enum TripPermission {
  viewSettings,

  viewInformation,
  editInformation,
  manageCover,

  viewTravellers,
  manageTravellers,
  manageInvitations,

  viewNotifications,
  manageNotifications,

  viewPrivacy,
  managePrivacy,
  manageRoles,

  viewManagement,
  manageArchive,
  manageStatus,
  exportTrip,
  duplicateTrip,
  deleteTrip,
}

class TripAccess {
  const TripAccess({required this.role});

  final TripRole role;

  bool get isOwner => role == TripRole.owner;

  bool get isTraveler => role == TripRole.traveler;

  bool can(TripPermission permission) {
    return TripAccessPolicy.can(role: role, permission: permission);
  }

  /// Giro 11 (G): an action of the table; without the roles every member
  /// may do everything but delete the trip, as before.
  bool canDo(TripAction action) => amaterasuRuoliEnabled
      ? tripPermissionTable[action]!.contains(role)
      : action != TripAction.closeDeleteTrip || isOwner;
}

abstract final class TripAccessPolicy {
  static TripRole? roleFor({
    required String ownerUid,
    required List<String> memberUids,
    required String userUid,
    List<String> viewerUids = const [],
  }) {
    if (ownerUid == userUid) {
      return TripRole.owner;
    }

    if (memberUids.contains(userUid)) {
      return amaterasuRuoliEnabled && viewerUids.contains(userUid)
          ? TripRole.viewer
          : TripRole.traveler;
    }

    return null;
  }

  static bool can({
    required TripRole role,
    required TripPermission permission,
  }) {
    // Phase iniziale:
    // Solo OWNER puo' eliminare il viaggio.
    //
    // La matrice definitiva verrà modificata soltanto qui.
    if (amaterasuRuoliEnabled) {
      final action = tripActionOf(permission);
      return action == null || tripPermissionTable[action]!.contains(role);
    }
    switch (role) {
      case TripRole.owner:
        return true;
      case TripRole.traveler:
      case TripRole.viewer:
        return permission != TripPermission.deleteTrip;
    }
  }
}
