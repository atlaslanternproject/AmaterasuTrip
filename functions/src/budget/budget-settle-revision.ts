// Regola dei 3 giorni (Spese v2, decisione del 15/12/2026): una modifica a
// una spesa di gruppo senza rifiuti vale da sola dopo 3 giorni; prima può
// decidere l'organizzatore (applica o rifiuta). Chiamata da un viaggiatore
// del viaggio; stessa regola di revisionOutcome e dell'app. Da pubblicare
// solo con il deploy delle funzioni (docs/v2.0.0/BACKUP.md).

import {getFirestore, FieldValue, Timestamp} from "firebase-admin/firestore";
import {onCall, HttpsError} from "firebase-functions/v2/https";
import {checkBudgetMembership} from "./budget-access";
import {applyBudgetRevision} from "./budget-revision-apply";
import {revisionOutcome} from "./budget-revision-auto-apply";
import {validId} from "./budget-validation";
import {requireVerifiedUid} from "../shared/require-verified-uid";

const db = getFirestore();

export const settleBudgetRevision = onCall(
  {region: "europe-west1"},
  async (request) => {
    const uid = requireVerifiedUid(request);
    const tripId = validId(request.data?.tripId);
    const expenseId = validId(request.data?.expenseId);
    const proposalId = validId(request.data?.proposalId);
    const decision = request.data?.decision;
    if (decision !== undefined && typeof decision !== "boolean") {
      throw new HttpsError("invalid-argument", "Invalid decision.");
    }

    const tripRef = db.collection("trips").doc(tripId);
    const ref = tripRef.collection("budgetSharedExpenses").doc(expenseId);
    const proposalRef = ref.collection("proposals").doc(proposalId);

    return db.runTransaction(async (tx) => {
      const activeMembers = await checkBudgetMembership(tx, tripId, uid);
      const trip = await tx.get(tripRef);
      const expense = await tx.get(ref);
      const proposal = await tx.get(proposalRef);
      if (!expense.exists || !proposal.exists) {
        throw new HttpsError("not-found", "Expense or proposal missing.");
      }
      const current = expense.data()!;
      const data = proposal.data()!;
      if (data.state !== "pending" ||
          data.baseVersion !== current.version) {
        throw new HttpsError("failed-precondition", "Proposal is not current.");
      }

      const owner = trip.data()?.ownerUid === uid;
      const ownerDecision = typeof decision === "boolean" ? decision : null;
      if (ownerDecision !== null && !owner) {
        throw new HttpsError("permission-denied", "Organiser only.");
      }
      const createdAt = data.createdAt;
      if (!(createdAt instanceof Timestamp)) {
        throw new HttpsError("failed-precondition", "Proposal has no date.");
      }
      const outcome = revisionOutcome(
        createdAt.toMillis(), Date.now(), false, ownerDecision,
      );
      if (outcome === "pending") {
        throw new HttpsError("failed-precondition", "Not due yet.");
      }
      if (outcome === "rejected") {
        tx.update(proposalRef, {
          state: "rejected",
          rejectedByUid: uid,
          decidedByOwner: true,
          decidedAt: FieldValue.serverTimestamp(),
        });
        return {applied: false, state: "rejected"};
      }

      const required = data.requiredUids as string[];
      if (required.some((member) => !activeMembers.includes(member))) {
        throw new HttpsError(
          "failed-precondition", "An affected traveler is no longer active.",
        );
      }
      const reimbursements = await tx.get(ref.collection("reimbursements"));
      if (!reimbursements.empty) {
        throw new HttpsError(
          "failed-precondition", "Reimbursements prevent automatic revision.",
        );
      }

      const version = await applyBudgetRevision(tx, {
        ref, proposalRef, current, proposal: data, actorUid: uid, proposalId,
        approvedUids: data.approvedUids as string[],
        decidedBy: ownerDecision === true ?
          {decidedByOwner: true} : {autoApplied: true},
      });
      return {applied: true, state: "applied", version};
    });
  },
);
