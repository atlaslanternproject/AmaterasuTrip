// Nome dell'alloggio come si mostra (settimo giro, blocco E): un nome tutto
// in MAIUSCOLO si legge con le iniziali maiuscole in ogni pagina, con
// amaterasuTitoliNomiEnabled. Il nome salvato non cambia.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'trip_stay.dart';

extension TripStayDisplay on TripStay {
  String get shownName =>
      amaterasuDisplayName(name, soften: amaterasuTitoliNomiEnabled);
}
