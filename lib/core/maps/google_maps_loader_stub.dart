// Versione per Android/iOS/desktop (e test) del caricatore di Google Maps:
// non serve caricare nulla, la mappa nativa è già disponibile; nessun
// problema da segnalare.

import 'package:flutter/foundation.dart';

/// Always null here (the native map needs no loading).
final ValueNotifier<String?> googleMapsProblem = ValueNotifier(null);

/// Never true here.
bool get googleMapsAuthFailed => false;

Future<void> initializeGoogleMaps() async {}
