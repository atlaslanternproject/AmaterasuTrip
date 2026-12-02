import {
  getFirestore,
} from "firebase-admin/firestore";

import {getStorage} from "firebase-admin/storage";
import {logger} from "firebase-functions";
import {
  HttpsError,
  onCall,
} from "firebase-functions/v2/https";

import {
  TripStoragePlanError,
  deleteTripStorage,
  planTripStorageDeletion,
} from "./delete-trip-storage";
import {noteAppCheck} from "../shared/app-check-monitor";


const db = getFirestore();

export const deleteTrip = onCall(
  {
    region: "europe-west1",
    timeoutSeconds: 300,
  },
  async (request) => {
    noteAppCheck(request);
    const uid = request.auth?.uid;

    if (uid == null) {
      throw new HttpsError(
        "unauthenticated",
        "Authentication is required.",
      );
    }

    const rawTripId =
      request.data?.tripId;

    const confirmationName =
      request.data?.confirmationName;

    if (
      typeof rawTripId !== "string" ||
      rawTripId.trim().length === 0
    ) {
      throw new HttpsError(
        "invalid-argument",
        "A valid tripId is required.",
      );
    }

    if (
      typeof confirmationName !== "string"
    ) {
      throw new HttpsError(
        "invalid-argument",
        "Trip name confirmation is required.",
      );
    }

    const tripId =
      rawTripId.trim();

    const tripRef =
      db.collection("trips").doc(
        tripId,
      );

    const tripSnapshot =
      await tripRef.get();

    if (!tripSnapshot.exists) {
      throw new HttpsError(
        "not-found",
        "Trip not found.",
      );
    }

    const tripData =
      tripSnapshot.data();

    if (tripData?.ownerUid !== uid) {
      throw new HttpsError(
        "permission-denied",
        "Only the trip owner can delete this trip.",
      );
    }

    if (
      typeof tripData?.name !== "string" ||
      tripData.name !== confirmationName
    ) {
      throw new HttpsError(
        "failed-precondition",
        "Trip name confirmation does not match.",
      );
    }

    // Storage prima di Firestore: se la pulizia dei file fallisce,
    // il viaggio resta com'è e si può riprovare.
    let storagePlan;
    try {
      storagePlan = planTripStorageDeletion({
        tripId,
        ownerUid: tripData?.ownerUid,
        memberUids: tripData?.memberUids,
        coverPath: tripData?.coverPath,
      });
    } catch (error) {
      if (error instanceof TripStoragePlanError) {
        throw new HttpsError("failed-precondition", error.message);
      }
      throw error;
    }

    try {
      await deleteTripStorage(getStorage().bucket(), storagePlan);
    } catch (error) {
      logger.error("deleteTrip: Storage cleanup failed", {tripId, error});
      throw new HttpsError(
        "internal",
        "Trip files could not be deleted. The trip was not deleted.",
      );
    }

    const subcollections =
      await tripRef.listCollections();

    for (
      const collectionRef
      of subcollections
    ) {
      await db.recursiveDelete(
        collectionRef,
      );
    }

    const inviteRef =
      db.collection("tripInvites")
        .doc(tripId);

    const batch =
      db.batch();

    batch.delete(inviteRef);
    batch.delete(tripRef);

    await batch.commit();

    return {
      deleted: true,
      tripId,
    };
  },
);
