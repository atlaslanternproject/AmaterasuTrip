// Blocco J (2.1.0): inviti leggibili e link di sola lettura nell'app.
// Righe del viaggio in sola lettura, pagina "Link leggibili" (Approva,
// parti, Disattiva), pagina /vedi senza account, pagina /invito e regole
// di accesso alle rotte. A 390 px con testo al 100% e al 200%.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/navigation/auth_route_guard.dart';
import 'package:amaterasutrip/core/navigation/invite_auth_return.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_readable_links_repository.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/invite/trip_readable_invite_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/view/trip_view_lines.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/view/trip_view_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/travellers/links/trip_readable_links_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_list_row.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../screenshots/screenshot_kit.dart';

class _FakeRepo extends TripReadableLinksRepository {
  final calls = <String>[];
  TripReadableLinks links = const TripReadableLinks(
    invite: 'giappone-2027-volpe-blu',
    requests: [(uid: 'u2', username: 'kenji')],
  );
  TripViewParts? createdParts;

  @override
  Future<TripReadableLinks> get(String tripId) async => links;

  @override
  Future<String> create(
    String tripId,
    String kind, {
    TripViewParts? parts,
  }) async {
    calls.add('create:$kind');
    createdParts = parts;
    links = TripReadableLinks(
      invite: links.invite,
      view: kind == 'view' ? 'giappone-2027-luna-verde-42' : links.view,
      viewParts: parts ?? links.viewParts,
    );
    return 'x';
  }

  @override
  Future<void> revoke(String tripId, String kind) async =>
      calls.add('revoke:$kind');

  @override
  Future<void> decide(
    String tripId,
    String uid, {
    required bool approve,
  }) async => calls.add('decide:$uid:$approve');

  @override
  Future<String> requestJoin(String slug) async {
    calls.add('join:$slug');
    return 'Giappone 2027';
  }

  @override
  Future<Map<Object?, Object?>> view(String slug) async {
    if (slug == 'bad') {
      throw FirebaseFunctionsException(message: 'x', code: 'not-found');
    }
    return {
      'trip': {
        'name': 'Giappone 2027',
        'destination': 'Giappone',
        'startDate': '2027-01-04',
        'endDate': '2027-01-07',
      },
      'itinerary': [
        {'day': '2027-08-12', 'title': 'Nara', 'order': 0},
        {'day': '2027-08-11', 'time': '09:00', 'title': 'Fushimi Inari'},
      ],
      'stays': [
        {'name': 'Ryokan', 'checkInDate': '2027-08-10', 'city': 'Kyoto'},
      ],
    };
  }
}

Future<void> _pump(
  WidgetTester tester,
  _FakeRepo repo,
  Widget home, {
  double scale = 1,
  double width = 390,
}) async {
  await screenshotFonts();
  tester.view.physicalSize = Size(width, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [tripReadableLinksRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: home,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('read-only rows: by day, dates as in the app (giro 14)', () async {
    await initializeDateFormatting('it');
    final now = DateTime(2026, 12, 24);
    expect(
      tripViewItinerary(
        [
          {'day': '2027-08-12', 'title': 'Nara'},
          {'day': '2027-08-11', 'time': '09:00', 'title': 'Inari'},
        ],
        'it',
        now: now,
      ),
      [
        (title: 'Inari', subtitle: '11 ago 2027 · 09:00'),
        (title: 'Nara', subtitle: '12 ago 2027'),
      ],
    );
    final ms = DateTime(2027, 8, 10).millisecondsSinceEpoch;
    expect(tripViewDay(ms), '2027-08-10');
    expect(
      tripViewPeriod('2027-01-04', '2027-01-07', 'it', now: now),
      '4 – 7 gennaio 2027',
    );
    expect(
      tripViewStays(
        [
          {'name': 'Ryokan', 'checkInDate': '2027-08-10', 'city': 'Kyoto'},
        ],
        'it',
        now: now,
      ),
      [(title: 'Ryokan', subtitle: '10 ago 2027 · Kyoto')],
    );
    expect(
      tripViewTransports(
        [
          {'fromName': 'Tokyo', 'toName': 'Kyoto', 'bookingCode': 'TRN9'},
        ],
        'it',
        now: now,
      ),
      [(title: 'Tokyo → Kyoto', subtitle: 'TRN9')],
    );
  });

  test('routes: /vedi open to all, /invito like the old invite', () {
    String? go(String path, {bool auth = false}) => AuthRouteGuard.redirect(
      isAuthenticated: auth,
      isEmailVerified: auth,
      matchedLocation: path,
      uri: Uri.parse(path),
    );
    final on = amaterasuLinkLeggibiliEnabled;
    expect(go('/vedi/giappone-2027-luna-verde-42'), on ? isNull : '/');
    expect(go('/invito/giappone-2027-volpe-blu'), on ? isNull : '/');
    expect(go('/home'), '/');
    expect(
      InviteAuthReturn.normalize('/invito/giappone-2027-volpe-blu'),
      on ? '/invito/giappone-2027-volpe-blu' : isNull,
    );
    expect(InviteAuthReturn.normalize('/invito/../x'), isNull);
  });

  for (final scale in [1.0, 2.0]) {
    testWidgets('Link leggibili at 390 px, text x$scale', (tester) async {
      final repo = _FakeRepo();
      await _pump(
        tester,
        repo,
        const TripReadableLinksPage(tripId: 't1'),
        scale: scale,
      );
      expect(tester.takeException(), isNull);
      expect(
        find.textContaining('/invito/giappone-2027-volpe-blu'),
        findsOneWidget,
      );
      expect(find.text('@kenji'), findsOneWidget);
      await tester.ensureVisible(find.byKey(const Key('readable-approve-u2')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('readable-approve-u2')));
      await tester.pumpAndSettle();
      expect(repo.calls, contains('decide:u2:true'));
      // Giro 11 (M): "Cosa si vede" above the parts, like the board.
      expect(
        find.textContaining(RegExp('cosa si vede', caseSensitive: false)),
        findsOneWidget,
      );
      // Booking codes off by default; turn off the bucket list.
      await tester.ensureVisible(find.byKey(const Key('readable-view-bucket')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('readable-view-bucket')));
      await tester.pump();
      await tester.ensureVisible(find.byKey(const Key('readable-view-create')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('readable-view-create')));
      await tester.pumpAndSettle();
      expect(repo.createdParts?.bucket, isFalse);
      expect(repo.createdParts?.bookingCodes, isFalse);
      expect(
        find.textContaining('/vedi/giappone-2027-luna-verde-42'),
        findsOneWidget,
      );
      await tester.ensureVisible(find.byKey(const Key('readable-view-off')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('readable-view-off')));
      await tester.pumpAndSettle();
      expect(find.text('Disattivare il link?'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('/vedi without an account; a wrong link says so ($width px)', (
      tester,
    ) async {
      final repo = _FakeRepo();
      await _pump(
        tester,
        repo,
        const TripViewPage(slug: 'ok-link-12'),
        width: width,
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Giappone 2027'), findsOneWidget);
      expect(find.text('Fushimi Inari'), findsOneWidget);
      expect(find.text('Ryokan'), findsOneWidget);
      // Giro 14 (punto 26): dates as words, the rows of the app.
      expect(find.text('Giappone · 4 – 7 gennaio 2027'), findsOneWidget);
      expect(find.textContaining('2027-0'), findsNothing);
      expect(find.byType(TripSectionListRow), findsNWidgets(3));
      await _pump(tester, repo, const TripViewPage(slug: 'bad'), width: width);
      expect(
        find.text('Questo link non esiste o è stato disattivato.'),
        findsOneWidget,
      );
      // Giro 14 (punto 25): no technical code for a wrong link.
      expect(find.textContaining('not-found'), findsNothing);
    });
  }

  testWidgets('/invito: signed in, ask to join', (tester) async {
    final repo = _FakeRepo();
    await _pump(
      tester,
      repo,
      TripReadableInvitePage(slug: 'giappone-2027-volpe-blu', user: () => true),
      scale: 2,
    );
    await tester.tap(find.byKey(const Key('readable-invite-ask')));
    await tester.pumpAndSettle();
    expect(repo.calls, ['join:giappone-2027-volpe-blu']);
    expect(find.byKey(const Key('readable-invite-message')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
