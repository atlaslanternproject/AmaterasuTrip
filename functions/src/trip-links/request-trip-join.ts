// Chi apre un invito leggibile chiede di entrare (giro 11, J, 2.1.0): serve
// un account con email verificata, l'Organizzatore approva. Le parole da
// sole si indovinano: dopo 10 tentativi sbagliati in un'ora ci si ferma.

import {FieldValue, getFirestore} from "firebase-admin/firestore";
import {HttpsError, onCall} from "firebase-functions/v2/https";
import {noteAppCheck} from "../shared/app-check-monitor";
import {tripRoleOf} from "../shared/trip-permissions";
import {
  attemptKey, isLinkSlug, noteWrongAttempt, tooManyAttempts,
} from "./link-helpers";

const db = getFirestore();

export const requestTripJoin = onCall(async (request) => {
  noteAppCheck(request);
  const uid = request.auth?.uid;
  if (uid == null) {
    throw new HttpsError("unauthenticated", "Authentication is required.");
  }
  if (request.auth?.token.email_verified !== true) {
    throw new HttpsError(
      "failed-precondition",
      "A verified email address is required.",
    );
  }
  const key = attemptKey(`u:${uid}`);
  if (await tooManyAttempts(key)) {
    throw new HttpsError("resource-exhausted", "Too many attempts.");
  }
  const slug = request.data?.slug;
  const link = isLinkSlug(slug) ?
    (await db.collection("readableLinks").doc(slug).get()).data() :
    undefined;
  if (link?.kind !== "invite" || link?.status !== "active") {
    await noteWrongAttempt(key);
    throw new HttpsError("not-found", "Invitation not found.");
  }
  const tripId = String(link.tripId);
  const trip = (await db.collection("trips").doc(tripId).get()).data();
  if (trip == null) throw new HttpsError("not-found", "Trip not found.");
  if (tripRoleOf(trip, uid) != null) {
    throw new HttpsError("already-exists", "Already a member of this trip.");
  }
  await db.collection("tripJoinRequests").doc(`${tripId}_${uid}`).set({
    tripId,
    uid,
    slug,
    createdAt: FieldValue.serverTimestamp(),
  });
  return {
    requested: true,
    trip: {
      name: String(trip.name ?? ""),
      destination: String(trip.destination ?? ""),
    },
  };
});
