// Decimali di ogni valuta per il server (es. EUR 2, JPY 0): la STESSA
// tabella di lib/features/trips/budget/calculations/currency_minor_units.dart
// (un test controlla che siano uguali). Valute sconosciute: null.

const digits: Record<string, number> = {
  EUR: 2, USD: 2, GBP: 2, CHF: 2, CAD: 2, AUD: 2, NZD: 2, SGD: 2, HKD: 2,
  CNY: 2, TWD: 2, KRW: 0, JPY: 0, VND: 0, CLP: 0, ISK: 0, HUF: 2, PLN: 2,
  CZK: 2, DKK: 2, NOK: 2, SEK: 2, RON: 2, TRY: 2, THB: 2, MYR: 2, IDR: 2,
  INR: 2, PHP: 2, BRL: 2, MXN: 2, ZAR: 2, AED: 2, SAR: 2, ILS: 2, EGP: 2,
  KWD: 3, BHD: 3, OMR: 3, JOD: 3, TND: 3,
};

/** Every supported code with its decimals (for the parity test). */
export const currencyDigits: Readonly<Record<string, number>> = digits;

/**
 * 10^decimals of a currency.
 * @param {string} code ISO currency code.
 * @return {number | null} The factor, or null when the code is unknown.
 */
export function currencyFactor(code: string): number | null {
  const d = digits[code];
  return d === undefined ? null : 10 ** d;
}
