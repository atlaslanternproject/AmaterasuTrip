// Test delle regole di "Hai speso X · gruppo Y" (terzo giro, blocco E):
// trips/{tripId}/budgetSpending/{uid} lo legge solo la sua persona (membro
// del viaggio); nessuno lo scrive o lo elenca dall'app (scrive il server).

import {test} from 'node:test';

import {
  MEMBER,
  OTHER_MEMBER,
  OUTSIDER,
  OWNER,
  TRIP,
  assertFails,
  assertSucceeds,
  collection,
  db,
  doc,
  env,
  getDoc,
  getDocs,
  setDoc,
  setupSectionRules,
} from './section-rules-support.mjs';

setupSectionRules('demo-amaterasu-budget-spending');

const summary = {currency: 'EUR', mineMinor: 1000, groupMinor: 3000,
  expenses: 1, missingFx: 0};
const mine = (uid, owner = uid) =>
  doc(db(uid), 'trips', TRIP, 'budgetSpending', owner);

async function seed(uid) {
  await env.testEnv.withSecurityRulesDisabled(async (context) => {
    await setDoc(doc(context.firestore(), 'trips', TRIP, 'budgetSpending',
      uid), summary);
  });
}

test('ognuno legge solo il suo riepilogo', async () => {
  await seed(MEMBER);
  await seed(OUTSIDER);
  await assertSucceeds(getDoc(mine(MEMBER)));
  await assertFails(getDoc(mine(OTHER_MEMBER, MEMBER)));
  await assertFails(getDoc(mine(OWNER, MEMBER)));
  // Not in the trip: not even a document with its own uid.
  await assertFails(getDoc(mine(OUTSIDER)));
});

test('nessuno lo scrive o lo elenca dall\'app', async () => {
  await assertFails(setDoc(mine(MEMBER), summary));
  await assertFails(setDoc(mine(OWNER), summary));
  await assertFails(getDocs(collection(db(OWNER), 'trips', TRIP,
    'budgetSpending')));
});
