// Correzione 2.1.1: i link leggibili senza # (/vedi/..., /invito/...)
// portano alla versione con # che l'app capisce. Anche con / finale e
// con ?parametri; tutto il resto del sito non cambia.
const test = require("node:test");
const assert = require("node:assert");
const path = require("node:path");

const {amaterasuHashTarget} = require(
  path.join(__dirname, "../../web/amaterasu_pretty_links.js"),
);

test("vedi e invito senza # vanno alla versione con #", () => {
  assert.strictEqual(
    amaterasuHashTarget("/vedi/giappone-2027-luna-verde-42", "", ""),
    "/#/vedi/giappone-2027-luna-verde-42",
  );
  assert.strictEqual(
    amaterasuHashTarget("/invito/giappone-2027-volpe-blu", "", ""),
    "/#/invito/giappone-2027-volpe-blu",
  );
});

test("con / finale e con ?parametri", () => {
  assert.strictEqual(
    amaterasuHashTarget("/vedi/prova/", "", ""),
    "/#/vedi/prova",
  );
  assert.strictEqual(
    amaterasuHashTarget("/invito/prova/", "?fbclid=abc&x=1", ""),
    "/#/invito/prova?fbclid=abc&x=1",
  );
});

test("tutto il resto resta com'è", () => {
  for (const [p, s, h] of [
    ["/", "", ""],
    ["/", "", "#/vedi/prova"],
    ["/vedi/prova", "", "#/vedi/prova"],
    ["/vedi/", "", ""],
    ["/vedi/a/b", "", ""],
    ["/invite/trip1", "?token=x", ""],
    ["/privacy/", "", ""],
    ["/home", "", ""],
  ]) {
    assert.strictEqual(amaterasuHashTarget(p, s, h), null, p + s + h);
  }
});
