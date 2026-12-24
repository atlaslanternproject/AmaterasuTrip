// Tabella unica dei permessi nel viaggio (giro 11, G, 2.1.0): la stessa di
// shared/trip-permissions.json, delle functions e delle regole (un test le
// confronta). Qui anche come i permessi delle pagine diventano azioni.

import 'trip_access.dart';

/// The actions of the table, with the names of the JSON file.
enum TripAction {
  view,
  addEdit,
  deleteOwn,
  deleteOthers,
  addExpense,
  decideExpenseChanges,
  invite,
  changeRoles,
  tripSettings,
  closeDeleteTrip,
  exportReport,
}

const _all = {TripRole.owner, TripRole.traveler, TripRole.viewer};
const _editors = {TripRole.owner, TripRole.traveler};
const _organizer = {TripRole.owner};

/// Who may do each action (owner = Organizzatore, traveler = Può
/// modificare, viewer = Solo lettura).
const Map<TripAction, Set<TripRole>> tripPermissionTable = {
  TripAction.view: _all,
  TripAction.addEdit: _editors,
  TripAction.deleteOwn: _editors,
  TripAction.deleteOthers: _organizer,
  TripAction.addExpense: _editors,
  TripAction.decideExpenseChanges: _organizer,
  TripAction.invite: _organizer,
  TripAction.changeRoles: _organizer,
  TripAction.tripSettings: _organizer,
  TripAction.closeDeleteTrip: _organizer,
  TripAction.exportReport: _all,
};

/// The name of a role in the JSON file.
String tripRoleTableName(TripRole role) => switch (role) {
  TripRole.owner => 'organizer',
  TripRole.traveler => 'editor',
  TripRole.viewer => 'viewer',
};

/// The action behind a permission of the settings pages; null = any
/// member (e.g. duplicating the trip).
TripAction? tripActionOf(TripPermission permission) => switch (permission) {
  TripPermission.viewSettings ||
  TripPermission.viewInformation ||
  TripPermission.viewTravellers ||
  TripPermission.viewNotifications ||
  TripPermission.viewPrivacy ||
  TripPermission.viewManagement => TripAction.view,
  TripPermission.editInformation ||
  TripPermission.manageCover ||
  TripPermission.manageNotifications ||
  TripPermission.managePrivacy => TripAction.tripSettings,
  TripPermission.manageTravellers ||
  TripPermission.manageInvitations => TripAction.invite,
  TripPermission.manageRoles => TripAction.changeRoles,
  TripPermission.manageArchive ||
  TripPermission.manageStatus ||
  TripPermission.deleteTrip => TripAction.closeDeleteTrip,
  TripPermission.exportTrip => TripAction.exportReport,
  TripPermission.duplicateTrip => null,
};
