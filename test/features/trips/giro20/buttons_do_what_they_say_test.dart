// Giro 20, gruppo B: i pulsanti fanno quello che dicono. Al volo senza
// "Segna fatto" e con "Posto trovato ora" che apre il Nuovo (?add=1),
// Indicazioni solo con un luogo, Archivia con conferma, Conti, la riga
// dell'Itinerario, le caselle del pannello, la maniglia della Checklist,
// la copia dell'invito e del giorno.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_auto_add.dart';
import 'package:amaterasutrip/features/trips/checklists/data/trip_checklist_entries.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/checklists/providers/trip_checklists_provider.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_management_repository.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_item.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_actions.dart';
import 'package:amaterasutrip/features/trips/itinerary/presentation/trip_itinerary_share.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_sheet_entries.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_close_archive.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/overview/phases/trip_home_during_data.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/widgets/trip_quick_add_v2.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/invite/trip_invite_link.dart';
import 'package:amaterasutrip/features/trips/providers/trip_management_provider.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

Widget _app(Widget child, {List<Override> overrides = const []}) =>
    ProviderScope(
      overrides: overrides,
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );

class _Repo implements TripManagementRepository {
  final statuses = <TripStatus>[];

  @override
  Future<void> setStatus({
    required String tripId,
    required TripStatus status,
  }) async => statuses.add(status);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Entries implements TripChecklistEntries {
  final done = <(String, bool)>[];

  @override
  Future<void> setDone(TripChecklist list, String entryId, bool d) async =>
      done.add((entryId, d));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _trip = Trip(
  id: 't1',
  name: 'PROVA Claude - da cancellare',
  destination: 'Lisbona',
  startDate: DateTime(2027, 4, 10),
  endDate: DateTime(2027, 4, 20),
  currency: 'EUR',
  ownerUid: 'anna',
  memberUids: const ['anna'],
  status: TripStatus.active,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

void main() {
  if (!amaterasuPulsantiVeriEnabled) {
    test('spento: come prima', () {});
    return;
  }

  testWidgets('Al volo: no "Segna fatto", Posto trovato ora opens Nuovo',
      (tester) async {
    String? picked;
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async =>
                picked = await showTripQuickAddChoices(context, 't1'),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('quick-done')), findsNothing);
    await tester.tap(find.byKey(const Key('quick-place')));
    await tester.pumpAndSettle();
    expect(picked, '/trips/t1/more/saved-places?add=1');
  });

  testWidgets('?add=1 opens "Nuovo" once', (tester) async {
    var opened = 0;
    final router = GoRouter(
      initialLocation: '/p?add=1',
      routes: [
        GoRoute(
          path: '/p',
          builder: (_, _) => AmaterasuAutoAdd(
            onAdd: () => opened++,
            child: const Text('pagina'),
          ),
        ),
      ],
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    expect(opened, 1);
  });

  test('Indicazioni only where there is a place', () {
    final day = DateTime(2027, 4, 12);
    final data = TripHomeDuring(
      stays: [
        TripStay(
          tripId: 't1',
          name: 'Hotel Mundial',
          checkInDate: day,
          checkOutDate: DateTime(2027, 4, 14),
          createdByUid: 'anna',
          address: 'Praça Martim Moniz 2, Lisboa',
        ),
      ],
      itinerary: [
        TripItineraryItem(
          day: day,
          kind: TripItineraryKind.free,
          title: 'Passeggiata in centro',
        ),
      ],
    );
    final today = data.today(day);
    expect(
      today.firstWhere((e) => e.name == 'Hotel Mundial').place,
      'Praça Martim Moniz 2, Lisboa',
    );
    expect(
      today.firstWhere((e) => e.name == 'Passeggiata in centro').place,
      isNull,
    );
  });

  testWidgets('Archivia il viaggio: asks, then archives here', (tester) async {
    final repo = _Repo();
    await tester.pumpWidget(
      _app(
        TripCloseArchiveButton(trip: _trip),
        overrides: [tripManagementRepositoryProvider.overrideWithValue(repo)],
      ),
    );
    await tester.tap(find.byKey(const Key('trip-close-archive')));
    await tester.pumpAndSettle();
    expect(find.text('Archiviare il viaggio?'), findsOneWidget);
    await tester.tap(find.byKey(const Key('trip-close-archive-confirm-ok')));
    await tester.pumpAndSettle();
    expect(repo.statuses, [TripStatus.closed]);
  });

  testWidgets('itinerary on the phone: the whole row opens', (tester) async {
    final opened = <String>[];
    final item = TripItineraryItem(
      id: 'i1',
      day: DateTime(2027, 4, 12),
      kind: TripItineraryKind.free,
      title: 'Tram 28',
    );
    final actions = TripItineraryActions(
      onEdit: (i) => opened.add('edit'),
      onDelete: (_) {},
      units: 'km',
      canDelete: (_) => true,
      onInfo: (i) => opened.add('info ${i.id}'),
    );
    await tester.pumpWidget(
      _app(tripItineraryPickable(actions, item, const Text('Tram 28'))),
    );
    await tester.tap(find.text('Tram 28'));
    await tester.pumpAndSettle();
    expect(opened, ['info i1']);
  });

  testWidgets('checklist panel on the computer: the boxes tick',
      (tester) async {
    final entries = _Entries();
    const list = TripChecklist(
      id: 'c1',
      tripId: 't1',
      createdByUid: 'anna',
      title: 'Valigia',
      entries: {
        'e1': TripChecklistEntry(id: 'e1', text: 'Passaporto', category: 'A'),
      },
    );
    await tester.pumpWidget(
      _app(
        const TripChecklistSheetEntries(list: list),
        overrides: [tripChecklistEntriesProvider.overrideWithValue(entries)],
      ),
    );
    await tester.tap(find.byKey(const Key('checklist-sheet-check-e1')));
    await tester.pumpAndSettle();
    expect(entries.done, [('e1', true)]);
  });

  testWidgets('Copia invito: link made but not copied says so',
      (tester) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async => call.method == 'Clipboard.setData'
          ? throw PlatformException(code: 'denied')
          : null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => copyTripInvite(context, 'https://x.test/j/abc'),
            child: const Text('copia'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('copia'));
    await tester.pumpAndSettle();
    expect(
      find.text('Link creato, ma non copiato. Tocca Copia di nuovo.'),
      findsOneWidget,
    );
  });

  testWidgets('Condividi il giorno without sharing: copied, and said',
      (tester) async {
    final old = tripItineraryShareStatus;
    tripItineraryShareStatus = (_) async => ShareResultStatus.unavailable;
    addTearDown(() => tripItineraryShareStatus = old);
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => tripItineraryShareDay(
              context,
              DateTime(2027, 4, 12),
              [
                TripItineraryItem(
                  day: DateTime(2027, 4, 12),
                  kind: TripItineraryKind.free,
                  title: 'Tram 28',
                ),
              ],
            ),
            child: const Text('condividi'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('condividi'));
    await tester.pumpAndSettle();
    expect(copied, contains('Tram 28'));
    expect(find.textContaining('è stato copiato'), findsOneWidget);
  });
}
