import {CallableRequest, HttpsError} from "firebase-functions/v2/https";
import {noteAppCheck} from "./app-check-monitor";

/**
 * Returns the caller UID, or rejects callers that are not signed in
 * with a verified email.
 *
 * @param {CallableRequest} request Callable request.
 * @return {string} Authenticated and verified user UID.
 */
export function requireVerifiedUid(request: CallableRequest<unknown>): string {
  noteAppCheck(request);
  const uid = request.auth?.uid;
  if (!uid || request.auth?.token.email_verified !== true) {
    throw new HttpsError("unauthenticated", "Verified user required.");
  }
  return uid;
}
