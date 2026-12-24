// Font con l'impronta nel nome (giro 14, punto 3): dopo la build copia ogni
// font di FontManifest.json in <nome>.f-<12 cifre dell'impronta>.<est> e
// aggiorna il manifest (che è no-cache). Un font cambiato ha così un
// indirizzo nuovo. Uso: node tool/fingerprint_fonts.cjs build/web
const crypto = require("node:crypto");
const fs = require("node:fs");
const path = require("node:path");

function fingerprintFonts(webDir) {
  const assets = path.join(webDir, "assets");
  const manifestPath = path.join(assets, "FontManifest.json");
  const manifest = JSON.parse(fs.readFileSync(manifestPath, "utf8"));
  const renamed = [];
  for (const family of manifest) {
    for (const font of family.fonts) {
      const clean = font.asset.replace(/\.f-[0-9a-f]{12}(\.[^./]+)$/, "$1");
      const file = path.join(assets, clean);
      const bytes = fs.readFileSync(file);
      const hash = crypto.createHash("sha256").update(bytes).digest("hex");
      const ext = path.extname(clean);
      const named = `${clean.slice(0, -ext.length)}.f-${hash.slice(0, 12)}${ext}`;
      fs.writeFileSync(path.join(assets, named), bytes);
      font.asset = named;
      renamed.push(named);
    }
  }
  fs.writeFileSync(manifestPath, JSON.stringify(manifest));
  return renamed;
}

if (require.main === module) {
  const dir = process.argv[2] || "build/web";
  for (const name of fingerprintFonts(dir)) console.log("  font: " + name);
}

module.exports = {fingerprintFonts};
