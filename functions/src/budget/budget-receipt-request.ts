// Giro 12, blocco A (2.1.0): controllo della richiesta di
// setBudgetExpenseReceipt. Si accetta SOLO il link https della ricevuta
// (o niente, per toglierla): nessun campo di importi, quote o date.
// Funzione pura, provata da functions/test/budget-expense-receipt.test.cjs.

import {HttpsError} from "firebase-functions/v2/https";

/** The only fields the call accepts: nothing about money or dates. */
export const receiptRequestKeys = ["tripId", "expenseId", "link"];

/**
 * The new receipt: an https link, or null to remove it.
 * @param {unknown} data Request data.
 * @return {string | null} Link to save, or null.
 */
export function validateReceiptRequest(data: unknown): string | null {
  if (data === null || typeof data !== "object" || Array.isArray(data)) {
    throw new HttpsError("invalid-argument", "Invalid request.");
  }
  const extra = Object.keys(data)
    .filter((key) => !receiptRequestKeys.includes(key));
  if (extra.length > 0) {
    throw new HttpsError("invalid-argument", "Only the receipt link.");
  }
  const raw = (data as {link?: unknown}).link;
  if (raw === undefined || raw === null || raw === "") return null;
  if (typeof raw !== "string") {
    throw new HttpsError("invalid-argument", "Invalid receipt link.");
  }
  const link = raw.trim();
  if (link.length > 2048 || !/^https:\/\/[^\s/]+[^\s]*$/.test(link)) {
    throw new HttpsError("invalid-argument", "Invalid receipt link.");
  }
  return link;
}
