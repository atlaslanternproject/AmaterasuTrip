// Test delle regole dell'origine di un elemento (sectionOrigin): un
// ristorante o un luogo nato da un'attività della bucket list e un articolo
// di Shopping nato da una voce di checklist tengono solo il collegamento
// (sezione + id, e per la checklist l'id della lista).

import {test} from 'node:test';

import {
  MEMBER,
  TRIP,
  assertFails,
  assertSucceeds,
  base,
  db,
  doc,
  setDoc,
  setupSectionRules,
} from './section-rules-support.mjs';

setupSectionRules('demo-amaterasu-section-origin-rules');

const required = {
  restaurants: {name: 'Ichiran', status: 'toTry'},
  savedPlaces: {name: 'Inari', category: 'sight'},
  shoppingItems: {name: 'Tè', bought: false},
};
const ref = (coll, id) => doc(db(MEMBER), 'trips', TRIP, coll, id);
const item = (coll, extra) => ({...base(MEMBER), ...required[coll], ...extra});

for (const coll of ['restaurants', 'savedPlaces']) {
  test(`${coll}: origin from the bucket list`, async () => {
    await assertSucceeds(setDoc(ref(coll, 'plain'), item(coll, {})));
    await assertSucceeds(setDoc(ref(coll, 'ok'), item(coll, {
      originSection: 'bucketList', originId: 'act_1-A',
    })));
    for (const bad of [
      {originSection: 'bucketList'},
      {originId: 'act1'},
      {originSection: 'budget', originId: 'act1'},
      {originSection: 'bucketList', originId: 'con spazio'},
      {originSection: 'bucketList', originId: ''},
      {originSection: 'bucketList', originId: 'a'.repeat(201)},
      {originSection: 'bucketList', originId: 'act1', originParentId: 'l1'},
    ]) {
      await assertFails(setDoc(ref(coll, 'bad'), item(coll, bad)));
    }
  });
}

test('shoppingItems: origin from a checklist entry', async () => {
  await assertSucceeds(setDoc(ref('shoppingItems', 'ok'), item('shoppingItems', {
    originSection: 'checklists', originId: 'entry1', originParentId: 'list1',
  })));
  for (const bad of [
    {originSection: 'checklists', originId: 'entry1', originParentId: 'a b'},
    {originSection: 'notes', originId: 'entry1'},
    {originSection: 'checklists'},
  ]) {
    await assertFails(setDoc(ref('shoppingItems', 'bad'), item('shoppingItems', bad)));
  }
});
