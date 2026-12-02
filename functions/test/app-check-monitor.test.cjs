// Test di App Check in sola verifica (1.116.0): una chiamata senza token
// App Check è segnalata (false) ma non bloccata; con il token è valida.
const test = require('node:test');
const assert = require('node:assert/strict');

const {noteAppCheck} = require('../lib/shared/app-check-monitor.js');
const {requireVerifiedUid} = require('../lib/shared/require-verified-uid.js');

test('without App Check: noted, not blocked', () => {
  assert.equal(noteAppCheck({auth: {uid: 'u'}, data: {}}), false);
  // The verified user check still answers as before.
  assert.equal(requireVerifiedUid({
    auth: {uid: 'u', token: {email_verified: true}}, data: {},
  }), 'u');
});

test('with a verified App Check token', () => {
  assert.equal(noteAppCheck({app: {appId: 'web'}, auth: null, data: {}}), true);
});
