// Applica una modifica approvata a una spesa di gruppo: nuova revisione,
// nuovo snapshot e proposta "applied". Estratto senza cambiamenti da
// approveBudgetRevision per usarlo anche con la regola dei 3 giorni
// (settleBudgetRevision).

import {
  DocumentData, DocumentReference, FieldValue, Transaction,
} from "firebase-admin/firestore";
import {HttpsError} from "firebase-functions/v2/https";
import {loadDisplayNames} from "./budget-names";
import {Snapshot} from "./budget-validation";

export interface RevisionApply {
  ref: DocumentReference;
  proposalRef: DocumentReference;
  current: DocumentData;
  proposal: DocumentData;
  actorUid: string;
  proposalId: string;
  approvedUids: string[];
  /** Extra fields saved on the proposal (how it was decided). */
  decidedBy?: Record<string, unknown>;
}

/**
 * Applies [input.proposal] inside the transaction; returns the version.
 *
 * @param {Transaction} tx Firestore transaction.
 * @param {RevisionApply} input Expense, proposal and actor.
 * @return {Promise<number>} The new version.
 */
export async function applyBudgetRevision(
  tx: Transaction,
  input: RevisionApply,
): Promise<number> {
  const {ref, proposalRef, current, proposal, proposalId} = input;
  const version = (current.version as number) + 1;
  const revisionRef = ref.collection("revisions").doc(String(version));

  const existingRevision = await tx.get(revisionRef);
  if (existingRevision.exists) {
    throw new HttpsError("already-exists", "Revision already exists.");
  }

  const nextSnapshot = proposal.proposedSnapshot as Snapshot;
  const oldAdvances = (current.snapshot as Snapshot).advances;
  const payerIds = new Set([
    ...Object.keys(oldAdvances), ...Object.keys(nextSnapshot.advances),
  ]);
  const samePayments = [...payerIds].every((payer) =>
    (oldAdvances[payer]?.minorUnits ?? 0) ===
    (nextSnapshot.advances[payer]?.minorUnits ?? 0));
  const paymentFields = {
    ...(samePayments && current.paymentMethods ?
      {paymentMethods: current.paymentMethods} : {}),
    ...(samePayments && current.accountPayments ?
      {accountPayments: current.accountPayments} : {}),
  };
  tx.create(revisionRef, {
    ...paymentFields,
    ...(current.expenseDate ? {expenseDate: current.expenseDate} : {}),
    number: version,
    snapshot: proposal.proposedSnapshot,
    actorUid: input.actorUid,
    proposalId,
    createdAt: FieldValue.serverTimestamp(),
  });

  const participantUids = [...new Set<string>([
    ...Object.keys(nextSnapshot.shares ?? {}),
    ...Object.keys(nextSnapshot.advances ?? {}),
  ])].sort();

  // B8.6: keep names of everyone who ever took part in the expense.
  const participantNames = {
    ...(current.participantNames ?? {}),
    ...await loadDisplayNames(participantUids),
  };

  tx.update(ref, {
    participantNames,
    ...(!samePayments ? {
      paymentMethods: FieldValue.delete(),
      accountPayments: FieldValue.delete(),
    } : {}),
    participantUids,
    snapshot: proposal.proposedSnapshot,
    version,
    updatedAt: FieldValue.serverTimestamp(),
  });

  tx.update(proposalRef, {
    ...(input.decidedBy ?? {}),
    approvedUids: input.approvedUids,
    state: "applied",
    appliedVersion: version,
    decidedAt: FieldValue.serverTimestamp(),
  });

  return version;
}
