// Barra del viaggio per fase (passo 6j del 15/12/2026): Prima = voci di
// oggi, Durante con "Al volo", Dopo con Ricordi e Conti; le pagine fuori
// dalla barra accendono "Altro".

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_phase.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/widgets/trip_phase_destinations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

void main() {
  final l10n = AppLocalizationsIt();

  test('before: the voices of today', () {
    expect(tripPhaseVoices(l10n, TripHomePhase.before, 't'), isNull);
  });

  test('during: Oggi, Mappa, Al volo, Itinerario, Altro', () {
    final v = tripPhaseVoices(l10n, TripHomePhase.during, 't')!;
    expect(v.map((e) => e.destination.label), [
      'Oggi',
      'Mappa',
      'Al volo',
      l10n.tripNavItinerary,
      l10n.tripNavMore,
    ]);
    expect(v[2].quickAdd, isTrue);
    expect(tripPhaseSelected(v, '/trips/t/more/map'), 1);
    expect(tripPhaseSelected(v, '/trips/t/more/notes'), 4);
  });

  test('after: Riepilogo, Ricordi, Conti, Altro', () {
    final v = tripPhaseVoices(l10n, TripHomePhase.after, 't')!;
    expect(v.map((e) => e.destination.label), [
      'Riepilogo',
      'Ricordi',
      'Conti',
      l10n.tripNavMore,
    ]);
    expect(tripPhaseSelected(v, '/trips/t'), 0);
    expect(tripPhaseSelected(v, '/trips/t/more/expenses'), 2);
    expect(tripPhaseSelected(v, '/trips/t/more'), 3);
  });
}
