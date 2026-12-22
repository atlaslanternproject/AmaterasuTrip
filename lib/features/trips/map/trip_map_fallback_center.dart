// Nono giro, blocco C (G16): dove centrare la mappa quando non ha ancora
// nessun luogo, cioè la destinazione del viaggio (mai il punto 0,0 in mezzo
// al mare, che si vedeva come una mappa nera).

import 'package:flutter/widgets.dart';

class TripMapFallbackCenter extends InheritedWidget {
  const TripMapFallbackCenter({
    super.key,
    required this.latitude,
    required this.longitude,
    required super.child,
  });

  final double latitude;
  final double longitude;

  static TripMapFallbackCenter? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TripMapFallbackCenter>();

  @override
  bool updateShouldNotify(TripMapFallbackCenter old) =>
      old.latitude != latitude || old.longitude != longitude;
}
