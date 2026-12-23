// Tabella unica dei permessi nel viaggio (giro 11, blocco G, 2.1.0): la
// stessa di shared/trip-permissions.json (un test le confronta). Il ruolo
// non va salvato per chi c'e' gia': chi manca da viewerUids puo' modificare.

export type TripRoleName = "organizer" | "editor" | "viewer";

export type TripAction =
  | "view"
  | "addEdit"
  | "deleteOwn"
  | "deleteOthers"
  | "addExpense"
  | "decideExpenseChanges"
  | "invite"
  | "changeRoles"
  | "tripSettings"
  | "closeDeleteTrip"
  | "exportReport";

const all: TripRoleName[] = ["organizer", "editor", "viewer"];
const editors: TripRoleName[] = ["organizer", "editor"];
const organizer: TripRoleName[] = ["organizer"];

export const tripPermissions: Record<TripAction, TripRoleName[]> = {
  view: all,
  addEdit: editors,
  deleteOwn: editors,
  deleteOthers: organizer,
  addExpense: editors,
  decideExpenseChanges: organizer,
  invite: organizer,
  changeRoles: organizer,
  tripSettings: organizer,
  closeDeleteTrip: organizer,
  exportReport: all,
};

/**
 * The role of a user in a trip, or null when not a member.
 *
 * @param {Object|undefined} tripData Trip document data.
 * @param {string} uid User identifier.
 * @return {TripRoleName|null} The role.
 */
export function tripRoleOf(
  tripData: {
    ownerUid?: unknown;
    memberUids?: unknown;
    viewerUids?: unknown;
  } | undefined,
  uid: string,
): TripRoleName | null {
  if (tripData?.ownerUid === uid) return "organizer";
  const members = tripData?.memberUids;
  if (!Array.isArray(members) || !members.includes(uid)) return null;
  const viewers = tripData?.viewerUids;
  return Array.isArray(viewers) && viewers.includes(uid) ?
    "viewer" :
    "editor";
}

/**
 * Whether the user may do [action] in the trip.
 *
 * @param {Object|undefined} tripData Trip document data.
 * @param {string} uid User identifier.
 * @param {TripAction} action The action.
 * @return {boolean} Allowed.
 */
export function tripCan(
  tripData: Parameters<typeof tripRoleOf>[0],
  uid: string,
  action: TripAction,
): boolean {
  const role = tripRoleOf(tripData, uid);
  return role != null && tripPermissions[action].includes(role);
}
