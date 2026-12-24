// Giro 11 (G, 2.1.0): le regole seguono la tabella unica dei permessi
// (shared/trip-permissions.json). Organizzatore = alice (ownerUid),
// Può modificare = bob (nessun ruolo salvato, come i viaggi di oggi),
// Solo lettura = carol (in viewerUids). Prova sui Trasporti, comuni a
// tutte le sezioni (sectionCreateOk/UpdateOk/DeleteOk), e sul viaggio.
// Uso: firebase emulators:exec --config firebase.emulators.security-test.json
//   --project demo-amaterasu-rules --only firestore
//   "node --test rules-tests/sections/roles.test.mjs"

import {readFileSync} from 'node:fs';
import {beforeEach, test} from 'node:test';

import {
  MEMBER,
  OTHER_MEMBER,
  OWNER,
  TRIP,
  assertFails,
  assertSucceeds,
  base,
  db,
  deleteDoc,
  doc,
  env,
  getDoc,
  serverTimestamp,
  setDoc,
  setupSectionRules,
  updateDoc,
} from './section-rules-support.mjs';

setupSectionRules('demo-amaterasu-roles-rules');

const table = JSON.parse(readFileSync(
  new URL('../../shared/trip-permissions.json', import.meta.url), 'utf8'));
const uidOf = {organizer: OWNER, editor: MEMBER, viewer: OTHER_MEMBER};
const allowed = (action, role) => table.actions[action].includes(role);

beforeEach(async () => {
  await env.testEnv.withSecurityRulesDisabled(async (context) => {
    await updateDoc(doc(context.firestore(), 'trips', TRIP), {
      viewerUids: [OTHER_MEMBER],
    });
  });
});

const item = (uid) => ({
  ...base(uid),
  type: 'train',
  status: 'booked',
  departureDate: '2027-04-12',
});
const ref = (uid, id) => doc(db(uid), 'trips', TRIP, 'transports', id);

async function seed(createdByUid, id) {
  await env.testEnv.withSecurityRulesDisabled(async (context) => {
    await setDoc(doc(context.firestore(), 'trips', TRIP, 'transports', id), {
      ...item(createdByUid),
      createdAt: new Date('2026-11-01T10:00:00Z'),
      updatedAt: new Date('2026-11-01T10:00:00Z'),
    });
  });
}

const expectRule = (ok, promise) =>
  ok ? assertSucceeds(promise) : assertFails(promise);

for (const role of table.roles) {
  const uid = uidOf[role];

  test(`${role}: view`, async () => {
    await seed(OWNER, 'seen');
    await expectRule(allowed('view', role), getDoc(ref(uid, 'seen')));
  });

  test(`${role}: add and edit items`, async () => {
    await expectRule(allowed('addEdit', role),
      setDoc(ref(uid, `new-${role}`), item(uid)));
    await seed(MEMBER, 'edit-me');
    await expectRule(allowed('addEdit', role), updateDoc(ref(uid, 'edit-me'), {
      carrier: 'JR', updatedByUid: uid, updatedAt: serverTimestamp(),
    }));
  });

  test(`${role}: delete own items`, async () => {
    await seed(uid, `own-${role}`);
    await expectRule(allowed('deleteOwn', role),
      deleteDoc(ref(uid, `own-${role}`)));
  });

  test(`${role}: delete items of others`, async () => {
    const other = role === 'editor' ? OTHER_MEMBER : MEMBER;
    await seed(other, `theirs-${role}`);
    await expectRule(allowed('deleteOthers', role),
      deleteDoc(ref(uid, `theirs-${role}`)));
  });

  test(`${role}: trip settings`, async () => {
    await expectRule(allowed('tripSettings', role),
      updateDoc(doc(db(uid), 'trips', TRIP), {name: 'Giappone'}));
  });
}

test('nobody changes viewerUids from the app, not even the organiser', async () => {
  await assertFails(updateDoc(doc(db(OWNER), 'trips', TRIP), {viewerUids: []}));
  await assertFails(updateDoc(doc(db(OTHER_MEMBER), 'trips', TRIP),
    {viewerUids: []}));
});

test('a trip of today (no viewerUids): every member may edit', async () => {
  await env.testEnv.withSecurityRulesDisabled(async (context) => {
    await setDoc(doc(context.firestore(), 'trips', TRIP), {
      name: 'Japan',
      ownerUid: OWNER,
      memberUids: [OWNER, MEMBER, OTHER_MEMBER],
      status: 'active',
    });
  });
  await assertSucceeds(setDoc(ref(OTHER_MEMBER, 'old'), item(OTHER_MEMBER)));
});
