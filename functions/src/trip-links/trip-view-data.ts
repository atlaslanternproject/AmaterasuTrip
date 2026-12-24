// Dati del link di sola lettura (giro 11, J, 2.1.0): SOLO i campi in questi
// elenchi escono dal server. Spese, note, checklist, ricordi e dati privati
// (codici della porta, Wi-Fi, ospiti) non ci sono mai; i codici di
// prenotazione solo se l'Organizzatore li ha accesi.

import {getFirestore} from "firebase-admin/firestore";
import {ViewParts} from "./link-access";

const itineraryFields = [
  "day", "endDay", "time", "endTime", "kind", "title", "placeName",
  "placeAddress", "zone", "order",
];
const stayFields = [
  "name", "checkInDate", "checkOutDate", "checkInTime", "checkOutTime",
  "address", "city", "country", "type", "status",
];
const transportFields = [
  "type", "status", "fromName", "toName", "departureDate", "departureTime",
  "arrivalDate", "arrivalTime", "carrier", "number",
];
const bucketFields = ["name", "city", "country", "type"];

/**
 * Only the listed fields, with dates as milliseconds.
 *
 * @param {Object} data Document data.
 * @param {string[]} fields Allowed fields.
 * @return {Object} The safe copy.
 */
export function pick(
  data: Record<string, unknown>,
  fields: string[],
): Record<string, unknown> {
  const out: Record<string, unknown> = {};
  for (const f of fields) {
    const value = data[f] as {toMillis?: () => number} | undefined;
    if (value == null) continue;
    out[f] = typeof value.toMillis === "function" ? value.toMillis() : value;
  }
  return out;
}

/**
 * Reads the chosen parts of [tripId] (at most 300 items each).
 *
 * @param {string} tripId Trip id.
 * @param {ViewParts} parts What the organiser chose to show.
 * @return {Promise<Object>} Lists by part.
 */
export async function tripViewData(
  tripId: string,
  parts: ViewParts,
): Promise<Record<string, unknown[]>> {
  const trip = getFirestore().collection("trips").doc(tripId);
  const read = async (name: string, fields: string[]) =>
    (await trip.collection(name).limit(300).get()).docs
      .map((d) => pick(d.data(), fields));
  const out: Record<string, unknown[]> = {};
  if (parts.itinerary) {
    out.itinerary = await read("itinerary", itineraryFields);
  }
  if (parts.staysTransports) {
    const codes = parts.bookingCodes;
    out.stays = await read(
      "stays",
      codes ? [...stayFields, "confirmationCode"] : stayFields,
    );
    out.transports = await read(
      "transports",
      codes ? [...transportFields, "bookingCode"] : transportFields,
    );
  }
  if (parts.bucket) {
    out.bucket = await read("bucketList", bucketFields);
  }
  return out;
}
