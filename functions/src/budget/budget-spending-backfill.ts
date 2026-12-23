// Script una tantum dei riepiloghi "Hai speso" (quarto giro): per ogni
// viaggio usa planTripSpending / writeTripSpending (lo stesso codice della
// funzione). Di serie è una prova: conta e basta; scrive solo con apply.

import type {Firestore} from "firebase-admin/firestore";

import {planTripSpending, writeTripSpending} from "./budget-spending-trip";

export interface BackfillReport {
  mode: "DRY_RUN" | "APPLY";
  trips: number;
  skipped: number;
  summaries: number;
  written: number;
}

/**
 * Builds the summaries of every trip; writes them only when [apply].
 * @param {Firestore} db Firestore (admin).
 * @param {boolean} apply False: dry run (reads and counts only).
 * @param {unknown} stamp Value of updatedAt (server time).
 * @return {Promise<BackfillReport>} Counts, never ids or amounts.
 */
export async function backfillBudgetSpending(
  db: Firestore,
  apply: boolean,
  stamp: unknown,
): Promise<BackfillReport> {
  const report: BackfillReport = {
    mode: apply ? "APPLY" : "DRY_RUN",
    trips: 0,
    skipped: 0,
    summaries: 0,
    written: 0,
  };
  const trips = await db.collection("trips").get();
  for (const trip of trips.docs) {
    report.trips++;
    const plan = await planTripSpending(db, trip.id);
    if (plan.people.length === 0) {
      report.skipped++;
      continue;
    }
    report.summaries += plan.people.length;
    if (apply) {
      report.written += await writeTripSpending(db, trip.id, plan, stamp);
    }
  }
  return report;
}
