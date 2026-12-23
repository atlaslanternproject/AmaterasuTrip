"use strict";

// Crea il viaggio di prova (quinto giro, scelta 5) SOLO nell'emulatore di
// Firestore, dai dati di test/fixtures/viaggio_prova.json. Rifiuta qualsiasi
// progetto vero: serve FIRESTORE_EMULATOR_HOST e un progetto "demo-...".
// NON lanciarlo sui dati veri (non può: si ferma da solo).
// Uso: firebase emulators:start --only firestore --project demo-amaterasu
//      FIRESTORE_EMULATOR_HOST=127.0.0.1:8080 \
//        node tool/crea_viaggio_prova.cjs --project=demo-amaterasu
const path = require("path");
const fs = require("fs");

const root = path.join(__dirname, "..");
const args = process.argv.slice(2);
const match = args.find((v) => v.startsWith("--project="));
const projectId = match ? match.slice("--project=".length) : "";

if (!process.env.FIRESTORE_EMULATOR_HOST) {
  console.error("Solo emulatore: imposta FIRESTORE_EMULATOR_HOST.");
  process.exit(2);
}
if (!/^demo-[a-z0-9-]{1,25}$/.test(projectId)) {
  console.error("Serve --project=demo-... (progetto solo emulatore).");
  process.exit(2);
}

const admin = require(path.join(root, "functions/node_modules/firebase-admin"));
const {Timestamp} = require(
  path.join(root, "functions/node_modules/firebase-admin/firestore"));
const data = JSON.parse(fs.readFileSync(
  path.join(root, "test/fixtures/viaggio_prova.json"), "utf8"));

const day = (text) => Timestamp.fromDate(new Date(`${text}T12:00:00Z`));
const money = (currency, minorUnits) => ({currency, minorUnits});

/** Writes the trip, its members' usernames and the shared expenses. */
async function main() {
  admin.initializeApp({projectId});
  const db = admin.firestore();
  const trip = db.collection("trips").doc(data.tripId);
  const batch = db.batch();
  batch.set(trip, {
    ...data.trip,
    startDate: day(data.trip.startDate),
    endDate: day(data.trip.endDate),
    createdAt: Timestamp.now(),
    updatedAt: Timestamp.now(),
  });
  for (const m of data.members) {
    batch.set(db.collection("usernames").doc(m.username), {uid: m.uid});
  }
  for (const e of data.expenses) {
    const c = e.total.currency;
    const map = (o) => Object.fromEntries(
      Object.entries(o).map(([uid, v]) => [uid, money(c, v)]));
    batch.set(trip.collection("budgetSharedExpenses").doc(e.id), {
      title: e.title,
      category: e.category,
      participantUids: e.participantUids,
      createdByUid: e.createdByUid,
      visibility: "shared",
      version: 1,
      expenseDate: day(e.day),
      createdAt: day(e.day),
      snapshot: {
        total: e.total,
        status: "paid",
        shares: map(e.shares),
        advances: map(e.advances),
      },
    });
  }
  await batch.commit();
  console.log(JSON.stringify({projectId, trip: data.tripId,
    expenses: data.expenses.length}));
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
