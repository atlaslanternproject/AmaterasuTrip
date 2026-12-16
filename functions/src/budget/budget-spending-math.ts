// "Hai speso X · gruppo Y" (terzo giro, blocco E): somme nella valuta del
// viaggio fatte sul server, in unità minime intere. Si contano solo le
// spese condivise non annullate a cui la persona partecipa, convertite con
// il cambio GIÀ BLOCCATO sulla spesa (fxHistorical): nessuna chiamata
// esterna; una spesa senza cambio non si somma e si conta in missingFx.

import {currencyFactor} from "./budget-currency-digits";

export interface SpendingSummary {
  currency: string;
  /** Sum of the person's shares. */
  mineMinor: number;
  /** Sum of the totals of the expenses the person takes part in. */
  groupMinor: number;
  /** Expenses counted. */
  expenses: number;
  /** Expenses left out because their rate is not locked yet. */
  missingFx: number;
}

type Data = Record<string, unknown>;

/**
 * The value as a plain map.
 * @param {unknown} value Any value.
 * @return {Data | null} The map, or null.
 */
function asMap(value: unknown): Data | null {
  return value !== null && typeof value === "object" ?
    value as Data : null;
}

/**
 * Minor units and currency of a money map.
 * @param {unknown} value A {minorUnits, currency} map.
 * @return {object | null} The amount, or null when invalid.
 */
function money(value: unknown): {minor: number; currency: string} | null {
  const m = asMap(value);
  const minor = m?.minorUnits;
  const currency = m?.currency;
  if (typeof minor !== "number" || !Number.isSafeInteger(minor) ||
      typeof currency !== "string") {
    return null;
  }
  return {minor, currency};
}

/**
 * Converts with the locked rate of the expense (same formula as
 * BudgetFxService.convertMinor in the app).
 * @param {number} minor Amount in minor units.
 * @param {string} from Currency of the amount.
 * @param {string} to Currency of the trip.
 * @param {unknown} fx The locked rate (fxHistorical).
 * @return {number | null} Minor units in [to], or null when it cannot.
 */
export function convertLocked(
  minor: number, from: string, to: string, fx: unknown,
): number | null {
  if (from === to) return minor;
  const rate = asMap(fx);
  const from10 = currencyFactor(from);
  const to10 = currencyFactor(to);
  if (rate === null || rate.base !== from || rate.quote !== to ||
      typeof rate.rate !== "number" || !Number.isFinite(rate.rate) ||
      rate.rate <= 0 || from10 === null || to10 === null) {
    return null;
  }
  const amount = Math.round(minor / from10 * rate.rate * to10);
  return Number.isSafeInteger(amount) ? amount : null;
}

/**
 * Summary of one person over the shared expenses of the trip.
 * @param {string} uid The person.
 * @param {Data[]} expenses Shared expense documents.
 * @param {string} tripCurrency Currency of the trip.
 * @return {SpendingSummary} Sums in the trip currency.
 */
export function spendingFor(
  uid: string, expenses: Data[], tripCurrency: string,
): SpendingSummary {
  const out: SpendingSummary = {
    currency: tripCurrency, mineMinor: 0, groupMinor: 0,
    expenses: 0, missingFx: 0,
  };
  for (const e of expenses) {
    const who = Array.isArray(e.participantUids) ? e.participantUids : [];
    if (!who.includes(uid) || e.lifecycle === "cancelled") continue;
    const snapshot = asMap(e.snapshot);
    const total = money(snapshot?.total);
    if (total === null) continue;
    const share = money(asMap(snapshot?.shares)?.[uid]);
    const group = convertLocked(
      total.minor, total.currency, tripCurrency, e.fxHistorical);
    const mine = share === null ? 0 : convertLocked(
      share.minor, share.currency, tripCurrency, e.fxHistorical);
    if (group === null || mine === null) {
      out.missingFx++;
      continue;
    }
    out.groupMinor += group;
    out.mineMinor += mine;
    out.expenses++;
  }
  return out;
}

/**
 * Everyone who can read the trip: the owner and the members.
 * @param {Data} trip The trip document.
 * @return {string[]} Their uids, without repeats.
 */
export function tripPeople(trip: Data): string[] {
  const members = Array.isArray(trip.memberUids) ?
    trip.memberUids.filter((u): u is string => typeof u === "string") : [];
  const owner = typeof trip.ownerUid === "string" ? [trip.ownerUid] : [];
  return [...new Set([...owner, ...members])];
}
