// Giro 14, punto 3: dopo la build i font prendono un nome con l'impronta
// del contenuto e FontManifest.json punta ai nomi nuovi, così un font
// cambiato ha un indirizzo nuovo e il browser non usa la copia vecchia.
const test = require("node:test");
const assert = require("node:assert");
const fs = require("node:fs");
const os = require("node:os");
const path = require("node:path");

const {fingerprintFonts} = require(
  path.join(__dirname, "../../tool/fingerprint_fonts.cjs"),
);

function fixture() {
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), "fonts-"));
  const assets = path.join(dir, "assets");
  fs.mkdirSync(path.join(assets, "fonts"), {recursive: true});
  fs.writeFileSync(path.join(assets, "fonts", "MaterialIcons-Regular.otf"), "A");
  fs.writeFileSync(path.join(assets, "fonts", "Other.ttf"), "B");
  fs.writeFileSync(path.join(assets, "FontManifest.json"), JSON.stringify([
    {family: "MaterialIcons", fonts: [{asset: "fonts/MaterialIcons-Regular.otf"}]},
    {family: "Other", fonts: [{asset: "fonts/Other.ttf", weight: 700}]},
  ]));
  return dir;
}

test("nomi con impronta e manifest aggiornato", () => {
  const dir = fixture();
  fingerprintFonts(dir);
  const manifest = JSON.parse(
    fs.readFileSync(path.join(dir, "assets", "FontManifest.json"), "utf8"),
  );
  const icons = manifest[0].fonts[0].asset;
  assert.match(icons, /^fonts\/MaterialIcons-Regular\.f-[0-9a-f]{12}\.otf$/);
  assert.strictEqual(
    fs.readFileSync(path.join(dir, "assets", icons), "utf8"),
    "A",
  );
  assert.strictEqual(manifest[1].fonts[0].weight, 700);
  assert.match(manifest[1].fonts[0].asset, /^fonts\/Other\.f-[0-9a-f]{12}\.ttf$/);
});

test("contenuto diverso = nome diverso; due passaggi non raddoppiano", () => {
  const a = fixture();
  const b = fixture();
  fs.writeFileSync(path.join(b, "assets", "fonts", "MaterialIcons-Regular.otf"), "A2");
  fingerprintFonts(a);
  fingerprintFonts(b);
  const read = (d) => JSON.parse(
    fs.readFileSync(path.join(d, "assets", "FontManifest.json"), "utf8"),
  )[0].fonts[0].asset;
  assert.notStrictEqual(read(a), read(b));
  const first = read(a);
  fingerprintFonts(a);
  assert.strictEqual(read(a), first);
});

test("i font con nome fisso non hanno la cache di 7 giorni", () => {
  const config = require(path.join(__dirname, "../../firebase.json"));
  for (const rule of config.hosting.headers) {
    if (!/ttf|otf|png/.test(rule.source)) continue;
    for (const h of rule.headers) {
      if (h.key === "Cache-Control") assert.strictEqual(h.value, "no-cache");
    }
  }
});
