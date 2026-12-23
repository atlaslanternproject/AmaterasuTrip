// Crea o rigenera un link leggibile (giro 11, J, 2.1.0): invito
// (/invito/giappone-2027-volpe-blu) o sola lettura (/vedi/...). Solo
// l'Organizzatore. Il link vecchio dello stesso tipo smette di funzionare.

import {FieldValue, getFirestore} from "firebase-admin/firestore";
import {HttpsError, onCall} from "firebase-functions/v2/https";
import {noteAppCheck} from "../shared/app-check-monitor";
import {linkKindOf, organiserTrip, viewPartsOf} from "./link-access";
import {linkPrefix, makeLinkSlug} from "./link-helpers";

const db = getFirestore();

export const createReadableLink = onCall(async (request) => {
  noteAppCheck(request);
  const kind = linkKindOf(request.data?.kind);
  const {uid, tripId, trip} = await organiserTrip(
    request,
    kind === "invite" ? "invite" : "tripSettings",
  );
  const prefix = linkPrefix(String(trip.name ?? ""));
  const indexRef = db.collection("readableLinkIndex").doc(tripId);
  const slug = await db.runTransaction(async (tx) => {
    const index = (await tx.get(indexRef)).data() ?? {};
    let chosen: string | null = null;
    for (let i = 0; i < 8 && chosen == null; i++) {
      const candidate = makeLinkSlug(prefix, kind);
      const taken = await tx.get(db.collection("readableLinks").doc(candidate));
      if (!taken.exists) chosen = candidate;
    }
    if (chosen == null) {
      throw new HttpsError("aborted", "Try again.");
    }
    const old = index[kind];
    if (typeof old === "string") {
      tx.set(db.collection("readableLinks").doc(old), {
        status: "revoked",
        updatedAt: FieldValue.serverTimestamp(),
      }, {merge: true});
    }
    tx.set(db.collection("readableLinks").doc(chosen), {
      kind,
      tripId,
      status: "active",
      createdByUid: uid,
      createdAt: FieldValue.serverTimestamp(),
      ...(kind === "view" ? {parts: viewPartsOf(request.data?.parts)} : {}),
    });
    tx.set(indexRef, {[kind]: chosen}, {merge: true});
    return chosen;
  });
  return {slug};
});
