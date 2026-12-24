// Controlli comuni delle functions dei link leggibili (giro 11, J): utente
// collegato, viaggio esistente e permesso dell'Organizzatore dalla tabella
// unica; parti mostrate nel link di sola lettura.

import {getFirestore} from "firebase-admin/firestore";
import {CallableRequest, HttpsError} from "firebase-functions/v2/https";
import {TripAction, tripCan} from "../shared/trip-permissions";
import {ReadableLinkKind} from "./link-helpers";

export type ViewParts = {
  itinerary: boolean;
  staysTransports: boolean;
  bucket: boolean;
  bookingCodes: boolean;
};

/**
 * The signed-in organiser and the trip, or an error.
 *
 * @param {CallableRequest} request Callable request with data.tripId.
 * @param {TripAction} action Action of the permissions table.
 * @return {Promise<Object>} uid, tripId and trip data.
 */
export async function organiserTrip(
  request: CallableRequest,
  action: TripAction,
): Promise<{uid: string; tripId: string; trip: Record<string, unknown>}> {
  const uid = request.auth?.uid;
  if (uid == null) {
    throw new HttpsError("unauthenticated", "Authentication is required.");
  }
  const tripId = request.data?.tripId;
  if (typeof tripId !== "string" || !/^[A-Za-z0-9_-]{1,128}$/.test(tripId)) {
    throw new HttpsError("invalid-argument", "A valid tripId is required.");
  }
  const snap = await getFirestore().collection("trips").doc(tripId).get();
  if (!snap.exists) throw new HttpsError("not-found", "Trip not found.");
  const trip = snap.data() ?? {};
  if (!tripCan(trip, uid, action)) {
    throw new HttpsError(
      "permission-denied",
      "Only the organiser can manage these links.",
    );
  }
  return {uid, tripId, trip};
}

/**
 * The action needed to manage a kind of link.
 *
 * @param {unknown} kind Value from the request.
 * @return {ReadableLinkKind} invite or view.
 */
export function linkKindOf(kind: unknown): ReadableLinkKind {
  if (kind === "invite" || kind === "view") return kind;
  throw new HttpsError("invalid-argument", "kind must be invite or view.");
}

/**
 * Parts of a view link; booking codes off unless asked.
 *
 * @param {unknown} value Value from the request.
 * @return {ViewParts} Clean parts.
 */
export function viewPartsOf(value: unknown): ViewParts {
  const v = (value ?? {}) as Record<string, unknown>;
  return {
    itinerary: v.itinerary !== false,
    staysTransports: v.staysTransports !== false,
    bucket: v.bucket !== false,
    bookingCodes: v.bookingCodes === true,
  };
}
