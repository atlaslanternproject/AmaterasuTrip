"use strict";

// Giro 11 (G, 2.1.0): la tabella dei permessi delle functions e' la stessa
// di shared/trip-permissions.json, e il ruolo si legge dal viaggio
// (ownerUid = Organizzatore, viewerUids = Solo lettura, altri = modifica).
// Uso (dopo npm --prefix functions run build):
// node --test functions/test/trip-permissions.test.cjs

const test = require("node:test");
const assert = require("node:assert/strict");
const path = require("node:path");
const table = require(path.join(__dirname, "../../shared/trip-permissions.json"));
const {tripPermissions, tripRoleOf, tripCan} =
  require("../lib/shared/trip-permissions.js");

test("same table as shared/trip-permissions.json", () => {
  assert.deepEqual(
    Object.keys(tripPermissions).sort(),
    Object.keys(table.actions).sort(),
  );
  for (const [action, roles] of Object.entries(table.actions)) {
    assert.deepEqual([...tripPermissions[action]].sort(), [...roles].sort(),
      action);
  }
});

test("roles from the trip, missing role = editor", () => {
  const trip = {ownerUid: "o", memberUids: ["o", "e", "v"], viewerUids: ["v"]};
  assert.equal(tripRoleOf(trip, "o"), "organizer");
  assert.equal(tripRoleOf(trip, "e"), "editor");
  assert.equal(tripRoleOf(trip, "v"), "viewer");
  assert.equal(tripRoleOf(trip, "x"), null);
  // A trip of today (2.0.1): no viewerUids at all.
  assert.equal(tripRoleOf({ownerUid: "o", memberUids: ["o", "e"]}, "e"),
    "editor");
});

test("every action for every role follows the table", () => {
  const trip = {ownerUid: "o", memberUids: ["o", "e", "v"], viewerUids: ["v"]};
  const uidOf = {organizer: "o", editor: "e", viewer: "v"};
  for (const [action, roles] of Object.entries(table.actions)) {
    for (const role of table.roles) {
      assert.equal(tripCan(trip, uidOf[role], action), roles.includes(role),
        `${role} ${action}`);
    }
    assert.equal(tripCan(trip, "x", action), false, `stranger ${action}`);
  }
});
