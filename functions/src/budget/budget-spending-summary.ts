// Funzione "updateBudgetSpending" (terzo giro, blocco E, NON pubblicata):
// a ogni scrittura di una spesa condivisa riscrive per ogni persona del
// viaggio trips/{tripId}/budgetSpending/{uid} con "Hai speso" e "gruppo"
// nella valuta del viaggio. Calcolo e scrittura in budget-spending-trip
// (lo stesso codice dello script una tantum). L'app fa UNA lettura.

import {FieldValue, getFirestore} from "firebase-admin/firestore";
import {onDocumentWritten} from "firebase-functions/v2/firestore";

import {planTripSpending, writeTripSpending} from "./budget-spending-trip";

const db = getFirestore();

export const updateBudgetSpending = onDocumentWritten(
  {
    document: "trips/{tripId}/budgetSharedExpenses/{expenseId}",
    region: "europe-west1",
  },
  async (event) => {
    const {tripId} = event.params;
    const plan = await planTripSpending(db, tripId);
    await writeTripSpending(db, tripId, plan, FieldValue.serverTimestamp());
  },
);
