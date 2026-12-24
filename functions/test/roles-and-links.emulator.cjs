"use strict";

// Giro 11, G e J (2.1.0): test con emulatori (Firestore, Auth, Functions)
// delle functions nuove, NON pubblicate. G: setTripMemberRole,
// transferTripOwnership, inviti solo per l'Organizzatore. J: invito
// leggibile con richiesta e approvazione, limite di tentativi, link di sola
// lettura senza account (mai spese o note, codici solo se scelti).
// Uso: tool/check_all.sh (emu_roles_links).

const assert = require("node:assert/strict");
const {initializeApp} = require("firebase-admin/app");
const {getAuth} = require("firebase-admin/auth");
const {getFirestore} = require("firebase-admin/firestore");

const projectId = process.env.GCLOUD_PROJECT || "demo-amaterasu-links";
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
const tripId = "linksTrip";
const A = "linkOwner";
const B = "linkMember";
const C = "linkGuest";
const D = "linkGuesser";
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
      uid, email: `${uid}@links.example`, password, emailVerified: true,
    });
    tokens[uid] = await signIn(`${uid}@links.example`, password);
    await db.collection("viaggiatori").doc(uid).set({username: `u_${uid}`});
  }
  await trip().set({
    ownerUid: A, memberUids: [A, B], status: "active",
    currency: "EUR", name: "Giappone 2027", destination: "Giappone",
  });
  await trip().collection("members").doc(B).set({uid: B, role: "traveler"});
  await trip().collection("stays").doc("s1").set({
    name: "Ryokan", checkInDate: "2027-08-10", confirmationCode: "ABC123",
    extras: {doorCode: "4321", wifiPassword: "secret"}, guestUids: [A, B],
  });
  await trip().collection("transports").doc("t1").set({
    type: "train", fromName: "Tokyo", toName: "Kyoto", bookingCode: "TRN9",
    departureDate: "2027-08-11", notes: "private note",
  });
  await trip().collection("itinerary").doc("i1").set({
    day: "2027-08-11", kind: "free", title: "Fushimi Inari", order: 0,
    note: "solo per noi",
  });
  await trip().collection("budgetSharedExpenses").doc("e1").set({title: "x"});
  await trip().collection("notes").doc("n1").set({title: "segreto"});

  // ---- G: roles ----
  await rejects("a traveller cannot change roles", "PERMISSION_DENIED",
    () => call("setTripMemberRole", B, {tripId, targetUid: A, role: "viewer"}));
  await call("setTripMemberRole", A, {tripId, targetUid: B, role: "viewer"});
  assert.deepEqual((await trip().get()).data().viewerUids, [B]);
  console.log("PASS: the organiser makes B Read only");
  await rejects("Read only cannot invite", "PERMISSION_DENIED",
    () => call("createTripInvite", B, {tripId}));
  await call("setTripMemberRole", A, {tripId, targetUid: B, role: "editor"});
  assert.deepEqual((await trip().get()).data().viewerUids, []);
  await rejects("Can edit cannot invite either (organiser only)",
    "PERMISSION_DENIED", () => call("createTripInvite", B, {tripId}));
  console.log("PASS: B back to Can edit");

  // ---- J: readable invite ----
  const {slug: invite} = await call("createReadableLink", A,
    {tripId, kind: "invite"});
  assert.match(invite, /^giappone-2027-[a-z]+-[a-z]+$/);
  console.log("PASS: readable invite", invite);
  await rejects("a traveller cannot make links", "PERMISSION_DENIED",
    () => call("createReadableLink", B, {tripId, kind: "invite"}));
  const asked = await call("requestTripJoin", C, {slug: invite});
  assert.equal(asked.trip.name, "Giappone 2027");
  let links = await call("getReadableLinks", A, {tripId});
  assert.equal(links.invite, invite);
  assert.deepEqual(links.requests.map((r) => r.username), [`u_${C}`]);
  assert.ok(!(await trip().get()).data().memberUids.includes(C));
  console.log("PASS: C asks, not a member until approved");
  await call("decideTripJoin", A, {tripId, targetUid: C, approve: true});
  assert.ok((await trip().get()).data().memberUids.includes(C));
  links = await call("getReadableLinks", A, {tripId});
  assert.equal(links.requests.length, 0);
  console.log("PASS: the organiser approves C");
  await rejects("already a member", "ALREADY_EXISTS",
    () => call("requestTripJoin", C, {slug: invite}));

  // Guessing: 10 wrong words, then even the right link stops.
  for (let i = 0; i < 10; i++) {
    await rejects(`wrong guess ${i + 1}`, "NOT_FOUND",
      () => call("requestTripJoin", D, {slug: `giappone-2027-x-y${i}`}));
  }
  await rejects("too many attempts", "RESOURCE_EXHAUSTED",
    () => call("requestTripJoin", D, {slug: invite}));
  // Giro 12 (C): only a hash, and it expires 24 hours after the last try.
  const attempts = await db.collection("linkAttempts").get();
  assert.ok(attempts.size >= 1);
  for (const doc of attempts.docs) {
    assert.ok(!doc.id.includes(D), "no raw uid in the key");
    assert.deepEqual(Object.keys(doc.data()).sort(),
      ["count", "expiresAt", "windowStart"]);
    const left = doc.get("expiresAt").toMillis() - Date.now();
    assert.ok(left > 23 * 3600 * 1000 && left <= 24 * 3600 * 1000, `${left}`);
  }
  console.log("PASS: the attempts counter keeps a hash and expires in 24 hours");

  // Regenerate: the old invite stops working.
  const {slug: invite2} = await call("createReadableLink", A,
    {tripId, kind: "invite"});
  assert.notEqual(invite2, invite);
  await rejects("old invite after regenerating", "NOT_FOUND",
    () => call("requestTripJoin", B, {slug: invite}));
  console.log("PASS: regenerated invite");

  // ---- J: read-only link, without an account ----
  const {slug: view} = await call("createReadableLink", A, {tripId,
    kind: "view", parts: {itinerary: true, staysTransports: true,
      bucket: false}});
  assert.match(view, /^giappone-2027-[a-z]+-[a-z]+-[0-9]{2}$/);
  const seen = await call("getTripView", null, {slug: view});
  assert.equal(seen.trip.name, "Giappone 2027");
  assert.equal(seen.stays[0].name, "Ryokan");
  assert.equal(seen.stays[0].confirmationCode, undefined);
  assert.equal(seen.stays[0].extras, undefined);
  assert.equal(seen.stays[0].guestUids, undefined);
  assert.equal(seen.transports[0].bookingCode, undefined);
  assert.equal(seen.transports[0].notes, undefined);
  assert.equal(seen.itinerary[0].title, "Fushimi Inari");
  assert.equal(seen.itinerary[0].note, undefined);
  assert.equal(seen.bucket, undefined);
  const text = JSON.stringify(seen);
  for (const secret of ["segreto", "4321", "secret", "ABC123", "TRN9"]) {
    assert.ok(!text.includes(secret), secret);
  }
  console.log("PASS: view link without expenses, notes or codes");
  const {slug: view2} = await call("createReadableLink", A, {tripId,
    kind: "view", parts: {bookingCodes: true}});
  const withCodes = await call("getTripView", null, {slug: view2});
  assert.equal(withCodes.stays[0].confirmationCode, "ABC123");
  assert.equal(withCodes.transports[0].bookingCode, "TRN9");
  console.log("PASS: booking codes only when chosen");
  await call("revokeReadableLink", A, {tripId, kind: "view"});
  await rejects("disabled view link", "NOT_FOUND",
    () => call("getTripView", null, {slug: view2}));
  console.log("PASS: Disattiva link");

  // ---- G: hand over the organiser ----
  await call("transferTripOwnership", A, {tripId, targetUid: B});
  const after = (await trip().get()).data();
  assert.equal(after.ownerUid, B);
  assert.ok(after.memberUids.includes(A));
  await rejects("the old organiser cannot make links", "PERMISSION_DENIED",
    () => call("createReadableLink", A, {tripId, kind: "invite"}));
  console.log("PASS: B is the organiser, A stays as Can edit");
  console.log("ALL ROLES AND LINKS SCENARIOS PASSED");
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
