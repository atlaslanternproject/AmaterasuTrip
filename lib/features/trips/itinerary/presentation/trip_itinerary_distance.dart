// Distanza in linea d'aria come si mostra (nono giro, blocco F): con
// l'interruttore "0,3 km" con la virgola della lingua, come in Aspetto e
// nella mappa del giorno; senza, il testo di prima ("0.3 km").

import 'package:flutter/widgets.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import '../models/trip_itinerary_logic.dart';

String tripItineraryDistance(BuildContext context, double km, String units) =>
    amaterasuTestiLancioEnabled
    ? TripItineraryLogic.distanceLabelIn(
        km,
        units,
        Localizations.localeOf(context).toLanguageTag(),
      )
    : TripItineraryLogic.distanceLabel(km, units);
