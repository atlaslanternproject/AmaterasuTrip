// Test di "Hai speso X · gruppo Y" (terzo giro, blocco E): somme intere
// nella valuta del viaggio con il cambio bloccato, spese annullate o senza
// cambio escluse, solo le spese della persona; tabella dei decimali uguale
// a quella dell'app.

const test = require("node:test");
const assert = require("node:assert/strict");
const fs = require("node:fs");
const path = require("node:path");

const {spendingFor, convertLocked, tripPeople} =
  require("../lib/budget/budget-spending-math.js");
const {currencyDigits} = require("../lib/budget/budget-currency-digits.js");

const money = (minorUnits, currency) => ({minorUnits, currency});
const expense = (total, shares, extra = {}) => ({
  participantUids: Object.keys(shares),
  snapshot: {total, shares},
  ...extra,
});
const fx = (base, quote, rate) => ({base, quote, rate});

test("stessa valuta: quote e totale", () => {
  const out = spendingFor("anna", [
    expense(money(10000, "EUR"),
      {anna: money(5000, "EUR"), bea: money(5000, "EUR")}),
    expense(money(3000, "EUR"), {anna: money(3000, "EUR")}),
  ], "EUR");
  assert.deepEqual(out, {
    currency: "EUR", mineMinor: 8000, groupMinor: 13000,
    expenses: 2, missingFx: 0, paidMinor: 0, returnedMinor: 0,
  });
});

test("altra valuta con il cambio bloccato (JPY senza decimali)", () => {
  const out = spendingFor("anna", [
    expense(money(20000, "JPY"),
      {anna: money(10000, "JPY"), bea: money(10000, "JPY")},
      {fxHistorical: fx("JPY", "EUR", 0.0062)}),
  ], "EUR");
  assert.equal(out.groupMinor, 12400);
  assert.equal(out.mineMinor, 6200);
  assert.equal(out.missingFx, 0);
});

test("senza cambio, annullata o di altri: non si somma", () => {
  const out = spendingFor("anna", [
    expense(money(5000, "USD"), {anna: money(5000, "USD")}),
    expense(money(4000, "EUR"), {anna: money(4000, "EUR")},
      {lifecycle: "cancelled"}),
    expense(money(9000, "EUR"), {bea: money(9000, "EUR")}),
    expense(money(1000, "EUR"), {anna: money(1000, "EUR")}),
  ], "EUR");
  assert.deepEqual(out, {
    currency: "EUR", mineMinor: 1000, groupMinor: 1000,
    expenses: 1, missingFx: 1, paidMinor: 0, returnedMinor: 0,
  });
});

test("il cambio deve essere della coppia giusta e valido", () => {
  assert.equal(convertLocked(100, "USD", "EUR", fx("GBP", "EUR", 1)), null);
  assert.equal(convertLocked(100, "USD", "EUR", fx("USD", "EUR", 0)), null);
  assert.equal(convertLocked(100, "XXX", "EUR", fx("XXX", "EUR", 1)), null);
  assert.equal(convertLocked(100, "EUR", "EUR", null), 100);
  assert.equal(convertLocked(1000, "KWD", "EUR", fx("KWD", "EUR", 3)), 300);
});

test("persone del viaggio: organizzatore e membri, senza doppioni", () => {
  assert.deepEqual(
    tripPeople({ownerUid: "anna", memberUids: ["anna", "bea", 3]}),
    ["anna", "bea"]);
  assert.deepEqual(tripPeople({}), []);
});

test("decimali uguali a quelli dell'app", () => {
  const dart = fs.readFileSync(path.join(__dirname, "..", "..", "lib",
    "features", "trips", "budget", "calculations",
    "currency_minor_units.dart"), "utf8");
  const app = Object.fromEntries([...dart.matchAll(/'([A-Z]{3})': (\d)/g)]
    .map((m) => [m[1], Number(m[2])]));
  assert.deepEqual(currencyDigits, app);
});

// Quinto giro, blocco A: "Ho pagato" e "di cui già restituito"; tre
// viaggi finti (in pari, creditore, debitore) dove i numeri tornano.
const paidBy = (payer, total, shares) => ({
  participantUids: Object.keys(shares),
  snapshot: {total, shares, advances: {[payer]: total}},
});
const refund = (debtorUid, creditorUid, minorUnits, status = "confirmed") =>
  ({debtorUid, creditorUid, minorUnits, currency: "EUR", status});

test("ho pagato e già restituito: solo i rimborsi confermati a me", () => {
  const out = spendingFor("anna", [
    paidBy("anna", money(9000, "EUR"), {anna: money(3000, "EUR"),
      bea: money(3000, "EUR"), carlo: money(3000, "EUR")}),
  ], "EUR", [[refund("bea", "anna", 3000), refund("carlo", "anna", 3000,
    "requested"), refund("anna", "bea", 100)]]);
  assert.equal(out.paidMinor, 9000);
  assert.equal(out.returnedMinor, 3000);
  assert.equal(out.mineMinor, 3000);
});

test("anticipo per una spesa a cui non partecipo: conta solo in ho pagato",
  () => {
    const out = spendingFor("anna", [
      paidBy("anna", money(2000, "EUR"), {bea: money(2000, "EUR")}),
    ], "EUR");
    assert.equal(out.paidMinor, 2000);
    assert.equal(out.groupMinor, 0);
    assert.equal(out.expenses, 0);
  });

for (const [name, expenses, refunds, balance] of [
  ["in pari", [
    paidBy("anna", money(6000, "EUR"),
      {anna: money(3000, "EUR"), bea: money(3000, "EUR")}),
    paidBy("bea", money(6000, "EUR"),
      {anna: money(3000, "EUR"), bea: money(3000, "EUR")}),
  ], [], 0],
  ["creditore", [
    paidBy("anna", money(9000, "EUR"), {anna: money(3000, "EUR"),
      bea: money(3000, "EUR"), carlo: money(3000, "EUR")}),
  ], [[refund("bea", "anna", 3000)]], 3000],
  ["debitore", [
    paidBy("bea", money(8000, "EUR"),
      {anna: money(4000, "EUR"), bea: money(4000, "EUR")}),
  ], [], -4000],
]) {
  test(`tre viaggi finti: ${name}`, () => {
    const people = ["anna", "bea", "carlo"];
    const all = people.map((u) => spendingFor(u, expenses, "EUR", refunds));
    const anna = all[0];
    // Who paid the suppliers = the sum of all shares (nothing lost).
    const paid = all.reduce((s, x) => s + x.paidMinor, 0);
    const shares = all.reduce((s, x) => s + x.mineMinor, 0);
    assert.equal(paid, shares);
    // Still owed to Anna = paid - own share - already given back.
    assert.equal(anna.paidMinor - anna.mineMinor - anna.returnedMinor,
      balance);
    assert.ok(anna.returnedMinor <= anna.paidMinor);
  });
}
