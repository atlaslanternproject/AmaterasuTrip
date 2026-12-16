// Riepiloghi "Hai speso" di UN viaggio (quarto giro): li calcola e li
// scrive in trips/{tripId}/budgetSpending/{uid}. Lo usano sia la funzione
// updateBudgetSpending sia lo script una tantum, così il codice è uno solo.
// Scrive solo i documenti di riepilogo, mai le spese.

import type {Firestore} from "firebase-admin/firestore";

import {SpendingSummary, spendingFor, tripPeople} from "./budget-spending-math";

export interface TripSpendingPlan {
  /** One summary per person of the trip; empty when it has no currency. */
  people: Array<{uid: string; summary: SpendingSummary}>;
}

/**
 * Reads the trip and its shared expenses; writes nothing.
 * @param {Firestore} db Firestore (admin).
 * @param {string} tripId The trip.
 * @return {Promise<TripSpendingPlan>} The summaries to write.
 */
export async function planTripSpending(
  db: Firestore,
  tripId: string,
): Promise<TripSpendingPlan> {
  const tripRef = db.collection("trips").doc(tripId);
  const trip = await tripRef.get();
  if (!trip.exists) return {people: []};
  const data = trip.data() ?? {};
  const currency = typeof data.currency === "string" ? data.currency : "";
  if (currency === "") return {people: []};
  const shared = await tripRef.collection("budgetSharedExpenses").get();
  const expenses = shared.docs.map((d) => d.data());
  // Reimbursements: every write to them also updates the expense, so the
  // trigger on the expense runs again (one read per expense).
  const refunds = await Promise.all(shared.docs.map(async (d) =>
    (await d.ref.collection("reimbursements").get()).docs.map((r) =>
      r.data())));
  return {
    people: tripPeople(data).map((uid) => ({
      uid,
      summary: spendingFor(uid, expenses, currency, refunds),
    })),
  };
}

/**
 * Writes the summaries of [plan] (same documents every time: safe to
 * run again).
 * @param {Firestore} db Firestore (admin).
 * @param {string} tripId The trip.
 * @param {TripSpendingPlan} plan From planTripSpending.
 * @param {unknown} stamp Value of updatedAt (server time).
 * @return {Promise<number>} Documents written.
 */
export async function writeTripSpending(
  db: Firestore,
  tripId: string,
  plan: TripSpendingPlan,
  stamp: unknown,
): Promise<number> {
  if (plan.people.length === 0) return 0;
  const tripRef = db.collection("trips").doc(tripId);
  const batch = db.batch();
  for (const {uid, summary} of plan.people) {
    batch.set(tripRef.collection("budgetSpending").doc(uid), {
      ...summary,
      updatedAt: stamp,
    });
  }
  await batch.commit();
  return plan.people.length;
}
