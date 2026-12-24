import {createHash} from "crypto";

import {tripCan} from "../shared/trip-permissions";

/**
 * Creates the SHA-256 hash stored for an invitation token.
 *
 * @param {string} token Raw invitation token.
 * @return {string} SHA-256 hexadecimal hash.
 */
export function hashInviteToken(token: string): string {
  return createHash("sha256").update(token).digest("hex");
}

/**
 * Checks whether a trip member can manage invitation links.
 *
 * Client permissions are exposed through TripAccessPolicy.
 * Cloud Functions enforce the same current membership rule
 * because client-side checks are not a security boundary.
 *
 * @param {Object|undefined} tripData Trip document data.
 * @param {string} uid Authenticated user UID.
 * @return {boolean} Whether the member can manage invitations.
 */
export function canManageTripInvitations(
  tripData: {
    ownerUid?: unknown;
    memberUids?: unknown;
    viewerUids?: unknown;
  } | undefined,
  uid: string,
): boolean {
  // Giro 11 (G, 2.1.0): only the organiser creates and revokes links.
  return tripCan(tripData, uid, "invite");
}

/**
 * Whether a member may read the state of the invitation link (any
 * member: the 2.0.1 app reads it on the Travellers page).
 *
 * @param {Object|undefined} tripData Trip document data.
 * @param {string} uid Authenticated user UID.
 * @return {boolean} Whether the user is a member.
 */
export function canReadTripInviteStatus(
  tripData: Parameters<typeof tripCan>[0],
  uid: string,
): boolean {
  return tripCan(tripData, uid, "view");
}
