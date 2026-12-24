// Aiuti dei link leggibili (giro 11, J, 2.1.0): nome del link dal nome del
// viaggio piu' parole a caso, controllo del formato e limite di tentativi
// sbagliati (per utente o per indirizzo, salvato solo come impronta).

import {createHash, randomInt} from "crypto";

import {getFirestore, Timestamp} from "firebase-admin/firestore";
import {linkAdjectives, linkNouns} from "./link-words";

export type ReadableLinkKind = "invite" | "view";

/** Wrong attempts allowed in a window before the link lookups stop. */
export const linkMaxFailures = 10;

/** Length of the window of the attempts (one hour). */
export const linkWindowMs = 60 * 60 * 1000;

/**
 * Giro 12 (C): a counter is deleted 24 hours after its last wrong attempt
 * (Firestore TTL on linkAttempts.expiresAt, see firestore.indexes.json).
 */
export const linkAttemptTtlMs = 24 * 60 * 60 * 1000;

/**
 * The trip name as the start of a link: lowercase letters and digits.
 *
 * @param {string} name Trip name.
 * @return {string} For example "giappone-2027".
 */
export function linkPrefix(name: string): string {
  const clean = name
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 30)
    .replace(/-+$/g, "");
  return clean.length > 0 ? clean : "viaggio";
}

/**
 * A new readable link name.
 *
 * @param {string} prefix Start from linkPrefix().
 * @param {ReadableLinkKind} kind Invite (2 words) or view (2 words and a
 *   number, because it opens without an account).
 * @return {string} For example "giappone-2027-volpe-blu".
 */
export function makeLinkSlug(prefix: string, kind: ReadableLinkKind): string {
  const noun = linkNouns[randomInt(linkNouns.length)];
  const adjective = linkAdjectives[randomInt(linkAdjectives.length)];
  const base = `${prefix}-${noun}-${adjective}`;
  return kind === "view" ? `${base}-${randomInt(10, 100)}` : base;
}

/**
 * Whether a value can be a readable link name.
 *
 * @param {unknown} value Value from the request.
 * @return {boolean} True for 3-90 lowercase letters, digits and dashes.
 */
export function isLinkSlug(value: unknown): value is string {
  return typeof value === "string" && /^[a-z0-9-]{3,90}$/.test(value);
}

/**
 * The key of the attempts counter: a hash, never the raw uid or address.
 *
 * @param {string} who "u:" + uid or "ip:" + address.
 * @return {string} Document id.
 */
export function attemptKey(who: string): string {
  return createHash("sha256").update(who).digest("hex").slice(0, 40);
}

/**
 * True when [key] already made too many wrong attempts in the window.
 *
 * @param {string} key From attemptKey().
 * @return {Promise<boolean>} Whether to stop.
 */
export async function tooManyAttempts(key: string): Promise<boolean> {
  const snap = await getFirestore().collection("linkAttempts").doc(key).get();
  const data = snap.data();
  if (data == null) return false;
  const start = (data.windowStart as Timestamp | undefined)?.toMillis() ?? 0;
  return Date.now() - start < linkWindowMs &&
    (data.count ?? 0) >= linkMaxFailures;
}

/**
 * Counts one wrong attempt for [key] (a new window after an hour).
 *
 * @param {string} key From attemptKey().
 * @return {Promise<void>} When saved.
 */
export async function noteWrongAttempt(key: string): Promise<void> {
  const db = getFirestore();
  const ref = db.collection("linkAttempts").doc(key);
  await db.runTransaction(async (tx) => {
    const data = (await tx.get(ref)).data();
    const start = (data?.windowStart as Timestamp | undefined)?.toMillis() ?? 0;
    const fresh = Date.now() - start >= linkWindowMs;
    tx.set(ref, {
      windowStart: fresh ? Timestamp.now() : data?.windowStart,
      count: fresh ? 1 : (data?.count ?? 0) + 1,
      expiresAt: Timestamp.fromMillis(Date.now() + linkAttemptTtlMs),
    });
  });
}
