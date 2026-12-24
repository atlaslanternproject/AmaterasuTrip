"use strict";

// Giro 12, blocco A: la ricevuta di una spesa. Si accetta SOLO il link
// https (o niente, per toglierla): importi, quote, date e versione sono
// rifiutati. Le voci "ricevuta aggiunta/tolta" entrano nello Storico.
// Serve la build. Uso: node --test functions/test/budget-expense-receipt.test.cjs

const test = require("node:test");
const assert = require("node:assert/strict");
const {validateReceiptRequest} =
  require("../lib/budget/budget-receipt-request.js");
const {buildExpenseHistory} =
  require("../lib/budget/budget-history-events.js");

const base = {tripId: "t1", expenseId: "e1"};
const at = (ms) => ({toMillis: () => ms});

test("an https link is kept, trimmed", () => {
  assert.equal(
    validateReceiptRequest({...base, link: " https://drive.google.com/file/d/x/view "}),
    "https://drive.google.com/file/d/x/view",
  );
});

test("no link, null or empty means remove", () => {
  assert.equal(validateReceiptRequest({...base}), null);
  assert.equal(validateReceiptRequest({...base, link: null}), null);
  assert.equal(validateReceiptRequest({...base, link: ""}), null);
});

test("http, javascript, spaces and long links are refused", () => {
  for (const link of ["http://example.com/r.pdf", "javascript:alert(1)",
    "https://exa mple.com", "https://" + "a".repeat(2050), 42]) {
    assert.throws(() => validateReceiptRequest({...base, link}),
      /Invalid receipt link/);
  }
});

test("money, shares, dates or version cannot ride along", () => {
  for (const extra of [{snapshot: {}}, {expenseDate: "2026-12-24"},
    {version: 9}, {shares: {}}, {paymentMethods: []}, {title: "x"}]) {
    assert.throws(
      () => validateReceiptRequest({...base, link: "https://a.b/c", ...extra}),
      /Only the receipt link/,
    );
  }
  assert.throws(() => validateReceiptRequest(null), /Invalid request/);
  assert.throws(() => validateReceiptRequest(["x"]), /Invalid request/);
});

test("receipt events appear in the expense history", () => {
  const events = buildExpenseHistory("e1", {}, {
    revisions: [{number: 1, actorUid: "a", createdAt: at(1000)}],
    reimbursements: [], cancellation: null, cancellationLog: [],
    fxRateChanges: [],
    receiptLog: [
      {event: "added", actorUid: "a", createdAt: at(2000)},
      {event: "removed", actorUid: "o", createdAt: at(3000)},
      {event: "other", actorUid: "x", createdAt: at(4000)},
    ],
  });
  assert.deepEqual(events.map((e) => [e.type, e.actorUid, e.at]), [
    ["receiptRemoved", "o", 3000],
    ["receiptAdded", "a", 2000],
    ["created", "a", 1000],
  ]);
});

test("older callers without receiptLog still work", () => {
  const events = buildExpenseHistory("e1", {}, {
    revisions: [], reimbursements: [], cancellation: null,
    cancellationLog: [], fxRateChanges: [],
  });
  assert.deepEqual(events, []);
});
