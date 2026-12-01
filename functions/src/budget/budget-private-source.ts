import {getFirestore, FieldValue} from "firebase-admin/firestore";
import {onCall, HttpsError} from "firebase-functions/v2/https";
import {checkBudgetMembership} from "./budget-access";
import {validId} from "./budget-validation";
import {validateExpenseExtras} from "./budget-expense-source";
import {requireVerifiedUid} from "../shared/require-verified-uid";

// Collega una spesa PERSONALE a un elemento del viaggio (1.104.2): salva
// solo l'origine {sezione, id} nella spesa privata di chi chiama, che solo
// lui legge. Nessun importo, quota o stato cambia; le spese condivise non
// si toccano; source null toglie il collegamento.

const db = getFirestore();

/** Sets (or clears) the source of one of the caller's private expenses. */
export const setBudgetPrivateExpenseSource = onCall(
  {region: "europe-west1"},
  async (request) => {
    const uid = requireVerifiedUid(request);
    const tripId = validId(request.data?.tripId);
    const expenseId = validId(request.data?.expenseId);
    const raw = request.data?.source;
    const source = raw === null ? null :
      validateExpenseExtras(raw, undefined).source;
    if (source === undefined) {
      throw new HttpsError("invalid-argument", "Invalid expense source.");
    }
    const ref = db.collection("trips").doc(tripId)
      .collection("budgetPrivateOwners").doc(uid)
      .collection("expenses").doc(expenseId);
    await db.runTransaction(async (tx) => {
      await checkBudgetMembership(tx, tripId, uid);
      const current = await tx.get(ref);
      if (!current.exists) {
        throw new HttpsError("not-found", "Expense unavailable.");
      }
      if (current.data()?.lifecycle === "cancelled") {
        throw new HttpsError("failed-precondition", "Expense cancelled.");
      }
      tx.update(ref, {
        source: source ?? FieldValue.delete(),
        updatedAt: FieldValue.serverTimestamp(),
      });
    });
    return {updated: true};
  },
);
