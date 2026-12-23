// Ottavo giro, blocco K: il fuso dell'arrivo si dice "2 ore avanti" rispetto
// alla partenza (mai "fuso +2") e i km hanno la virgola italiana.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_logic.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_labels.dart';
import 'package:amaterasutrip/l10n/app_localizations_en.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

void main() {
  final it = AppLocalizationsIt();

  test('gap: hours ahead or behind, null when the same or missing', () {
    expect(TripTransportLabels.gap('+04:00', '+09:00', it), '5 ore avanti');
    expect(TripTransportLabels.gap('+09:00', '+08:00', it), '1 ora indietro');
    expect(
      TripTransportLabels.gap('+01:00', '+05:30', it),
      '4 h 30 min avanti',
    );
    expect(TripTransportLabels.gap('+09:00', '+09:00', it), isNull);
    expect(TripTransportLabels.gap(null, '+09:00', it), isNull);
    expect(
      TripTransportLabels.gap('+01:00', '+09:00', AppLocalizationsEn()),
      '8 hours ahead',
    );
  });

  test('distanceLabelIn: decimal comma in Italian', () {
    expect(TripItineraryLogic.distanceLabelIn(1.2, 'km', 'it'), '1,2 km');
    expect(TripItineraryLogic.distanceLabelIn(1.2, 'km', 'en'), '1.2 km');
    expect(TripItineraryLogic.distanceLabelIn(12.4, 'km', 'it'), '12 km');
  });
}
