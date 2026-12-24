// Apre un link di sola lettura (/vedi/giappone-2027-luna-verde-42) senza
// account (giro 11, J, 2.1.0). Il server sceglie cosa mostrare: mai spese
// o note. Dopo 10 link sbagliati in un'ora dallo stesso indirizzo si ferma.

import {getFirestore} from "firebase-admin/firestore";
import {HttpsError, onCall} from "firebase-functions/v2/https";
import {noteAppCheck} from "../shared/app-check-monitor";
import {viewPartsOf} from "./link-access";
import {
  attemptKey, isLinkSlug, noteWrongAttempt, tooManyAttempts,
} from "./link-helpers";
import {pick, tripViewData} from "./trip-view-data";

const db = getFirestore();

export const getTripView = onCall(async (request) => {
  noteAppCheck(request);
  const ip = request.rawRequest?.ip ?? "unknown";
  const key = attemptKey(`ip:${ip}`);
  if (await tooManyAttempts(key)) {
    throw new HttpsError("resource-exhausted", "Too many attempts.");
  }
  const slug = request.data?.slug;
  const link = isLinkSlug(slug) ?
    (await db.collection("readableLinks").doc(slug).get()).data() :
    undefined;
  if (link?.kind !== "view" || link?.status !== "active") {
    await noteWrongAttempt(key);
    throw new HttpsError("not-found", "Link not found.");
  }
  const tripId = String(link.tripId);
  const trip = (await db.collection("trips").doc(tripId).get()).data();
  if (trip == null) throw new HttpsError("not-found", "Link not found.");
  const parts = viewPartsOf(link.parts);
  return {
    trip: pick(trip, ["name", "destination", "startDate", "endDate"]),
    parts,
    ...(await tripViewData(tripId, parts)),
  };
});
