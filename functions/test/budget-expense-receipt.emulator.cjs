"use strict";

// Giro 12, blocco A: setBudgetExpenseReceipt con gli emulatori. Chi ha
// creato la spesa e l'Organizzatore aggiungono e tolgono la ricevuta; un
// altro viaggiatore, un Solo lettura e un estraneo sono rifiutati. Importi,
// versione e modifica in sospeso restano identici; lo Storico mostra il
// cambio. Uso: tool/check_all.sh (emu_expense_receipt).

const assert = require("node:assert/strict");
const {initializeApp} = require("firebase-admin/app");
const {getAuth} = require("firebase-admin/auth");
const {getFirestore, Timestamp} = require("firebase-admin/firestore");

const projectId = process.env.GCLOUD_PROJECT || "demo-amaterasu-receipt";
if (!projectId.startsWith("demo-") ||
    !process.env.FIRESTORE_EMULATOR_HOST ||
    !process.env.FIREBASE_AUTH_EMULATOR_HOST ||
    !process.env.FIREBASE_FUNCTIONS_EMULATOR_HOST) {
  throw new Error("STOP: demo project and local emulators required.");
}

initializeApp({projectId});
const db = getFirestore();
const auth = getAuth();
const authHost = process.env.FIREBASE_AUTH_EMULATOR_HOST;
const base = `http://${process.env.FIREBASE_FUNCTIONS_EMULATOR_HOST}/` +
  `${projectId}/europe-west1`;
const tripId = "receiptTrip";
const [O, B, C, V, X] = ["rcOwner", "rcCreator", "rcOther", "rcViewer",
  "rcOutsider"];
const tokens = {};
const money = (minorUnits) => ({currency: "EUR", minorUnits});
const snapshot = {
  total: money(6000), status: "paid",
  shares: {[O]: money(3000), [B]: money(3000)}, advances: {[B]: money(6000)},
};
const link = "https://drive.google.com/file/d/receipt1/view";

async function signIn(email, password) {
  const response = await fetch(`http://${authHost}/identitytoolkit.googleapis.com/v1/` +
    "accounts:signInWithPassword?key=demo", {
    method: "POST", headers: {"Content-Type": "application/json"},
    body: JSON.stringify({email, password, returnSecureToken: true}),
  });
  const body = await response.json();
  assert.equal(response.status, 200, JSON.stringify(body));
  return body.idToken;
}

async function call(name, who, data) {
  const response = await fetch(`${base}/${name}`, {
    method: "POST",
    headers: {"Content-Type": "application/json",
      ...(who ? {"Authorization": `Bearer ${tokens[who]}`} : {})},
    body: JSON.stringify({data: {tripId, ...data}}),
  });
  const body = await response.json();
  if (!response.ok || body.error) {
    const error = new Error(`${name}: ${JSON.stringify(body.error || body)}`);
    error.status = body.error?.status;
    error.serverMessage = body.error?.message;
    throw error;
  }
  return body.result;
}

async function rejects(label, status, message, fn) {
  try {
    await fn();
  } catch (error) {
    assert.equal(error.status, status, `${label}: ${error.message}`);
    if (message) assert.equal(error.serverMessage, message, label);
    console.log("PASS (rejected):", label, "-", status, error.serverMessage);
    return;
  }
  assert.fail(`Must reject: ${label}`);
}

const expenseRef = (id) => db.collection("trips").doc(tripId)
  .collection("budgetSharedExpenses").doc(id);
const setReceipt = (who, expenseId, value, extra = {}) =>
  call("setBudgetExpenseReceipt", who, {expenseId, link: value, ...extra});

(async () => {
  const password = "LocalTest-Only-2026!";
  for (const uid of [O, B, C, V, X]) {
    await auth.createUser({
      uid, email: `${uid}@receipt.example`, password, emailVerified: true,
    });
    tokens[uid] = await signIn(`${uid}@receipt.example`, password);
  }
  await db.collection("trips").doc(tripId).set({
    ownerUid: O, memberUids: [O, B, C, V], viewerUids: [V],
    status: "active", currency: "EUR", name: "Receipt",
  });
  const updatedAt = Timestamp.fromMillis(Date.UTC(2026, 11, 20));
  const proposalAt = Timestamp.fromMillis(Date.now() - 24 * 3600 * 1000);
  for (const [id, creator] of [["exp1", B], ["expViewer", V]]) {
    await expenseRef(id).set({
      title: "Cena", snapshot, participantUids: [O, B],
      participantNames: {[O]: "olga", [B]: "bruno"}, createdByUid: creator,
      visibility: "shared", version: 1, lifecycle: "active", updatedAt,
    });
  }
  await expenseRef("exp1").collection("revisions").doc("1").set({
    number: 1, snapshot, actorUid: B, createdAt: updatedAt,
  });
  const proposal = {
    baseVersion: 1, proposedSnapshot: snapshot, requiredUids: [O],
    approvedUids: [], state: "pending", createdByUid: B,
    createdAt: proposalAt,
  };
  await expenseRef("exp1").collection("proposals").doc("p1").set(proposal);

  assert.deepEqual(await setReceipt(B, "exp1", link), {changed: true});
  let doc = (await expenseRef("exp1").get()).data();
  assert.equal(doc.link, link);
  assert.equal(doc.version, 1);
  assert.deepEqual(doc.snapshot, snapshot);
  assert.equal(doc.updatedAt.toMillis(), updatedAt.toMillis());
  const after = (await expenseRef("exp1").collection("proposals").doc("p1")
    .get()).data();
  assert.equal(after.state, "pending");
  assert.equal(after.createdAt.toMillis(), proposalAt.toMillis());
  assert.equal((await expenseRef("exp1").collection("proposals").get()).size,
    1);
  console.log("PASS: the creator adds the receipt, money and proposal stay");

  assert.deepEqual(await setReceipt(B, "exp1", link), {changed: false});
  assert.deepEqual(await setReceipt(O, "exp1", null), {changed: true});
  doc = (await expenseRef("exp1").get()).data();
  assert.equal(doc.link, undefined);
  assert.equal(doc.version, 1);
  console.log("PASS: the organiser removes the receipt");

  await rejects("another traveller", "PERMISSION_DENIED",
    "Creator or organiser only.", () => setReceipt(C, "exp1", link));
  await rejects("read only, even as creator", "PERMISSION_DENIED",
    "Read only.", () => setReceipt(V, "expViewer", link));
  await rejects("outsider", "PERMISSION_DENIED", "Membership required.",
    () => setReceipt(X, "exp1", link));
  await rejects("without sign-in", "UNAUTHENTICATED", null,
    () => setReceipt(null, "exp1", link));
  await rejects("amounts ride along", "INVALID_ARGUMENT",
    "Only the receipt link.",
    () => setReceipt(B, "exp1", link, {snapshot: {}}));
  await rejects("not https", "INVALID_ARGUMENT", "Invalid receipt link.",
    () => setReceipt(B, "exp1", "http://example.com/r.pdf"));
  await rejects("unknown expense", "NOT_FOUND", "Expense not found.",
    () => setReceipt(B, "nope", link));
  doc = (await expenseRef("exp1").get()).data();
  assert.equal(doc.link, undefined);

  const history = await call("listBudgetHistory", B, {expenseId: "exp1"});
  const types = history.events.map((e) => `${e.type}:${e.actorUid}`);
  assert.ok(types.includes(`receiptAdded:${B}`), types.join());
  assert.ok(types.includes(`receiptRemoved:${O}`), types.join());
  console.log("PASS: the history shows who added and removed the receipt");
  console.log("ALL RECEIPT SCENARIOS PASSED");
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
