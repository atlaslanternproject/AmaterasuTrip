// Giro 20, gruppo E (seconda parte, punti 66-74): i punti minori del
// collaudo dal vivo che si controllano senza aprire tutta la pagina.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_extras_lines.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_extras.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_schedule.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_stop.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_type.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/profile/models/user_profile.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/profile/widgets/profile_view_card.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/models/trip_destination.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/widgets/destination_result_card.dart';
import 'package:amaterasutrip/core/theme/app_theme.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/trip_created_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/widgets/trip_name_field.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/shopping/widgets/trip_shopping_entries.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_struck.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_tabs.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_view.dart';

final _off = !(amaterasu210 && amaterasuPreview && amaterasuPuntiMinoriEnabled);

void main() => group('giro 20 E (66-74)', _tests, skip: _off);

void _tests() {
  test('66 S55: no Mappa view where the map has its own column', () {
    expect(tripItineraryTabsFor(360), contains(TripItineraryView.map));
    expect(tripItineraryTabsFor(390), contains(TripItineraryView.map));
    expect(tripItineraryTabsFor(1280), contains(TripItineraryView.map));
    expect(tripItineraryTabsFor(1500), isNot(contains(TripItineraryView.map)));
  });

  test('68 S65: the airport of the stop is written once', () {
    const dubai = 'Aeroporto Internazionale di Dubai';
    final l10n = lookupAppLocalizations(const Locale('it'));
    final item = TripTransport(
      id: 'f',
      tripId: 't',
      createdByUid: 'u',
      type: TripTransportType.flight,
      departureDate: DateTime(2027, 4, 10),
      extras: const TripTransportExtras(
        stops: [TripTransportStop(place: TripSectionPlace(name: dubai))],
      ),
    );
    final lines = tripTransportExtraLines(
      l10n,
      item,
      now: DateTime(2027),
      layover: const TripTransportLayover(150, dubai),
      nameOf: (u) => u,
    );
    final all = lines.map((l) => l.text).join(' | ');
    expect(dubai.allMatches(all).length, 1, reason: all);
  });

  test('69 S72: a struck title stays readable', () {
    expect(tripSectionTitleColor(true), AmaterasuColors.textSecondary);
    expect(tripSectionTitleColor(false), AmaterasuColors.textCream);
  });

  test('69 S74: Maps only for a real place', () {
    for (final online in ['Amazon', 'amazon.it', 'www.uniqlo.com', 'online']) {
      expect(tripShoppingOnline(online), isTrue, reason: online);
    }
    for (final shop in ['Don Quijote, Shibuya', 'Mercato Nishiki']) {
      expect(tripShoppingOnline(shop), isFalse, reason: shop);
    }
  });

  testWidgets('69 S71, S74: the saved expense rate, no Maps for Amazon', (
    tester,
  ) async {
    late TripSectionEntry linked;
    const item = TripShoppingItem(
      id: 's',
      tripId: 't',
      createdByUid: 'u',
      name: 'Teiera',
      actualCostMinorUnits: 12000,
      actualCostCurrency: 'JPY',
      expenseId: 'e1',
      where: 'Amazon',
    );
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            linked = tripShoppingEntry(context, item, (u) => u);
            return const SizedBox();
          },
        ),
      ),
    );
    // S71: not converted again, the euro is the one of the expense.
    expect(linked.lines.single.money, isNull);
    // S74
    expect(linked.maps, isNull);
  });

  test('72 D11: "è pronto!" never alone on a line', () {
    final it = lookupAppLocalizations(const Locale('it'));
    final title = tripCreatedTitleText(it, 'Giappone 2027');
    expect(title, 'Giappone 2027\u00A0è\u00A0pronto!');
  });

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('72 S103: one border in the name field at $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          theme: appTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: TripNameField(
              controller: TextEditingController(),
              label: 'Nome',
              hint: 'Giappone 2027',
            ),
          ),
        ),
      );
      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.decoration!.enabledBorder, InputBorder.none);
      expect(field.decoration!.focusedBorder, InputBorder.none);
      expect(field.decoration!.filled, isFalse);
    });
  }

  test('73 D3: the country written once', () {
    const portugal = TripDestination(
      placeId: 'p',
      displayName: 'Portogallo',
      formattedAddress: 'Portogallo',
      latitude: 39,
      longitude: -8,
      country: 'Portogallo',
    );
    expect(tripDestinationCountryShown(portugal), isTrue);
    const lisbon = TripDestination(
      placeId: 'l',
      displayName: 'Lisbona',
      formattedAddress: 'Lisbona',
      latitude: 38,
      longitude: -9,
      country: 'Portogallo',
    );
    expect(tripDestinationCountryShown(lisbon), isFalse);
  });

  test('73 S107: Mappa del mondo and Conferma, not in capitals', () {
    final it = lookupAppLocalizations(const Locale('it'));
    expect(it.destinationPickerMapLabelK, 'Mappa del mondo');
    expect(it.destinationPickerConfirmK, 'Conferma');
  });

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('73 D2: a neutral icon, never an empty box, at $width', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DestinationResultCard(
              flag: '',
              title: 'Lisbona',
              subtitle: 'Portogallo',
              isSelected: false,
              onTap: () {},
            ),
          ),
        ),
      );
      expect(find.byKey(const Key('destination-result-icon')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  test('74 D30: the Drive folder is not an "archivio"', () {
    final it = lookupAppLocalizations(const Locale('it'));
    for (final text in [
      it.tripSettingsPrivacyShortK,
      it.tripPrivacyExternalArchiveK,
      it.tripPrivacyExternalArchiveNoneK,
    ]) {
      expect(text.toLowerCase(), isNot(contains('archivio')));
    }
  });

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('74 S111: the name once in Profilo at $width', (tester) async {
      tester.view.physicalSize = Size(width, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ProfileViewCard(
              profile: UserProfile(uid: 'u', username: 'Yato', email: 'y@x.it'),
            ),
          ),
        ),
      );
      expect(find.text('Yato'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }
}
