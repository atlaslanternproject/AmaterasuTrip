import {logger} from "firebase-functions";
import {onRequest} from "firebase-functions/v2/https";

// Raccolta delle violazioni della CSP in "Report-Only" (1.117.0): il
// browser manda qui (Hosting /csp-report) ogni risorsa che la CSP avrebbe
// bloccato; si scrive una riga nei log ("csp-violation") per correggere la
// CSP prima di attivarla. Niente dati salvati, corpo limitato.

const MAX = 8192;

/**
 * Short text of one report field.
 *
 * @param {unknown} value Raw field.
 * @return {string} At most 300 characters.
 */
function field(value: unknown): string {
  return typeof value === "string" ? value.slice(0, 300) : "";
}

export const cspReport = onRequest(
  {region: "europe-west1", maxInstances: 2, memory: "128MiB"},
  (req, res) => {
    if (req.method !== "POST") {
      res.status(405).end();
      return;
    }
    const raw = req.rawBody?.toString("utf8") ?? "";
    if (raw.length > 0 && raw.length <= MAX) {
      try {
        const parsed = JSON.parse(raw);
        const list = Array.isArray(parsed) ? parsed : [parsed];
        for (const item of list.slice(0, 10)) {
          const r = item?.["csp-report"] ?? item?.body ?? item ?? {};
          logger.warn("csp-violation", {
            blocked: field(r["blocked-uri"] ?? r.blockedURL),
            directive: field(
              r["violated-directive"] ?? r["effective-directive"] ??
              r.effectiveDirective,
            ),
            page: field(r["document-uri"] ?? r.documentURL),
            source: field(r["source-file"] ?? r.sourceFile),
          });
        }
      } catch {
        // Not a report: ignored.
      }
    }
    res.status(204).end();
  },
);
