"use strict";

// Spese v2, passo 1d: "Conti più corti" e regola dei 3 giorni contro gli
// stessi casi dell'app (test/features/trips/budget/calculations/
// budget_v2_parity_test.dart). Requires `npm run build` first.
// Run with: node --test functions/test/budget-v2-parity.test.cjs

const test = require("node:test");
const assert = require("node:assert/strict");
const path = require("node:path");
const fs = require("node:fs");

const {netBalances, minTransfers} =
  require("../lib/budget/budget-min-transfers.js");
const {revisionOutcome} = require("../lib/budget/budget-revision-auto-apply.js");

const fixture = JSON.parse(fs.readFileSync(
  path.join(__dirname, "..", "..", "test", "fixtures",
    "budget_v2_parity.json"),
  "utf8",
));

for (const item of fixture.transferCases) {
  test(`transfers: ${item.name}`, () => {
    const actual = minTransfers(netBalances(item.debts))
      .map((t) => [t.fromUid, t.toUid, t.minorUnits]);
    assert.deepEqual(actual, item.transfers);
  });
}

for (const item of fixture.revisionCases) {
  test(`revision: ${item.name}`, () => {
    const start = Date.UTC(2026, 11, 1);
    assert.equal(
      revisionOutcome(start, start + item.hours * 3600 * 1000,
        item.rejected, item.owner),
      item.outcome,
    );
  });
}
