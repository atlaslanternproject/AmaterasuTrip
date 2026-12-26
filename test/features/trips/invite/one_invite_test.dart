// Giro 15 (2.1.4): un solo invito, quello leggibile. Copiare due volte dà
// lo stesso link; Rigenera e Revoca spengono anche il vecchio /invite/; se
// c'è solo il vecchio, l'avviso con "Spegni"; le richieste "@username
// chiede di entrare" con Approva; chi non è Organizzatore non vede nulla;
// il vecchio link capisce la risposta nuova e quella vecchia; nessun punto
// di lib chiama più createTripInvite. 360, 390 e 1280 px.

import 'dart:io';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_readable_links_repository.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/privacy/trip_invite_link_popup.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/invite/trip_join_request_badge.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/invite/trip_join_requests.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _Links extends TripReadableLinksRepository {
  _Links({this.invite, this.requests = const []});
  String? invite;
  List<TripJoinRequest> requests;
  final calls = <String>[];
  var _n = 0;

  @override
  Future<TripReadableLinks> get(String tripId) async {
    calls.add('get');
    return TripReadableLinks(invite: invite, requests: requests);
  }

  @override
  Future<String> create(
    String tripId,
    String kind, {
    TripViewParts? parts,
  }) async {
    calls.add('create');
    return invite = 'giappone-2027-volpe-${++_n}';
  }

  @override
  Future<void> revoke(String tripId, String kind) async {
    calls.add('revoke');
    invite = null;
  }

  @override
  Future<void> decide(
    String tripId,
    String uid, {
    required bool approve,
  }) async {
    calls.add('decide:$uid:$approve');
    requests = const [];
  }
}

class _Old implements TripInviteRepository {
  _Old({this.active = false});
  bool active;
  final calls = <String>[];

  @override
  Future<TripInviteStatus> getTripInviteStatus({
    required String tripId,
  }) async => active ? TripInviteStatus.active : TripInviteStatus.missing;

  @override
  Future<bool> revokeTripInvite({required String tripId}) async {
    calls.add('revoke-old');
    active = false;
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

String? _copied;

Future<void> _pump(
  WidgetTester t,
  Widget home, {
  required _Links links,
  _Old? old,
  TripRole role = TripRole.owner,
  double width = 390,
}) async {
  t.view.physicalSize = Size(width, 900);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  _copied = null;
  t.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'Clipboard.setData') {
        _copied = (call.arguments as Map)['text'] as String?;
      }
      return null;
    },
  );
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        tripReadableLinksRepositoryProvider.overrideWithValue(links),
        tripInviteRepositoryProvider.overrideWithValue(old ?? _Old()),
        tripAccessProvider.overrideWith((ref, id) => TripAccess(role: role)),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: home),
      ),
    ),
  );
  await t.pumpAndSettle();
}

Widget _opener() => Builder(
  builder: (context) => TextButton(
    onPressed: () =>
        showTripInviteLinkPopup(context, tripId: 't1', tripName: 'Giappone'),
    child: const Text('apri'),
  ),
);

Future<void> _tap(WidgetTester t, String key) async {
  await t.ensureVisible(find.byKey(Key(key)));
  await t.pumpAndSettle();
  await t.tap(find.byKey(Key(key)));
  await t.pumpAndSettle();
  // The notices in the middle close by themselves.
  for (var i = 0; i < 4; i++) {
    if (find.byKey(const Key('amaterasu-toast')).evaluate().isEmpty) break;
    await t.pump(const Duration(seconds: 11));
    await t.pumpAndSettle();
  }
}

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('copiare due volte dà lo stesso link ($width px)', (t) async {
      final links = _Links();
      await _pump(t, _opener(), links: links, width: width);
      await t.tap(find.text('apri'));
      await t.pumpAndSettle();
      await _tap(t, 'invite-copy');
      final first = _copied;
      await _tap(t, 'invite-copy');
      expect(first, contains('/invito/giappone-2027-volpe-1'));
      expect(_copied, first);
      expect(links.calls.where((c) => c == 'create'), hasLength(1));
      expect(t.takeException(), isNull);
    });
  }

  testWidgets('un invito che c\'è già si riusa, senza crearne uno', (t) async {
    final links = _Links(invite: 'giappone-2027-volpe-blu');
    await _pump(t, _opener(), links: links);
    await t.tap(find.text('apri'));
    await t.pumpAndSettle();
    await _tap(t, 'invite-copy');
    expect(_copied, contains('/invito/giappone-2027-volpe-blu'));
    expect(links.calls, isNot(contains('create')));
  });

  testWidgets('Rigenera e Revoca spengono anche il vecchio link', (t) async {
    final links = _Links(invite: 'giappone-2027-volpe-blu');
    final old = _Old(active: true);
    await _pump(t, _opener(), links: links, old: old);
    await t.tap(find.text('apri'));
    await t.pumpAndSettle();
    await _tap(t, 'invite-regenerate');
    expect(links.calls, contains('create'));
    expect(old.calls, ['revoke-old']);
    expect(_copied, contains('/invito/giappone-2027-volpe-1'));
    await _tap(t, 'invite-revoke');
    // Destructive: confirmed twice, as every delete.
    for (var i = 0; i < 2; i++) {
      final ok = find.byKey(const Key('invite-revoke-ok'));
      if (ok.evaluate().isEmpty) break;
      await t.tap(ok);
      await t.pumpAndSettle();
    }
    expect(links.calls, contains('revoke'));
    expect(old.calls, ['revoke-old', 'revoke-old']);
  });

  testWidgets('solo il vecchio link attivo: avviso e pulsante', (t) async {
    final old = _Old(active: true);
    await _pump(t, _opener(), links: _Links(), old: old);
    await t.tap(find.text('apri'));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('invite-old-active')), findsOneWidget);
    await _tap(t, 'invite-old-off');
    expect(old.calls, ['revoke-old']);
    expect(find.byKey(const Key('invite-old-active')), findsNothing);
  });

  testWidgets('chiede di entrare: @username con Approva', (t) async {
    final links = _Links(requests: const [(uid: 'u2', username: 'kenji')]);
    await _pump(
      t,
      const Column(
        children: [
          TripJoinRequests(tripId: 't1'),
          TripJoinRequestBadge(tripId: 't1', child: Icon(Icons.group)),
        ],
      ),
      links: links,
    );
    expect(find.text('@kenji chiede di entrare'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    await _tap(t, 'join-approve-u2');
    expect(links.calls, contains('decide:u2:true'));
    expect(find.text('@kenji chiede di entrare'), findsNothing);
  });

  testWidgets(
    'chi non è Organizzatore non vede richieste né numero',
    skip: !amaterasuRuoliEnabled,
    (t) async {
      final links = _Links(requests: const [(uid: 'u2', username: 'kenji')]);
      await _pump(
        t,
        const TripJoinRequestBadge(tripId: 't1', child: Icon(Icons.group)),
        links: links,
        role: TripRole.traveler,
      );
      expect(find.byKey(const Key('join-request-badge')), findsNothing);
      expect(links.calls, isEmpty);
    },
  );

  test(
    'Viaggiatori e Privacy mostrano inviti e richieste solo a chi invita',
    () {
      const dir = 'lib/features/trips/presentation/pages/workspace/settings';
      final travellers = File(
        '$dir/travellers/trip_travellers_settings_page.dart',
      ).readAsStringSync();
      expect(travellers, contains('if (canInvite) TripJoinRequests('));
      final privacy = File(
        '$dir/privacy/trip_privacy_settings_page.dart',
      ).readAsStringSync();
      expect(privacy, contains('if (canManageInvitations) ...['));
    },
  );

  test('il vecchio link capisce la risposta nuova e quella vecchia', () {
    expect(
      tripJoinOutcomeOf({'accepted': false, 'requested': true}, 't1'),
      TripJoinOutcome.requested,
    );
    expect(
      tripJoinOutcomeOf({
        'accepted': true,
        'tripId': 't1',
        'role': 'traveler',
      }, 't1'),
      TripJoinOutcome.joined,
    );
    expect(() => tripJoinOutcomeOf({}, 't1'), throwsStateError);
  });

  test('nessun punto di lib chiama createTripInvite', () {
    final calls = RegExp(r"createTripInvite\s*\(|'createTripInvite'");
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      expect(calls.hasMatch(f.readAsStringSync()), isFalse, reason: f.path);
    }
  });
}
