// Giro 20 (punto 5): "Nota del giorno" (Al volo e Oggi) riapre il ricordo
// di oggi di chi la usa e lo aggiorna, anche se l'elenco dei ricordi arriva
// dopo l'apertura; nessun secondo ricordo dello stesso giorno. C'è Annulla.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/memories/providers/trip_memories_provider.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/memories/widgets/trip_evening_memory_sheet.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import '../sections/support/fake_section_store.dart';

final _today = DateTime(2027, 8, 12, 21);

final _trip = Trip(
  id: 't1',
  name: 'PROVA Claude - da cancellare',
  destination: 'Lisbona',
  startDate: DateTime(2027, 8, 10),
  endDate: DateTime(2027, 8, 20),
  currency: 'EUR',
  ownerUid: 'anna',
  memberUids: const ['anna'],
  status: TripStatus.active,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

Future<FakeSectionStore<TripMemory>> _open(
  WidgetTester tester,
  double width,
) async {
  tester.view.physicalSize = Size(width, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final store = FakeSectionStore<TripMemory>(
    items: [
      TripMemory(
        id: 'today',
        tripId: 't1',
        createdByUid: 'anna',
        kind: TripMemoryKind.day,
        date: DateTime(2027, 8, 12),
        text: 'Tram 28 e pastéis',
        rating: 4,
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tripMemoriesStoreProvider.overrideWithValue(store),
        tripProvider.overrideWith((ref, id) => Stream.value(_trip)),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () =>
                  showTripEveningMemory(context, 't1', today: _today),
              child: const Text('nota'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('nota'));
  await tester.pumpAndSettle();
  return store;
}

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('reopens today and updates it ($width px)', (tester) async {
      final store = await _open(tester, width);
      expect(find.text('Tram 28 e pastéis'), findsOneWidget);
      await tester.enterText(
        find.byKey(const Key('evening-text')),
        'Tram 28, pastéis e fado',
      );
      final save = find.byKey(const Key('evening-save'));
      await tester.ensureVisible(save);
      await tester.tap(save);
      await tester.pumpAndSettle();
      expect(store.created, isEmpty);
      expect(store.updated.single.id, 'today');
      expect(store.updated.single.text, 'Tram 28, pastéis e fado');
    });
  }

  testWidgets('Annulla closes without saving', (tester) async {
    final store = await _open(tester, 390);
    final cancel = find.byKey(const Key('evening-cancel'));
    await tester.ensureVisible(cancel);
    await tester.tap(cancel);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('evening-text')), findsNothing);
    expect(store.created, isEmpty);
    expect(store.updated, isEmpty);
  });
}
