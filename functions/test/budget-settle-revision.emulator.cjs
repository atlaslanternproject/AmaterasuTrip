"use strict";

// Regola dei 3 giorni: test con emulatori (Firestore, Auth, Functions) di
// settleBudgetRevision (dopo 3 giorni vale da sola, prima decide solo
// l'organizzatore) e di approveBudgetRevision, che ora usa lo stesso
// blocco applyBudgetRevision. Uso: tool/check_all.sh (emu_settle_revision).

const assert = require("node:assert/strict");
const {initializeApp} = require("firebase-admin/app");
const {getAuth} = require("firebase-admin/auth");
const {getFirestore, Timestamp} = require("firebase-admin/firestore");

const projectId = process.env.GCLOUD_PROJECT || "demo-amaterasu-revision";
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
const tripId = "revisionTrip";
const A = "revOwner";
const B = "revMember";
const C = "revOutsider";
const tokens = {};
let seq = 0;
const newId = (prefix) => `${prefix}${++seq}x${Date.now()}`;
const DAY = 24 * 60 * 60 * 1000;

const money = (minorUnits) => ({currency: "EUR", minorUnits});
const snap = (aShare, bShare) => ({
  total: money(aShare + bShare),
  status: "paid",
  shares: {[A]: money(aShare), [B]: money(bShare)},
  advances: {[A]: money(aShare + bShare)},
});

async function signIn(email, password) {
  const response = await fetch(`http://${authHost}/identitytoolkit.googleapis.com/v1/` +
    "accounts:signInWithPassword?key=demo", {
    method: "POST",
    headers: {"Content-Type": "application/json"},
    body: JSON.stringify({email, password, returnSecureToken: true}),
  });
  const body = await response.json();
  assert.equal(response.status, 200, JSON.stringify(body));
  return body.idToken;
}

async function call(name, who, data) {
  const response = await fetch(`${base}/${name}`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "Authorization": `Bearer ${tokens[who]}`,
    },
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

/** An expense (A paid 100, half each) with a pending proposal [ageMs] old. */
async function pending(ageMs, {refund = false} = {}) {
  const expenseId = newId("exp");
  const proposalId = newId("prop");
  await expenseRef(expenseId).set({
    title: "Cena " + expenseId,
    snapshot: snap(5000, 5000),
    participantUids: [A, B],
    participantNames: {[A]: "anna", [B]: "bruno"},
    version: 1,
    lifecycle: "active",
  });
  await expenseRef(expenseId).collection("proposals").doc(proposalId).set({
    baseVersion: 1,
    proposedSnapshot: snap(3000, 7000),
    requiredUids: [B],
    approvedUids: [],
    state: "pending",
    createdByUid: A,
    createdAt: Timestamp.fromMillis(Date.now() - ageMs),
  });
  if (refund) {
    await expenseRef(expenseId).collection("reimbursements").doc("r1").set({
      debtorUid: B, creditorUid: A, minorUnits: 100, status: "pending",
    });
  }
  return {expenseId, proposalId};
}

const settle = (who, ids, decision) =>
  call("settleBudgetRevision", who, {...ids, decision});

async function expectApplied(ids, flag) {
  const expense = (await expenseRef(ids.expenseId).get()).data();
  assert.equal(expense.version, 2);
  assert.equal(expense.snapshot.shares[B].minorUnits, 7000);
  const proposal = (await expenseRef(ids.expenseId).collection("proposals")
    .doc(ids.proposalId).get()).data();
  assert.equal(proposal.state, "applied");
  assert.equal(proposal.appliedVersion, 2);
  if (flag) assert.equal(proposal[flag], true);
  const revision = await expenseRef(ids.expenseId).collection("revisions")
    .doc("2").get();
  assert.ok(revision.exists);
}

(async () => {
  const password = "LocalTest-Only-2026!";
  for (const uid of [A, B, C]) {
    await auth.createUser({
      uid, email: `${uid}@revision.example`, password, emailVerified: true,
    });
    tokens[uid] = await signIn(`${uid}@revision.example`, password);
  }
  await db.collection("trips").doc(tripId).set({
    ownerUid: A, memberUids: [A, B], status: "active",
    currency: "EUR", name: "Revision rule",
  });

  const due = await pending(4 * DAY);
  const result = await settle(B, due);
  assert.equal(result.applied, true);
  await expectApplied(due, "autoApplied");
  console.log("PASS: after 3 days the proposal applies by itself");

  const fresh = await pending(DAY);
  await rejects("before 3 days", "FAILED_PRECONDITION", "Not due yet.",
    () => settle(B, fresh));
  await rejects("only the organiser decides early", "PERMISSION_DENIED",
    "Organiser only.", () => settle(B, fresh, true));
  await rejects("outsider", "PERMISSION_DENIED", "Membership required.",
    () => settle(C, fresh));
  await settle(A, fresh, true);
  await expectApplied(fresh, "decidedByOwner");
  console.log("PASS: the organiser applies before 3 days");

  const no = await pending(DAY);
  const rejected = await settle(A, no, false);
  assert.equal(rejected.state, "rejected");
  const after = (await expenseRef(no.expenseId).get()).data();
  assert.equal(after.version, 1);
  console.log("PASS: the organiser rejects, the expense stays");

  await rejects("already decided", "FAILED_PRECONDITION",
    "Proposal is not current.", () => settle(B, due));
  const locked = await pending(4 * DAY, {refund: true});
  await rejects("reimbursements lock the revision", "FAILED_PRECONDITION",
    "Reimbursements prevent automatic revision.", () => settle(B, locked));

  const approved = await pending(DAY);
  const ok = await call("approveBudgetRevision", B, {
    ...approved, approved: true,
  });
  assert.equal(ok.applied, true);
  await expectApplied(approved);
  console.log("PASS: approveBudgetRevision still applies (shared block)");
  console.log("ALL REVISION RULE SCENARIOS PASSED");
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
