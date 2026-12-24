"use strict";

// Giro 11 (J, 2.1.0): nomi dei link leggibili. Elenchi di parole grandi e
// senza doppioni, nome del viaggio pulito, formato degli inviti e dei link
// di sola lettura. Uso (dopo npm --prefix functions run build):
// node --test functions/test/link-helpers.test.cjs

const test = require("node:test");
const assert = require("node:assert/strict");
const words = require("../lib/trip-links/link-words");
const links = require("../lib/trip-links/link-helpers");

test("big word lists, no duplicates, plain letters", () => {
  for (const list of [words.linkNouns, words.linkAdjectives]) {
    assert.equal(new Set(list).size, list.length);
    for (const w of list) assert.match(w, /^[a-z]+$/);
  }
  // At least 30,000 invites per trip name; view links x90 more.
  assert.ok(words.linkNouns.length * words.linkAdjectives.length >= 30000);
});

test("trip name as the start of the link", () => {
  assert.equal(links.linkPrefix("Giappone 2027"), "giappone-2027");
  assert.equal(links.linkPrefix("  Città d'arte!  "), "citta-d-arte");
  assert.equal(links.linkPrefix("東京"), "viaggio");
  assert.ok(links.linkPrefix("x".repeat(80)).length <= 30);
});

test("invite and view link formats", () => {
  for (let i = 0; i < 50; i++) {
    const invite = links.makeLinkSlug("giappone-2027", "invite");
    const view = links.makeLinkSlug("giappone-2027", "view");
    assert.match(invite, /^giappone-2027-[a-z]+-[a-z]+$/);
    assert.match(view, /^giappone-2027-[a-z]+-[a-z]+-[1-9][0-9]$/);
    assert.ok(links.isLinkSlug(invite) && links.isLinkSlug(view));
  }
  assert.equal(links.isLinkSlug("../x"), false);
  assert.equal(links.isLinkSlug("A-B"), false);
  assert.notEqual(links.attemptKey("ip:1.2.3.4"), "ip:1.2.3.4");
});
