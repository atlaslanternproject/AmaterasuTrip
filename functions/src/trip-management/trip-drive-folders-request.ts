// Giro 12, blocco B (2.1.0): controllo della richiesta di
// saveTripDriveFolders: tripId e gli id Drive delle sole tre sottocartelle
// (expenses, memories, bookings). Funzione pura, provata da
// functions/test/trip-drive-folders.test.cjs.

import {HttpsError} from "firebase-functions/v2/https";

/** The subfolders the app knows, by role. */
export const driveFolderRoles = ["expenses", "memories", "bookings"];

const driveId = /^[A-Za-z0-9_-]{10,200}$/;

/**
 * Validated trip id and subfolder ids.
 * @param {unknown} data Request data.
 * @return {Object} tripId and folders.
 */
export function validateDriveFolders(data: unknown): {
  tripId: string;
  folders: Record<string, string>;
} {
  if (data === null || typeof data !== "object" || Array.isArray(data)) {
    throw new HttpsError("invalid-argument", "Invalid request.");
  }
  const {tripId, folders} = data as {tripId?: unknown; folders?: unknown};
  if (typeof tripId !== "string" || !/^[A-Za-z0-9_-]{1,128}$/.test(tripId)) {
    throw new HttpsError("invalid-argument", "Invalid trip.");
  }
  if (folders === null || typeof folders !== "object" ||
      Array.isArray(folders)) {
    throw new HttpsError("invalid-argument", "Invalid Drive folders.");
  }
  const entries = Object.entries(folders as Record<string, unknown>);
  if (entries.length === 0 || entries.some(([role, id]) =>
    !driveFolderRoles.includes(role) ||
    typeof id !== "string" || !driveId.test(id))) {
    throw new HttpsError("invalid-argument", "Invalid Drive folders.");
  }
  return {tripId, folders: Object.fromEntries(entries) as
    Record<string, string>};
}
