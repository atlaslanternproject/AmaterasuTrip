// Giro 11 (J, 2.1.0): i dati dei link leggibili (readableLinks, indice per
// viaggio, richieste di entrare, contatori dei tentativi) li leggono e
// scrivono SOLO le functions. Nessuno li vede dall'app, nemmeno
// l'Organizzatore (che li chiede a getReadableLinks).
// Uso: firebase emulators:exec --config firebase.emulators.security-test.json
//   --project demo-amaterasu-rules --only firestore
//   "node --test rules-tests/sections/readable-links.test.mjs"

import {test} from 'node:test';

import {
  OUTSIDER,
  OWNER,
  TRIP,
  assertFails,
  db,
  doc,
  getDoc,
  setDoc,
  setupSectionRules,
} from './section-rules-support.mjs';

setupSectionRules('demo-amaterasu-links-rules');

const paths = [
  ['readableLinks', 'giappone-2027-volpe-blu'],
  ['readableLinkIndex', TRIP],
  ['tripJoinRequests', `${TRIP}_${OUTSIDER}`],
  ['linkAttempts', 'abc'],
];

for (const [collection, id] of paths) {
  test(`${collection}: server only`, async () => {
    for (const uid of [OWNER, OUTSIDER, null]) {
      const ref = doc(db(uid), collection, id);
      await assertFails(getDoc(ref));
      await assertFails(setDoc(ref, {tripId: TRIP, status: 'active'}));
    }
  });
}
