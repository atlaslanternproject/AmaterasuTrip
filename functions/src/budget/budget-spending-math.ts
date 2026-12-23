// "Hai speso X · gruppo Y" (terzo giro, blocco E): somme nella valuta del
// viaggio fatte sul server, in unità minime intere. Si contano solo le
// spese condivise non annullate a cui la persona partecipa, convertite con
// il cambio GIÀ BLOCCATO sulla spesa (fxHistorical): nessuna chiamata
// esterna; una spesa senza cambio non si somma e si conta in missingFx.
// Quinto giro (blocco A): anche "Ho pagato" (anticipi della persona) e
// "di cui già restituito" (rimborsi confermati ricevuti), stesse regole.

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
  /** What the person advanced for the group ("Ho pagato"). */
  paidMinor: number;
  /** Of that, what the others already gave back (confirmed). */
  returnedMinor: number;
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
 * @param {Array<Array<Data>>} refunds Reimbursements of each expense.
 * @return {SpendingSummary} Sums in the trip currency.
 */
export function spendingFor(
  uid: string, expenses: Data[], tripCurrency: string,
  refunds: Data[][] = [],
): SpendingSummary {
  const out: SpendingSummary = {
    currency: tripCurrency, mineMinor: 0, groupMinor: 0,
    expenses: 0, missingFx: 0, paidMinor: 0, returnedMinor: 0,
  };
  expenses.forEach((e, i) => {
    if (e.lifecycle === "cancelled") return;
    const snapshot = asMap(e.snapshot);
    const total = money(snapshot?.total);
    if (total === null) return;
    const convert = (minor: number, currency: string) =>
      convertLocked(minor, currency, tripCurrency, e.fxHistorical);
    const advance = money(asMap(snapshot?.advances)?.[uid]);
    const returned = (refunds[i] ?? []).reduce((sum, r) =>
      r.creditorUid === uid && r.status === "confirmed" &&
      r.currency === total.currency && typeof r.minorUnits === "number" &&
      Number.isSafeInteger(r.minorUnits) && r.minorUnits > 0 ?
        sum + r.minorUnits : sum, 0);
    const who = Array.isArray(e.participantUids) ? e.participantUids : [];
    const takesPart = who.includes(uid);
    const share = money(asMap(snapshot?.shares)?.[uid]);
    const group = convert(total.minor, total.currency);
    const mine = share === null ? 0 : convert(share.minor, share.currency);
    const paid = advance === null ? 0 :
      convert(advance.minor, advance.currency);
    const back = convert(returned, total.currency);
    if (group === null || mine === null || paid === null || back === null) {
      if (takesPart || advance !== null) out.missingFx++;
      return;
    }
    out.paidMinor += paid;
    out.returnedMinor += back;
    if (!takesPart) return;
    out.groupMinor += group;
    out.mineMinor += mine;
    out.expenses++;
  });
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
