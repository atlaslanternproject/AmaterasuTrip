/* eslint-disable require-jsdoc, valid-jsdoc */
import {
  FieldPath,
  FieldValue,
  Firestore,
  getFirestore,
} from "firebase-admin/firestore";
import {HttpsError, onCall} from "firebase-functions/v2/https";

import {requireVerifiedUid} from "../shared/require-verified-uid";
import {
  AccountDeletionCleanupPort,
  AccountDeletionOwnerResolutionRequired,
  cleanupAccountTripMemberships,
} from "./account-deletion-cleanup-orchestrator";
import {
  FirestoreAccountDeletionCleanupPort,
} from "./firestore-account-deletion-cleanup-port";

// Pulizia dei dati di viaggio alla cancellazione dell'account (1.113.0):
// per ogni viaggio in cui l'utente è viaggiatore elimina le sue note
// (condivise e private), le sue checklist personali e il suo budget
// privato, poi lo toglie dai membri (port esistente, in transazione). Le
// spese condivise restano (nomi registrati). Se possiede un viaggio si
// ferma prima di toccare qualcosa.

/** Deletes the user's own content in one trip (notes, private data). */
export async function deleteOwnTripContent(
  db: Firestore,
  tripId: string,
  uid: string,
): Promise<void> {
  const trip = db.collection("trips").doc(tripId);
  const notes = await trip.collection("notes")
    .where("createdByUid", "==", uid).get();
  const checklists = await trip.collection("checklists")
    .where("createdByUid", "==", uid)
    .where("visibility", "==", "private").get();
  // Shared expenses stay (other accounts need them); the user's recorded
  // name is removed, so the app shows "Ex viaggiatore" (1.118.0).
  const shared = await trip.collection("budgetSharedExpenses")
    .where("participantUids", "array-contains", uid).get();
  const writer = db.bulkWriter();
  for (const doc of [...notes.docs, ...checklists.docs]) {
    writer.delete(doc.ref);
  }
  for (const doc of shared.docs) {
    writer.update(
      doc.ref,
      new FieldPath("participantNames", uid),
      FieldValue.delete(),
    );
  }
  await writer.close();
  await db.recursiveDelete(
    trip.collection("budgetPrivateOwners").doc(uid),
  );
}

/** The existing membership port, with the content deleted first. */
export class ContentCleanupPort implements AccountDeletionCleanupPort {
  constructor(
    private readonly db: Firestore,
    private readonly base = new FirestoreAccountDeletionCleanupPort(db),
  ) {}

  listOwnedTripIds(uid: string): Promise<string[]> {
    return this.base.listOwnedTripIds(uid);
  }

  listParticipatingTripIds(uid: string): Promise<string[]> {
    return this.base.listParticipatingTripIds(uid);
  }

  async removeMembershipAtomically(tripId: string, uid: string) {
    await deleteOwnTripContent(this.db, tripId, uid);
    await this.base.removeMembershipAtomically(tripId, uid);
  }
}

/** Called by the app right before the account itself is deleted. */
export const cleanupAccountTripData = onCall(
  {region: "europe-west1", timeoutSeconds: 120},
  async (request) => {
    const uid = requireVerifiedUid(request);
    try {
      const result = await cleanupAccountTripMemberships(
        new ContentCleanupPort(getFirestore()),
        uid,
      );
      return {removedTripIds: result.removedTripIds};
    } catch (error) {
      if (error instanceof AccountDeletionOwnerResolutionRequired) {
        throw new HttpsError("failed-precondition", "owned-trips");
      }
      throw new HttpsError("aborted", "cleanup-failed");
    }
  },
);
