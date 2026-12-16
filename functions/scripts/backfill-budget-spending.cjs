"use strict";

// Script una tantum (quarto giro): crea i riepiloghi "Hai speso" di tutti
// i viaggi con lo stesso codice di updateBudgetSpending. Di serie è una
// PROVA (conta e stampa). Si lancia solo DOPO il deploy della funzione.
// Prima: cd functions && npm run build. Credenziali: gcloud ADC.
const admin = require("../node_modules/firebase-admin");
const {FieldValue} = require("../node_modules/firebase-admin/firestore");
const {backfillBudgetSpending} =
  require("../lib/budget/budget-spending-backfill.js");

const args = process.argv.slice(2);
const match = args.find((value) => value.startsWith("--project="));
const projectId = match ? match.slice("--project=".length) : "";
const apply = args.includes("--apply");
if (!/^[a-z][a-z0-9-]{4,29}$/.test(projectId)) {
  console.error("Required: --project=PROJECT_ID [--apply --confirm-production-write]");
  process.exit(2);
}
if (apply && !args.includes("--confirm-production-write")) {
  console.error("Write requires --apply --confirm-production-write");
  process.exit(2);
}
admin.initializeApp({
  credential: admin.credential.applicationDefault(),
  projectId,
});
backfillBudgetSpending(admin.firestore(), apply, FieldValue.serverTimestamp())
  .then((report) => console.log(JSON.stringify({projectId, ...report})))
  .catch((error) => {
    console.error(error.message);
    process.exitCode = 1;
  });
