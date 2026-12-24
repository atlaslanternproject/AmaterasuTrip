// L'Organizzatore approva o rifiuta chi ha chiesto di entrare con un invito
// leggibile (giro 11, J, 2.1.0). Approvato = viaggiatore "Puo' modificare",
// come con il vecchio invito; la richiesta poi sparisce.

import {FieldValue, getFirestore} from "firebase-admin/firestore";
import {HttpsError, onCall} from "firebase-functions/v2/https";
import {noteAppCheck} from "../shared/app-check-monitor";
import {organiserTrip} from "./link-access";

const db = getFirestore();

export const decideTripJoin = onCall(async (request) => {
  noteAppCheck(request);
  const {tripId} = await organiserTrip(request, "invite");
  const targetUid = request.data?.targetUid;
  const approve = request.data?.approve;
  if (typeof targetUid !== "string" || typeof approve !== "boolean") {
    throw new HttpsError("invalid-argument", "targetUid and approve needed.");
  }
  const requestRef =
    db.collection("tripJoinRequests").doc(`${tripId}_${targetUid}`);
  const tripRef = db.collection("trips").doc(tripId);
  const memberRef = tripRef.collection("members").doc(targetUid);
  await db.runTransaction(async (tx) => {
    const [joinSnap, memberSnap] = await Promise.all([
      tx.get(requestRef),
      tx.get(memberRef),
    ]);
    if (!joinSnap.exists) {
      throw new HttpsError("not-found", "Request not found.");
    }
    if (approve && !memberSnap.exists) {
      tx.update(tripRef, {
        memberUids: FieldValue.arrayUnion(targetUid),
        updatedAt: FieldValue.serverTimestamp(),
      });
      tx.set(memberRef, {
        uid: targetUid,
        role: "traveler",
        joinedAt: FieldValue.serverTimestamp(),
      });
    }
    tx.delete(requestRef);
  });
  return {approved: approve};
});
