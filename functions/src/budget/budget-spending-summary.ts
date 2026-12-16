// Funzione "updateBudgetSpending" (terzo giro, blocco E, NON pubblicata):
// a ogni scrittura di una spesa condivisa riscrive per ogni persona del
// viaggio trips/{tripId}/budgetSpending/{uid} con "Hai speso" e "gruppo"
// nella valuta del viaggio (budget-spending-math). Ogni documento lo legge
// solo la sua persona (firestore.rules): l'app fa UNA lettura.

import {FieldValue, getFirestore} from "firebase-admin/firestore";
import {onDocumentWritten} from "firebase-functions/v2/firestore";

import {spendingFor, tripPeople} from "./budget-spending-math";

const db = getFirestore();

export const updateBudgetSpending = onDocumentWritten(
  {
    document: "trips/{tripId}/budgetSharedExpenses/{expenseId}",
    region: "europe-west1",
  },
  async (event) => {
    const {tripId} = event.params;
    const tripRef = db.collection("trips").doc(tripId);
    const trip = await tripRef.get();
    if (!trip.exists) return;
    const data = trip.data() ?? {};
    const currency = typeof data.currency === "string" ? data.currency : "";
    if (currency === "") return;
    const shared = await tripRef.collection("budgetSharedExpenses").get();
    const expenses = shared.docs.map((d) => d.data());
    const batch = db.batch();
    for (const uid of tripPeople(data)) {
      batch.set(tripRef.collection("budgetSpending").doc(uid), {
        ...spendingFor(uid, expenses, currency),
        updatedAt: FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
  },
);
