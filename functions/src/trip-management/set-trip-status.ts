import {
  FieldValue,
  getFirestore,
} from "firebase-admin/firestore";

import {
  HttpsError,
  onCall,
} from "firebase-functions/v2/https";

import {tripCan} from "../shared/trip-permissions";
import {noteAppCheck} from "../shared/app-check-monitor";

const db = getFirestore();

export const setTripStatus = onCall(
  {
    region: "europe-west1",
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

    const rawStatus =
      request.data?.status;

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
      rawStatus !== "active" &&
      rawStatus !== "closed"
    ) {
      throw new HttpsError(
        "invalid-argument",
        "A valid trip status is required.",
      );
    }

    const tripId =
      rawTripId.trim();

    const tripRef =
      db.collection("trips").doc(tripId);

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

    if (!tripCan(tripData, uid, "closeDeleteTrip")) {
      throw new HttpsError(
        "permission-denied",
        "Only the organiser can do this.",
      );
    }

    await tripRef.update({
      status: rawStatus,
      updatedAt:
        FieldValue.serverTimestamp(),
    });

    return {
      updated: true,
      tripId,
      status: rawStatus,
    };
  },
);
