// Stato dei link leggibili per la pagina dell'Organizzatore (giro 11, J):
// invito e sola lettura attivi (con le parti scelte) e le richieste di
// entrare in attesa, con lo username di chi chiede (mai il nome completo).

import {getFirestore} from "firebase-admin/firestore";
import {onCall} from "firebase-functions/v2/https";
import {noteAppCheck} from "../shared/app-check-monitor";
import {organiserTrip} from "./link-access";

const db = getFirestore();

export const getReadableLinks = onCall(async (request) => {
  noteAppCheck(request);
  const {tripId} = await organiserTrip(request, "invite");
  const index =
    (await db.collection("readableLinkIndex").doc(tripId).get()).data() ?? {};
  const view = typeof index.view === "string" ?
    (await db.collection("readableLinks").doc(index.view).get()).data() :
    undefined;
  const pending = await db.collection("tripJoinRequests")
    .where("tripId", "==", tripId)
    .limit(50)
    .get();
  const requests = await Promise.all(pending.docs.map(async (doc) => {
    const uid = String(doc.data().uid ?? "");
    const profile = (await db.collection("viaggiatori").doc(uid).get()).data();
    return {
      uid,
      username: typeof profile?.username === "string" ? profile.username : "",
      createdAt: doc.data().createdAt?.toMillis?.() ?? null,
    };
  }));
  return {
    invite: typeof index.invite === "string" ? index.invite : null,
    view: typeof index.view === "string" ?
      {slug: index.view, parts: view?.parts ?? null} :
      null,
    requests,
  };
});
