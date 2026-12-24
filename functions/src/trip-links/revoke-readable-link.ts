// Disattiva un link leggibile (giro 11, J, 2.1.0): "Disattiva link" del
// link di sola lettura o revoca dell'invito leggibile. Solo l'Organizzatore.

import {FieldValue, getFirestore} from "firebase-admin/firestore";
import {onCall} from "firebase-functions/v2/https";
import {noteAppCheck} from "../shared/app-check-monitor";
import {linkKindOf, organiserTrip} from "./link-access";

const db = getFirestore();

export const revokeReadableLink = onCall(async (request) => {
  noteAppCheck(request);
  const kind = linkKindOf(request.data?.kind);
  const {tripId} = await organiserTrip(
    request,
    kind === "invite" ? "invite" : "tripSettings",
  );
  const indexRef = db.collection("readableLinkIndex").doc(tripId);
  await db.runTransaction(async (tx) => {
    const old = (await tx.get(indexRef)).data()?.[kind];
    if (typeof old === "string") {
      tx.set(db.collection("readableLinks").doc(old), {
        status: "revoked",
        updatedAt: FieldValue.serverTimestamp(),
      }, {merge: true});
    }
    tx.set(indexRef, {[kind]: FieldValue.delete()}, {merge: true});
  });
  return {revoked: true};
});
