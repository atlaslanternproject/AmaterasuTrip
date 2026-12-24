// Giro 11, blocco L: piccoli punti di VERIFICA-168 (S2 saluto dopo
// mezzanotte, S93 "Alloggi" in Cerca e PDF, S75 "acquisti" in Shopping,
// S69 testo dell'aeroporto, S84 Checklist vuota, S48 "Aggiungi idea").
// Con l'interruttore spento resta tutto come prima.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/home/presentation/widgets/home_v2_view.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_summaries.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/tools/export/trip_pdf_parts.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final it = AppLocalizationsIt();
  const on = amaterasuPiccoli210Enabled;

  test('S2: a mezzanotte e all\'1 non dice Buongiorno', () {
    for (final hour in [0, 1, 4]) {
      expect(
        homeGreetingOf(it, DateTime(2027, 8, 4, hour)),
        on ? 'Buonasera' : 'Buongiorno',
      );
    }
    expect(homeGreetingOf(it, DateTime(2027, 8, 4, 5)), 'Buongiorno');
    expect(homeGreetingOf(it, DateTime(2027, 8, 4, 20)), 'Buonasera');
  });

  test('S93: Cerca e PDF dicono Alloggi', () {
    final name = on ? 'Alloggi' : 'Hotel e alloggi';
    expect(TripSearchSection.stays.label(it), name);
    expect(tripPdfPartName(it, TripPdfPart.stays), name);
  });

  test('S75: Shopping conta acquisti, non cose', () {
    const items = [
      TripShoppingItem(id: 'a', tripId: 't', createdByUid: 'u', name: 'Tè'),
      TripShoppingItem(id: 'b', tripId: 't', createdByUid: 'u', name: 'Kit'),
    ];
    final text = TripSectionSummaries.shopping(it, items);
    // The new text sits on the v2 summary (amaterasuBugStatiEnabled).
    const shown = on && amaterasuBugStatiEnabled;
    expect(text.contains('acquisti'), shown);
    if (amaterasuBugStatiEnabled) expect(text.contains('cose'), !shown);
  });

  test('S69, S84, S48: testi nuovi', () {
    expect(
      it.transportAirportBy210('07:30'),
      'Essere in aeroporto entro le 07:30',
    );
    expect(it.checklistEmpty210, contains('tocca +'));
    expect(it.bucketAdd210, 'Aggiungi idea');
  });
}
