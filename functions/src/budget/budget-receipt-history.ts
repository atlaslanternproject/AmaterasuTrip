// Giro 12, blocco A (2.1.0): le voci dello Storico della spesa per la
// ricevuta ("Ricevuta aggiunta" / "Ricevuta tolta"), lette da receiptLog.
// Funzione pura, senza database: la usa buildExpenseHistory.

import {DocumentData} from "firebase-admin/firestore";
import {HistoryEvent, millis, text} from "./budget-history-events";

/**
 * Receipt events of one expense.
 * @param {string} expenseId Expense ID.
 * @param {DocumentData[]} log receiptLog records.
 * @return {HistoryEvent[]} Events (unsorted).
 */
export function receiptHistory(
  expenseId: string,
  log: DocumentData[],
): HistoryEvent[] {
  return log
    .filter((entry) => entry.event === "added" || entry.event === "removed")
    .map((entry) => ({
      expenseId,
      type: entry.event === "added" ? "receiptAdded" : "receiptRemoved",
      actorUid: text(entry.actorUid),
      at: millis(entry.createdAt),
    }));
}
