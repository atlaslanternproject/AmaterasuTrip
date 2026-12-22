// Test del nono giro, blocco F (testi pronti per il lancio): "EUR · euro",
// nomi in maiuscolo leggibili in Note e nei giorni, "0,3 km" con la
// virgola e il 119 del Giappone con vigili del fuoco e ambulanza.

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_currency_shown.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_distance.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/information/trip_information_settings_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/widgets/trip_note_auto_cards.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_status.dart';

void main() {
  test('valuta: codice in maiuscolo, nome come è salvato', () {
    expect(amaterasuCurrencyShown('EUR · euro'), 'EUR · euro');
    expect(
      amaterasuCurrencyShown('jpy · yen giapponese'),
      'JPY · yen giapponese',
    );
    expect(amaterasuCurrencyShown('eur'), 'EUR');
  });

  test('119 in Giappone: vigili del fuoco e ambulanza', () {
    final file = File('assets/country_info/country_info.json');
    final data = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final jp = (data['countries'] as Map<String, dynamic>)['JP'] as Map;
    expect((jp['emergencyUses'] as Map)['119'], ['fire', 'ambulance']);
  });

  test('nomi in maiuscolo nelle Note', () {
    final text = tripNoteTaxiText([
      TripStay(
        tripId: 't',
        name: 'HOTEL NIKKO HIMEJI',
        address: '100 Minamiekimae',
        checkInDate: DateTime(2027, 4, 12),
        checkOutDate: DateTime(2027, 4, 16),
        createdByUid: 'u',
        status: TripStayStatus.booked,
      ),
    ]);
    expect(text, 'Hotel Nikko Himeji: 100 Minamiekimae');
    expect(amaterasuShownName('HOTEL NIKKO HIMEJI'), 'Hotel Nikko Himeji');
  }, skip: !amaterasuPreview);

  testWidgets('tratto a piedi: "0,3 km" con la virgola', (tester) async {
    late String shown;
    await tester.pumpWidget(
      Localizations(
        locale: const Locale('it'),
        delegates: const [DefaultWidgetsLocalizations.delegate],
        child: Builder(
          builder: (context) {
            shown = tripItineraryDistance(context, 0.3, 'km');
            return const SizedBox();
          },
        ),
      ),
    );
    expect(shown, '0,3 km');
  }, skip: !amaterasuPreview);

  testWidgets('Informazioni: "EUR · euro", non "EUR · EURO"', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1000, 1400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tripProvider('t1').overrideWith(
            (ref) => Stream.value(
              Trip(
                id: 't1',
                name: 'Lisbona',
                destination: 'Lisbona',
                startDate: DateTime(2027, 4, 10),
                endDate: DateTime(2027, 4, 12),
                currency: 'EUR · euro',
                ownerUid: 'owner',
                status: TripStatus.active,
                createdAt: null,
                updatedAt: null,
              ),
            ),
          ),
        ],
        child: const MaterialApp(
          locale: Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TripInformationSettingsPage(tripId: 't1'),
        ),
      ),
    );
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('EUR · euro'), findsOneWidget);
    expect(find.text('EUR · EURO'), findsNothing);
  }, skip: !amaterasuPreview);
}
