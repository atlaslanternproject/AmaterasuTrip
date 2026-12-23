// Passaggio del ruolo di Organizzatore (giro 11, G, 2.1.0): il viaggio ha
// sempre UN solo Organizzatore; lo passa a un altro viaggiatore (che esce
// da "Solo lettura") e diventa "Puo' modificare". Deve farlo prima di
// uscire dal viaggio (removeTripMember ferma l'Organizzatore).

import {FieldValue, getFirestore} from "firebase-admin/firestore";
import {HttpsError, onCall} from "firebase-functions/v2/https";
import {noteAppCheck} from "../shared/app-check-monitor";
import {tripRoleOf} from "../shared/trip-permissions";

const db = getFirestore();

export const transferTripOwnership = onCall(async (request) => {
  noteAppCheck(request);
  const uid = request.auth?.uid;
  if (uid == null) {
    throw new HttpsError("unauthenticated", "Authentication is required.");
  }
  const tripId = request.data?.tripId;
  const targetUid = request.data?.targetUid;
  if (
    typeof tripId !== "string" || tripId.trim().length === 0 ||
    typeof targetUid !== "string" || targetUid.trim().length === 0
  ) {
    throw new HttpsError(
      "invalid-argument", "tripId and targetUid are required.",
    );
  }
  const target = targetUid.trim();
  const tripRef = db.collection("trips").doc(tripId.trim());
  await db.runTransaction(async (tx) => {
    const trip = await tx.get(tripRef);
    if (!trip.exists) throw new HttpsError("not-found", "Trip not found.");
    const data = trip.data();
    if (tripRoleOf(data, uid) !== "organizer") {
      throw new HttpsError(
        "permission-denied", "Only the organiser can pass the role.",
      );
    }
    if (target === uid || tripRoleOf(data, target) == null) {
      throw new HttpsError("not-found", "Trip member not found.");
    }
    tx.update(tripRef, {
      ownerUid: target,
      // The old organiser stays in the trip, as "Puo' modificare".
      memberUids: FieldValue.arrayUnion(uid),
      viewerUids: FieldValue.arrayRemove(target),
      updatedAt: FieldValue.serverTimestamp(),
    });
    tx.set(
      tripRef.collection("members").doc(target),
      {uid: target, role: "admin"},
      {merge: true},
    );
    tx.set(
      tripRef.collection("members").doc(uid),
      {uid, role: "traveler"},
      {merge: true},
    );
  });
  return {tripId, ownerUid: target};
});
