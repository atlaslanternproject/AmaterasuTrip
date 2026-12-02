import {logger} from "firebase-functions";
import {CallableRequest} from "firebase-functions/v2/https";

// App Check in sola verifica (1.116.0): ogni chiamata dall'app senza un
// token App Check valido viene registrata nei log ("appcheck-missing")
// ma NON bloccata. Quando i log restano puliti, con l'ok dell'utente, si
// passa a enforceAppCheck (blocco vero).

/**
 * Logs a callable request without a verified App Check token.
 *
 * @param {CallableRequest} request Callable request.
 * @return {boolean} True when the request has a verified token.
 */
export function noteAppCheck(request: CallableRequest<unknown>): boolean {
  if (request.app) return true;
  logger.warn("appcheck-missing", {
    function: process.env.K_SERVICE ?? process.env.FUNCTION_TARGET ?? "?",
    signedIn: Boolean(request.auth?.uid),
  });
  return false;
}
