"use strict";

// Giro 12, blocco B: saveTripDriveFolders con gli emulatori. Solo
// l'Organizzatore salva gli id delle sottocartelle Drive; Può modificare,
// Solo lettura ed estranei sono rifiutati; senza cartella Drive niente.
// Cambiando la cartella (updateTripCloudArchive) gli id vecchi spariscono.
// Uso: tool/check_all.sh (emu_drive_folders).

const assert = require("node:assert/strict");
const {initializeApp} = require("firebase-admin/app");
const {getAuth} = require("firebase-admin/auth");
const {getFirestore} = require("firebase-admin/firestore");

const projectId = process.env.GCLOUD_PROJECT || "demo-amaterasu-drive";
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
const [O, E, V, X] = ["dfOwner", "dfEditor", "dfViewer", "dfOutsider"];
const tokens = {};
const id = (c) => c.repeat(20);
const folders = {expenses: id("e"), memories: id("m"), bookings: id("b")};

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
    body: JSON.stringify({data}),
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

const archive = (folderId) => ({
  provider: "google_drive", folderId, folderName: "Giappone 2027",
  folderUrl: `https://drive.google.com/drive/folders/${folderId}`,
  accountEmail: null,
});

(async () => {
  const password = "LocalTest-Only-2026!";
  for (const uid of [O, E, V, X]) {
    await auth.createUser({
      uid, email: `${uid}@drive.example`, password, emailVerified: true,
    });
    tokens[uid] = await signIn(`${uid}@drive.example`, password);
  }
  const trip = db.collection("trips").doc("driveTrip");
  await trip.set({
    ownerUid: O, memberUids: [O, E, V], viewerUids: [V], status: "active",
    currency: "EUR", name: "Drive", cloudArchive: archive(id("r")),
  });
  await db.collection("trips").doc("noFolder").set({
    ownerUid: O, memberUids: [O], status: "active", currency: "EUR",
    name: "No folder",
  });
  const save = (who, tripId, value = folders) =>
    call("saveTripDriveFolders", who, {tripId, folders: value});

  assert.deepEqual(await save(O, "driveTrip"), {saved: true});
  let data = (await trip.get()).data();
  assert.deepEqual(data.cloudArchive.subfolderIds, folders);
  assert.equal(data.cloudArchive.folderId, id("r"));
  console.log("PASS: the organiser saves the subfolder ids");

  await rejects("can edit", "PERMISSION_DENIED",
    "Only the organiser can do this.", () => save(E, "driveTrip"));
  await rejects("read only", "PERMISSION_DENIED",
    "Only the organiser can do this.", () => save(V, "driveTrip"));
  await rejects("outsider", "PERMISSION_DENIED",
    "Only the organiser can do this.", () => save(X, "driveTrip"));
  await rejects("without sign-in", "UNAUTHENTICATED", null,
    () => save(null, "driveTrip"));
  await rejects("no Drive folder", "FAILED_PRECONDITION", "No Drive folder.",
    () => save(O, "noFolder"));
  await rejects("root as a subfolder", "INVALID_ARGUMENT",
    "Invalid Drive folders.",
    () => save(O, "driveTrip", {expenses: id("r")}));
  await rejects("unknown role", "INVALID_ARGUMENT", "Invalid Drive folders.",
    () => save(O, "driveTrip", {photos: id("p")}));

  await call("updateTripCloudArchive", O,
    {tripId: "driveTrip", archive: archive(id("n"))});
  data = (await trip.get()).data();
  assert.equal(data.cloudArchive.folderId, id("n"));
  assert.equal(data.cloudArchive.subfolderIds, undefined);
  console.log("PASS: a new folder drops the old subfolder ids");
  console.log("ALL DRIVE FOLDER SCENARIOS PASSED");
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
