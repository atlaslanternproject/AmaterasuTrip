// Cambio di ruolo di un viaggiatore (giro 11, G, 2.1.0): solo
// l'Organizzatore, tra "Puo' modificare" (editor) e "Solo lettura"
// (viewer). Il ruolo vive in viewerUids del viaggio (chi manca = editor) e,
// per l'elenco dei viaggiatori, nel documento members/{uid}.

import {FieldValue, getFirestore} from "firebase-admin/firestore";
import {HttpsError, onCall} from "firebase-functions/v2/https";
import {noteAppCheck} from "../shared/app-check-monitor";
import {tripCan} from "../shared/trip-permissions";

const db = getFirestore();

export const setTripMemberRole = onCall(async (request) => {
  noteAppCheck(request);
  const uid = request.auth?.uid;
  if (uid == null) {
    throw new HttpsError("unauthenticated", "Authentication is required.");
  }
  const tripId = request.data?.tripId;
  const targetUid = request.data?.targetUid;
  const role = request.data?.role;
  if (
    typeof tripId !== "string" || tripId.trim().length === 0 ||
    typeof targetUid !== "string" || targetUid.trim().length === 0 ||
    (role !== "editor" && role !== "viewer")
  ) {
    throw new HttpsError(
      "invalid-argument", "tripId, targetUid and role are required.",
    );
  }
  const tripRef = db.collection("trips").doc(tripId.trim());
  const memberRef = tripRef.collection("members").doc(targetUid.trim());
  await db.runTransaction(async (tx) => {
    const trip = await tx.get(tripRef);
    if (!trip.exists) throw new HttpsError("not-found", "Trip not found.");
    const data = trip.data();
    if (!tripCan(data, uid, "changeRoles")) {
      throw new HttpsError(
        "permission-denied", "Only the organiser can change roles.",
      );
    }
    const target = targetUid.trim();
    if (data?.ownerUid === target) {
      throw new HttpsError(
        "failed-precondition", "The organiser role is passed, not changed.",
      );
    }
    const members = data?.memberUids;
    if (!Array.isArray(members) || !members.includes(target)) {
      throw new HttpsError("not-found", "Trip member not found.");
    }
    tx.update(tripRef, {
      viewerUids: role === "viewer" ?
        FieldValue.arrayUnion(target) :
        FieldValue.arrayRemove(target),
      updatedAt: FieldValue.serverTimestamp(),
    });
    tx.set(
      memberRef,
      {role: role === "viewer" ? "viewer" : "traveler"},
      {merge: true},
    );
  });
  return {tripId, targetUid, role};
});
