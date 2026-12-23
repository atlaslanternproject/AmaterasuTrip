// Giro 12, blocco A (2.1.0): "setBudgetExpenseReceipt" aggiunge o toglie
// la ricevuta (solo il link https) di una spesa condivisa. Non tocca
// importi, quote, date né versione: nessuna modifica da approvare, nessun
// conto dei 3 giorni. Possono farlo chi l'ha creata e l'Organizzatore (mai
// Solo lettura); ogni cambio va nello Storico (receiptLog -> Audit Trail).

import {FieldValue, getFirestore} from "firebase-admin/firestore";
import {HttpsError, onCall} from "firebase-functions/v2/https";

import {checkBudgetMembership} from "./budget-access";
import {validId} from "./budget-validation";
import {requireVerifiedUid} from "../shared/require-verified-uid";
import {validateReceiptRequest} from "./budget-receipt-request";

const db = getFirestore();

export const setBudgetExpenseReceipt = onCall(
  {region: "europe-west1"},
  async (request) => {
    const uid = requireVerifiedUid(request);
    const link = validateReceiptRequest(request.data);
    const tripId = validId(request.data?.tripId);
    const expenseId = validId(request.data?.expenseId);
    const tripRef = db.collection("trips").doc(tripId);
    const expenseRef = tripRef.collection("budgetSharedExpenses")
      .doc(expenseId);

    return db.runTransaction(async (tx) => {
      // Members only, and never "Solo lettura" (same action as adding).
      await checkBudgetMembership(tx, tripId, uid, "addExpense");
      const [trip, expense] = await Promise.all([
        tx.get(tripRef), tx.get(expenseRef),
      ]);
      if (!expense.exists) {
        throw new HttpsError("not-found", "Expense not found.");
      }
      const data = expense.data() ?? {};
      if (data.createdByUid !== uid && trip.get("ownerUid") !== uid) {
        throw new HttpsError(
          "permission-denied", "Creator or organiser only.",
        );
      }
      if (data.lifecycle === "cancelled") {
        throw new HttpsError("failed-precondition", "Expense cancelled.");
      }
      const before = typeof data.link === "string" ? data.link : null;
      if (before === link) return {changed: false};
      // Only the link: no version, no updatedAt, proposals untouched.
      tx.update(expenseRef, {link: link ?? FieldValue.delete()});
      tx.create(expenseRef.collection("receiptLog").doc(), {
        event: link === null ? "removed" : "added",
        actorUid: uid,
        createdAt: FieldValue.serverTimestamp(),
      });
      return {changed: true};
    });
  },
);
