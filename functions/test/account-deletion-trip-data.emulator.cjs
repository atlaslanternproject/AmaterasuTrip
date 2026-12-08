// Test sull'emulatore della pulizia dei dati di viaggio alla cancellazione
// dell'account (1.113.0): le note dell'utente (condivise e private), le sue
// checklist personali e il suo budget privato si eliminano, l'utente esce
// dai membri; restano le checklist condivise, le spese condivise e i dati
// degli altri; chi possiede un viaggio è fermato prima di qualsiasi
// eliminazione.
const test = require('node:test');
const assert = require('node:assert/strict');

const {initializeApp, deleteApp} = require('firebase-admin/app');
const {getFirestore} = require('firebase-admin/firestore');

const {
  ContentCleanupPort,
} = require('../lib/account-deletion/cleanup-account-trip-data.js');
const {
  cleanupAccountTripMemberships,
  AccountDeletionOwnerResolutionRequired,
} = require('../lib/account-deletion/account-deletion-cleanup-orchestrator.js');

if (!/^(127\.0\.0\.1|localhost):18080$/.test(
  process.env.FIRESTORE_EMULATOR_HOST || '')) {
  throw new Error('Firestore Emulator isolation guard failed.');
}

const app = initializeApp({projectId: 'demo-amaterasu-deletion'}, 'del');
const db = getFirestore(app);

test.after(async () => {
  await db.terminate();
  await deleteApp(app);
});

async function seed(id, ownerUid, memberUids) {
  const trip = db.collection('trips').doc(id);
  await trip.set({name: id, ownerUid, memberUids});
  for (const uid of memberUids) {
    await trip.collection('members').doc(uid).set({uid});
  }
  const add = (col, doc, data) => trip.collection(col).doc(doc).set(data);
  await add('notes', 'n-shared', {createdByUid: 'alice', visibility: 'shared'});
  await add('notes', 'n-private', {createdByUid: 'alice', visibility: 'private'});
  await add('notes', 'n-bob', {createdByUid: 'bob', visibility: 'shared'});
  await add('checklists', 'c-private',
    {createdByUid: 'alice', visibility: 'private'});
  await add('checklists', 'c-shared',
    {createdByUid: 'alice', visibility: 'shared'});
  await add('budgetSharedExpenses', 'e1', {
    participantUids: ['alice', 'bob'],
    participantNames: {alice: 'Alice', bob: 'Bob'},
  });
  await trip.collection('budgetPrivateOwners').doc('alice')
    .collection('expenses').doc('p1').set({title: 'Mia'});
  await trip.collection('budgetPrivateOwners').doc('alice')
    .collection('settings').doc('personalBudget').set({amountMinor: 1});
  await trip.collection('budgetPrivateOwners').doc('bob')
    .collection('expenses').doc('p2').set({title: 'Sua'});
  return trip;
}

const exists = async (ref) => (await ref.get()).exists;

test('a traveler: own content removed, shared data kept', async () => {
  const trip = await seed('t-member', 'bob', ['bob', 'alice']);
  const result = await cleanupAccountTripMemberships(
    new ContentCleanupPort(db), 'alice');
  assert.deepEqual(result.removedTripIds, ['t-member']);
  assert.equal(await exists(trip.collection('notes').doc('n-shared')), false);
  assert.equal(await exists(trip.collection('notes').doc('n-private')), false);
  assert.equal(await exists(trip.collection('notes').doc('n-bob')), true);
  assert.equal(
    await exists(trip.collection('checklists').doc('c-private')), false);
  assert.equal(
    await exists(trip.collection('checklists').doc('c-shared')), true);
  assert.equal(
    await exists(trip.collection('budgetSharedExpenses').doc('e1')), true);
  // 1.118.0: the name goes, so the app shows "Ex viaggiatore".
  assert.deepEqual(
    (await trip.collection('budgetSharedExpenses').doc('e1').get())
      .data().participantNames,
    {bob: 'Bob'},
  );
  assert.equal((await trip.collection('budgetPrivateOwners').doc('alice')
    .collection('expenses').get()).size, 0);
  assert.equal((await trip.collection('budgetPrivateOwners').doc('bob')
    .collection('expenses').get()).size, 1);
  const data = (await trip.get()).data();
  assert.deepEqual(data.memberUids, ['bob']);
  assert.equal(await exists(trip.collection('members').doc('alice')), false);
});

test('an owner is stopped before anything is deleted', async () => {
  const trip = await seed('t-owned', 'alice', ['alice', 'bob']);
  await assert.rejects(
    cleanupAccountTripMemberships(new ContentCleanupPort(db), 'alice'),
    AccountDeletionOwnerResolutionRequired,
  );
  assert.equal(await exists(trip.collection('notes').doc('n-shared')), true);
  assert.deepEqual((await trip.get()).data().memberUids, ['alice', 'bob']);
});
