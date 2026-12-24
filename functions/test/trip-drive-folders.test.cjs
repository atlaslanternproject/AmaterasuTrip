"use strict";

// Giro 12, blocco B: richiesta di saveTripDriveFolders. Solo gli id Drive
// delle tre sottocartelle note (expenses, memories, bookings); tutto il
// resto è rifiutato. Serve la build.
// Uso: node --test functions/test/trip-drive-folders.test.cjs

const test = require("node:test");
const assert = require("node:assert/strict");
const {validateDriveFolders} =
  require("../lib/trip-management/trip-drive-folders-request.js");

const id = (c) => c.repeat(20);

test("the three subfolders are kept", () => {
  assert.deepEqual(validateDriveFolders({
    tripId: "t1",
    folders: {expenses: id("a"), memories: id("b"), bookings: id("c")},
  }), {
    tripId: "t1",
    folders: {expenses: id("a"), memories: id("b"), bookings: id("c")},
  });
  assert.deepEqual(
    validateDriveFolders({tripId: "t1", folders: {expenses: id("a")}})
      .folders, {expenses: id("a")});
});

test("unknown roles, bad ids and empty maps are refused", () => {
  for (const folders of [{}, {photos: id("a")}, {expenses: "short"},
    {expenses: "a b".repeat(5)}, {expenses: 42}, null, ["x"], "x"]) {
    assert.throws(() => validateDriveFolders({tripId: "t1", folders}),
      /Invalid Drive folders/);
  }
});

test("a bad trip id or request is refused", () => {
  assert.throws(() => validateDriveFolders({tripId: "a/b", folders: {}}),
    /Invalid trip/);
  assert.throws(() => validateDriveFolders(null), /Invalid request/);
});
