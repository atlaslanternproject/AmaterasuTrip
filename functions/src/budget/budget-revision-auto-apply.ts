// Modifiche alle spese di gruppo (Spese v2, passo 1c): senza rifiuti entro 3
// giorni la modifica vale da sola; l'organizzatore può decidere prima. Solo
// calcolo "alla lettura", stessa regola dell'app; non ancora collegato a una
// funzione (serve il deploy, da decidere).

export const AUTO_APPLY_DAYS = 3;

export type RevisionOutcome = "pending" | "applied" | "rejected";

/**
 * State of a proposal seen at a given time.
 *
 * @param {number} proposedAtMs Proposal time (ms).
 * @param {number} nowMs Current time (ms).
 * @param {boolean} rejected An affected traveler said no.
 * @param {boolean|null} ownerDecision Organiser decision, null if none.
 * @return {RevisionOutcome} The outcome.
 */
export function revisionOutcome(
  proposedAtMs: number,
  nowMs: number,
  rejected: boolean,
  ownerDecision: boolean | null,
): RevisionOutcome {
  if (ownerDecision === false || rejected) return "rejected";
  if (ownerDecision === true) return "applied";
  return nowMs - proposedAtMs >= AUTO_APPLY_DAYS * 24 * 60 * 60 * 1000 ?
    "applied" : "pending";
}
