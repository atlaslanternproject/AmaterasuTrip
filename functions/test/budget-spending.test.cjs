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
    expenses: 2, missingFx: 0,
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
    expenses: 1, missingFx: 1,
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
