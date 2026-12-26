"use strict";

// Giro 15 (2.1.4): test con emulatori del vecchio link di invito. Con un
// codice valido acceptTripInvite crea una richiesta di entrare (non un
// membro); dopo Approva la persona entra come "Puo' modificare". Codice
// sbagliato o link revocato: nessuna richiesta. Uso: tool/check_all.sh.

const assert = require("node:assert/strict");
const {initializeApp} = require("firebase-admin/app");
const {getAuth} = require("firebase-admin/auth");
const {getFirestore} = require("firebase-admin/firestore");

const projectId = process.env.GCLOUD_PROJECT || "demo-amaterasu-oldinvite";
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
const tripId = "oldInviteTrip";
const A = "oldOwner";
const B = "oldMember";
const C = "oldGuest";
const D = "oldWrong";
const tokens = {};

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
  const headers = {"Content-Type": "application/json"};
  if (who) headers.Authorization = `Bearer ${tokens[who]}`;
  const response = await fetch(`${base}/${name}`, {
    method: "POST",
    headers,
    body: JSON.stringify({data}),
  });
  const body = await response.json();
  if (!response.ok || body.error) {
    const error = new Error(`${name}: ${JSON.stringify(body.error || body)}`);
    error.status = body.error?.status;
    throw error;
  }
  return body.result;
}

async function rejects(label, status, fn) {
  try {
    await fn();
  } catch (error) {
    assert.equal(error.status, status, `${label}: ${error.message}`);
    console.log("PASS (rejected):", label, "-", status);
    return;
  }
  assert.fail(`Must reject: ${label}`);
}

const trip = () => db.collection("trips").doc(tripId);

(async () => {
  const password = "LocalTest-Only-2026!";
  for (const uid of [A, B, C, D]) {
    await auth.createUser({
      uid, email: `${uid}@old.example`, password, emailVerified: true,
    });
    tokens[uid] = await signIn(`${uid}@old.example`, password);
    await db.collection("viaggiatori").doc(uid).set({username: `u_${uid}`});
  }
  await trip().set({
    ownerUid: A, memberUids: [A, B], status: "active",
    currency: "EUR", name: "PROVA vecchio link", destination: "Kyoto",
  });
  await trip().collection("members").doc(B).set({uid: B, role: "traveler"});
  const request = (uid) =>
    db.collection("tripJoinRequests").doc(`${tripId}_${uid}`).get();

  const {token} = await call("createTripInvite", A, {tripId});
  const answer = await call("acceptTripInvite", C,
    {tripId, token, presenceConfirmed: true});
  assert.equal(answer.accepted, false);
  assert.equal(answer.requested, true);
  assert.equal(answer.trip.name, "PROVA vecchio link");
  assert.ok((await request(C)).exists);
  assert.equal((await request(C)).data().slug, undefined);
  assert.deepEqual((await trip().get()).data().memberUids, [A, B]);
  assert.ok(!(await trip().collection("members").doc(C).get()).exists);
  console.log("PASS: a valid old link creates a request, not a member");

  const links = await call("getReadableLinks", A, {tripId});
  assert.deepEqual(links.requests.map((r) => r.username), [`u_${C}`]);
  await call("decideTripJoin", A, {tripId, targetUid: C, approve: true});
  assert.ok((await trip().get()).data().memberUids.includes(C));
  const member = (await trip().collection("members").doc(C).get()).data();
  assert.equal(member.role, "traveler");
  assert.ok(!(await request(C)).exists);
  console.log("PASS: after Approva C enters as Can edit");
  await rejects("already a member", "ALREADY_EXISTS",
    () => call("acceptTripInvite", C,
      {tripId, token, presenceConfirmed: true}));

  await rejects("wrong code", "PERMISSION_DENIED",
    () => call("acceptTripInvite", D,
      {tripId, token: "sbagliato", presenceConfirmed: true}));
  assert.ok(!(await request(D)).exists);
  console.log("PASS: a wrong code creates nothing");

  await call("revokeTripInvite", A, {tripId});
  await rejects("revoked link", "PERMISSION_DENIED",
    () => call("acceptTripInvite", D,
      {tripId, token, presenceConfirmed: true}));
  assert.ok(!(await request(D)).exists);
  assert.equal((await trip().get()).data().memberUids.includes(D), false);
  console.log("PASS: a revoked link creates nothing");
  console.log("ALL OLD INVITE SCENARIOS PASSED");
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
