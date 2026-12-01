// Test delle regole del budget previsto per categoria (Budget 2, punti 1-2,
// 1.109.0): trips/{tripId}/budgetPlans/group lo leggono i membri e lo
// scrive solo l'organizzatore; il previsto personale per categoria
// (budgetPrivateOwners/{uid}/settings/personalPlan) solo il suo autore.

import {test} from 'node:test';

import {
  MEMBER,
  OTHER_MEMBER,
  OUTSIDER,
  OWNER,
  TRIP,
  assertFails,
  assertSucceeds,
  db,
  doc,
  getDoc,
  serverTimestamp,
  setDoc,
  setupSectionRules,
} from './section-rules-support.mjs';

setupSectionRules('demo-amaterasu-budget-plans');

const plan = (extra = {}) => ({
  currency: 'EUR',
  categories: {food: 50000, transport: 30000},
  updatedAt: serverTimestamp(),
  ...extra,
});
const group = (uid) => doc(db(uid), 'trips', TRIP, 'budgetPlans', 'group');
const mine = (uid, owner = uid) => doc(db(uid), 'trips', TRIP,
  'budgetPrivateOwners', owner, 'settings', 'personalPlan');

test('group plan: the owner writes, members read, others not', async () => {
  await assertSucceeds(setDoc(group(OWNER), plan({updatedByUid: OWNER})));
  await assertSucceeds(getDoc(group(MEMBER)));
  await assertFails(getDoc(group(OUTSIDER)));
  await assertFails(setDoc(group(MEMBER), plan({updatedByUid: MEMBER})));
  await assertFails(setDoc(doc(db(OWNER), 'trips', TRIP, 'budgetPlans', 'x'),
    plan({updatedByUid: OWNER})));
});

test('group plan: valid fields only', async () => {
  for (const bad of [
    {currency: 'euro'},
    {categories: 'food'},
    {extra: true},
    {updatedByUid: MEMBER},
  ]) {
    await assertFails(setDoc(group(OWNER), plan({updatedByUid: OWNER, ...bad})));
  }
});

test('personal plan: only its author', async () => {
  await assertSucceeds(setDoc(mine(MEMBER), plan()));
  await assertSucceeds(getDoc(mine(MEMBER)));
  await assertFails(getDoc(mine(OTHER_MEMBER, MEMBER)));
  await assertFails(setDoc(mine(OTHER_MEMBER, MEMBER), plan()));
  await assertFails(setDoc(mine(MEMBER), plan({extra: 1})));
});
