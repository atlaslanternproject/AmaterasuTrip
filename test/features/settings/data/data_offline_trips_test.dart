// Test di Dati offline (terzo giro, blocco F): spazio occupato, una riga
// per viaggio, "Scarica" e "Togli" (con conferma), la riga su cosa non
// funziona senza rete. Le azioni vere sono sostituite da una finta.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/settings/data/services/offline_trips.dart';
import 'package:amaterasutrip/features/settings/data/services/offline_trips_actions.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/data/data_storage_page.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class _Fake extends OfflineTripsActions {
  _Fake() : super(() => 'yato');

  final saved = <String, OfflineTrip>{};
  final removed = <String>[];

  @override
  Future<Map<String, OfflineTrip>> load() async => {...saved};

  @override
  Future<OfflineTrip> download(String tripId) async =>
      saved[tripId] = OfflineTrip(bytes: 1258291, at: DateTime(2026, 12, 16));

  @override
  Future<void> remove(String tripId) async => removed.add(tripId);

  @override
  Future<int?> storageUsed() async => 5 * 1024 * 1024;
}

Trip _trip(String id, String name) => Trip(
  id: id,
  name: name,
  destination: 'Tokyo',
  startDate: DateTime(2027, 4, 10),
  endDate: DateTime(2027, 4, 20),
  currency: 'EUR',
  ownerUid: 'yato',
  status: TripStatus.active,
  createdAt: null,
  updatedAt: null,
);

Future<_Fake> _open(WidgetTester tester) async {
  final fake = _Fake();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        offlineTripsActionsProvider.overrideWithValue(fake),
        userTripsProvider.overrideWith(
          (ref) => Stream.value([_trip('t1', 'Giappone')]),
        ),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const Scaffold(
          body: SingleChildScrollView(child: DataOfflineTrips()),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return fake;
}

void main() {
  test('misure leggibili', () {
    expect(dataOfflineSize(870400, 'it'), '850 KB');
    expect(dataOfflineSize(1258291, 'it'), '1,2 MB');
    expect(dataOfflineSize(1258291, 'en'), '1.2 MB');
  });

  testWidgets('spazio, viaggio non scaricato e cosa non va offline', (
    tester,
  ) async {
    await _open(tester);
    expect(find.textContaining('5 MB usati'), findsOneWidget);
    expect(find.text('Giappone'), findsOneWidget);
    expect(find.text('Non scaricato'), findsOneWidget);
    expect(find.byTooltip('Scarica per usarlo senza rete'), findsOneWidget);
    expect(find.textContaining('La mappa Google'), findsOneWidget);
  });

  testWidgets('scarica, poi togli con conferma', (tester) async {
    final fake = await _open(tester);
    await tester.tap(find.byKey(const Key('data-offline-action-t1')));
    await tester.pumpAndSettle();
    expect(fake.saved.keys, ['t1']);
    expect(find.textContaining('Sul dispositivo · 1,2 MB'), findsOneWidget);

    // The message in the centre (2.0.0) closes by itself before the next
    // touch, as it does for a person who waits.
    await tester.pump(const Duration(seconds: 11));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Togli dal dispositivo'));
    await tester.pumpAndSettle();
    expect(fake.removed, isEmpty);
    await tester.tap(find.byKey(const Key('offline-remove-ok')));
    await tester.pumpAndSettle();
    expect(fake.removed, ['t1']);
  });
}
