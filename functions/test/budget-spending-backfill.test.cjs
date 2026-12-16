// Test dello script dei riepiloghi "Hai speso" (quarto giro): la prova non
// scrive niente; il vero scrive solo budgetSpending, uguale alla funzione;
// rilanciarlo dà gli stessi documenti; viaggi senza valuta saltati.

const test = require("node:test");
const assert = require("node:assert/strict");

const {backfillBudgetSpending} =
  require("../lib/budget/budget-spending-backfill.js");
const {planTripSpending} = require("../lib/budget/budget-spending-trip.js");
const {spendingFor} = require("../lib/budget/budget-spending-math.js");

/** Firestore in memory: path -> data; records every write. */
function fakeDb(start) {
  const data = new Map(Object.entries(start));
  const writes = [];
  const children = (path) => [...data.keys()].filter((k) =>
    k.startsWith(path + "/") && !k.slice(path.length + 1).includes("/"));
  const doc = (path) => ({
    path,
    id: path.split("/").pop(),
    get: async () => ({exists: data.has(path), data: () => data.get(path)}),
    collection: (name) => collection(`${path}/${name}`),
  });
  const collection = (path) => ({
    doc: (id) => doc(`${path}/${id}`),
    get: async () => ({docs: children(path).map((k) => ({
      id: k.split("/").pop(), ref: doc(k), data: () => data.get(k),
    }))}),
  });
  return {
    data, writes,
    collection,
    batch: () => {
      const pending = [];
      return {
        set: (ref, value) => pending.push([ref.path, value]),
        commit: async () => {
          for (const [p, v] of pending) {
            data.set(p, v);
            writes.push(p);
          }
        },
      };
    },
  };
}

const money = (minorUnits, currency) => ({minorUnits, currency});
const start = () => ({
  "trips/t1": {currency: "EUR", ownerUid: "anna", memberUids: ["anna", "bea"]},
  "trips/t1/budgetSharedExpenses/e1": {
    participantUids: ["anna", "bea"],
    snapshot: {total: money(10000, "EUR"),
      shares: {anna: money(6000, "EUR"), bea: money(4000, "EUR")}},
  },
  "trips/t2": {memberUids: ["anna"]},
});

test("prova: legge e conta, non scrive niente", async () => {
  const db = fakeDb(start());
  const report = await backfillBudgetSpending(db, false, "now");
  assert.deepEqual(report,
    {mode: "DRY_RUN", trips: 2, skipped: 1, summaries: 2, written: 0});
  assert.deepEqual(db.writes, []);
});

test("vero: solo budgetSpending, come la funzione; rilancio uguale",
  async () => {
    const db = fakeDb(start());
    const report = await backfillBudgetSpending(db, true, "now");
    assert.equal(report.written, 2);
    assert.ok(db.writes.every((p) => /^trips\/t1\/budgetSpending\/\w+$/.test(p)));
    const expenses = [start()["trips/t1/budgetSharedExpenses/e1"]];
    assert.deepEqual(db.data.get("trips/t1/budgetSpending/anna"),
      {...spendingFor("anna", expenses, "EUR"), updatedAt: "now"});
    const before = JSON.stringify([...db.data]);
    await backfillBudgetSpending(db, true, "now");
    assert.equal(JSON.stringify([...db.data]), before);
    assert.deepEqual(db.data.get("trips/t1/budgetSharedExpenses/e1"),
      start()["trips/t1/budgetSharedExpenses/e1"]);
  });

test("viaggio senza valuta o inesistente: nessun riepilogo", async () => {
  const db = fakeDb(start());
  assert.deepEqual(await planTripSpending(db, "t2"), {people: []});
  assert.deepEqual(await planTripSpending(db, "zz"), {people: []});
});
