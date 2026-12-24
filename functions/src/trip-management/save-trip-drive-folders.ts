// Giro 12, blocco B (2.1.0): "saveTripDriveFolders" salva nel viaggio gli
// id delle sottocartelle Spese, Ricordi e Prenotazioni della cartella Drive
// (cloudArchive.subfolderIds). Solo l'Organizzatore. Così gli altri
// viaggiatori scelgono quelle cartelle nel Picker e non ne creano di doppie.

import {getFirestore} from "firebase-admin/firestore";
import {HttpsError, onCall} from "firebase-functions/v2/https";

import {tripCan} from "../shared/trip-permissions";
import {requireVerifiedUid} from "../shared/require-verified-uid";
import {validateDriveFolders} from "./trip-drive-folders-request";

const db = getFirestore();

export const saveTripDriveFolders = onCall(
  {region: "europe-west1"},
  async (request) => {
    const uid = requireVerifiedUid(request);
    const {tripId, folders} = validateDriveFolders(request.data);
    const tripRef = db.collection("trips").doc(tripId);
    return db.runTransaction(async (tx) => {
      const trip = await tx.get(tripRef);
      if (!trip.exists) throw new HttpsError("not-found", "Trip not found.");
      const data = trip.data() ?? {};
      if (!tripCan(data, uid, "tripSettings")) {
        throw new HttpsError(
          "permission-denied", "Only the organiser can do this.",
        );
      }
      const archive = data.cloudArchive;
      if (archive?.provider !== "google_drive" ||
          typeof archive?.folderId !== "string" ||
          archive.folderId.trim().length === 0) {
        throw new HttpsError("failed-precondition", "No Drive folder.");
      }
      if (Object.values(folders).includes(archive.folderId)) {
        throw new HttpsError("invalid-argument", "Invalid Drive folders.");
      }
      tx.update(tripRef, {"cloudArchive.subfolderIds": folders});
      return {saved: true};
    });
  },
);
