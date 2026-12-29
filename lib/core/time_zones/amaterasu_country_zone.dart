// Giro 20 (punto 46): il fuso orario di una destinazione dal codice del
// paese, scritto a mano: il fuso principale, e per i paesi molto larghi
// quello che va con la longitudine. Niente chiamate esterne; null se il
// paese non c'è (l'ora locale allora non si mostra, come prima).

/// The IANA zone of a place in [countryCode] at [longitude], or null.
String? amaterasuCountryZone(String? countryCode, double? longitude) {
  final code = countryCode?.toUpperCase();
  if (code == null) return null;
  final wide = _wide[code];
  if (wide != null && longitude != null) {
    for (final (west, zone) in wide) {
      if (longitude >= west) return zone;
    }
    return wide.last.$2;
  }
  return _main[code];
}

/// From east to west: the zone for longitudes from the number onwards.
const _wide = <String, List<(double, String)>>{
  'US': [
    (-87.5, 'America/New_York'),
    (-101.0, 'America/Chicago'),
    (-114.5, 'America/Denver'),
    (-125.0, 'America/Los_Angeles'),
    (-170.0, 'America/Anchorage'),
    (-180.0, 'Pacific/Honolulu'),
  ],
  'CA': [
    (-64.0, 'America/Halifax'),
    (-90.0, 'America/Toronto'),
    (-102.0, 'America/Winnipeg'),
    (-120.0, 'America/Edmonton'),
    (-180.0, 'America/Vancouver'),
  ],
  'AU': [
    (141.0, 'Australia/Sydney'),
    (129.0, 'Australia/Adelaide'),
    (-180.0, 'Australia/Perth'),
  ],
  'BR': [
    (-54.0, 'America/Sao_Paulo'),
    (-180.0, 'America/Manaus'),
  ],
  'MX': [
    (-105.0, 'America/Mexico_City'),
    (-180.0, 'America/Tijuana'),
  ],
  'RU': [
    (100.0, 'Asia/Vladivostok'),
    (60.0, 'Asia/Novosibirsk'),
    (-180.0, 'Europe/Moscow'),
  ],
  'ID': [
    (125.0, 'Asia/Jayapura'),
    (115.0, 'Asia/Makassar'),
    (-180.0, 'Asia/Jakarta'),
  ],
};

/// The main zone (where most travellers go).
const _main = <String, String>{
  'PT': 'Europe/Lisbon',
  'ES': 'Europe/Madrid',
  'FR': 'Europe/Paris',
  'IT': 'Europe/Rome',
  'DE': 'Europe/Berlin',
  'GB': 'Europe/London',
  'IE': 'Europe/Dublin',
  'NL': 'Europe/Amsterdam',
  'BE': 'Europe/Brussels',
  'CH': 'Europe/Zurich',
  'AT': 'Europe/Vienna',
  'GR': 'Europe/Athens',
  'TR': 'Europe/Istanbul',
  'DK': 'Europe/Copenhagen',
  'NO': 'Europe/Oslo',
  'SE': 'Europe/Stockholm',
  'FI': 'Europe/Helsinki',
  'IS': 'Atlantic/Reykjavik',
  'CZ': 'Europe/Prague',
  'PL': 'Europe/Warsaw',
  'HU': 'Europe/Budapest',
  'HR': 'Europe/Zagreb',
  'NZ': 'Pacific/Auckland',
  'CL': 'America/Santiago',
  'AR': 'America/Argentina/Buenos_Aires',
  'EC': 'America/Guayaquil',
  'EG': 'Africa/Cairo',
  'MA': 'Africa/Casablanca',
  'ZA': 'Africa/Johannesburg',
  'AE': 'Asia/Dubai',
  'IN': 'Asia/Kolkata',
  'CN': 'Asia/Shanghai',
  'JP': 'Asia/Tokyo',
  'KR': 'Asia/Seoul',
  'TH': 'Asia/Bangkok',
  'VN': 'Asia/Ho_Chi_Minh',
  'SG': 'Asia/Singapore',
  'MY': 'Asia/Kuala_Lumpur',
  'PH': 'Asia/Manila',
};
