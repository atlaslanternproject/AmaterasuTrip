// Giro 11, blocco E (2.0.1): una sola card per le impostazioni (freccia,
// interruttore, solo testo, spenta, pericolosa) con la stessa altezza;
// Impostazioni viaggio senza "Viaggiatori"; "Link di invito" in un popup
// al centro con Copia, Condividi, Rigenera e Revoca.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/privacy/trip_invite_link_popup.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/trip_settings_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../trips/sections/support/fake_section_store.dart';

class _FakeInvites implements TripInviteRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  final calls = <String>[];

  @override
  Future<TripInviteCredentials> createTripInvite({
    required String tripId,
  }) async {
    calls.add('create');
    return TripInviteCredentials(
      inviteId: 'i${calls.length}',
      tripId: tripId,
      token: 'tok${calls.length}',
    );
  }

  @override
  Future<bool> revokeTripInvite({required String tripId}) async {
    calls.add('revoke');
    return true;
  }
}

void main() {
  const skip = !amaterasuImpostazioniUnicheEnabled;
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('le varianti hanno la stessa altezza', skip: skip, (
    tester,
  ) async {
    var on = false;
    await tester.pumpWidget(
      sectionsTestApp(
        StatefulBuilder(
          builder: (context, set) => ListView(
            children: [
              AmaterasuSettingsTile(
                key: const Key('t-arrow'),
                icon: Icons.email_rounded,
                title: 'Email',
                subtitle: 'Cambia email',
                onTap: () {},
              ),
              AmaterasuSettingsTile(
                key: const Key('t-switch'),
                icon: Icons.bolt_rounded,
                title: 'Interruttore',
                subtitle: 'Acceso o spento',
                value: on,
                onChanged: (v) => set(() => on = v),
              ),
              const AmaterasuSettingsTile(
                key: Key('t-text'),
                icon: Icons.link_rounded,
                title: 'Accessi collegati',
                subtitle: 'Entri con: Google',
              ),
              const AmaterasuSettingsTile(
                key: Key('t-off'),
                icon: Icons.lock_rounded,
                title: 'Spenta',
                subtitle: 'Non disponibile',
                enabled: false,
              ),
            ],
          ),
        ),
        overrides: const [],
      ),
    );
    final h = tester.getSize(find.byKey(const Key('t-arrow'))).height;
    for (final k in ['t-switch', 't-text', 't-off']) {
      expect(tester.getSize(find.byKey(Key(k))).height, h, reason: k);
    }
    // The whole card toggles the switch.
    await tester.tap(find.text('Interruttore'));
    await tester.pump();
    expect(on, isTrue);
  });

  testWidgets('Impostazioni viaggio: niente Viaggiatori', skip: skip, (
    tester,
  ) async {
    await tester.pumpWidget(
      sectionsTestApp(
        const TripSettingsPage(tripId: 't1'),
        overrides: [
          tripAccessProvider.overrideWith(
            (ref, id) => const TripAccess(role: TripRole.owner),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Viaggiatori'), findsNothing);
    // Giro 11 (K): con la 2.1.0 c'è anche "Cartella Drive".
    expect(
      find.byType(AmaterasuSettingsTile),
      findsNWidgets(amaterasuCoseSaltateEnabled ? 4 : 3),
    );
  });

  testWidgets(
    'Link di invito: popup al centro con le quattro azioni',
    skip: skip,
    (tester) async {
      final invites = _FakeInvites();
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
      await tester.pumpWidget(
        sectionsTestApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => showTripInviteLinkPopup(
                context,
                tripId: 't1',
                tripName: 'Giappone',
                status: 'attivo',
              ),
              child: const Text('apri'),
            ),
          ),
          overrides: [tripInviteRepositoryProvider.overrideWithValue(invites)],
        ),
      );
      await tester.tap(find.text('apri'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('invite-popup')), findsOneWidget);
      for (final k in ['copy', 'share', 'regenerate', 'revoke']) {
        expect(find.byKey(Key('invite-popup-$k')), findsOneWidget, reason: k);
      }

      await tester.tap(find.byKey(const Key('invite-popup-copy')));
      await tester.pumpAndSettle();
      expect(invites.calls, ['create']);
      expect(copied, contains('/invite/t1?token=tok1'));
      expect(find.byKey(const Key('invite-popup-url')), findsOneWidget);

      // The "Copiato" notice in the middle closes by itself.
      await tester.pump(const Duration(seconds: 11));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('invite-popup-regenerate')));
      await tester.pumpAndSettle();
      expect(invites.calls, ['create', 'revoke', 'create']);
      expect(copied, contains('token=tok3'));

      // The notices ("rigenerato", "copiato") close one after the other.
      for (var i = 0; i < 5; i++) {
        if (find.byKey(const Key('amaterasu-toast')).evaluate().isEmpty) break;
        await tester.pump(const Duration(seconds: 11));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.byKey(const Key('invite-popup-revoke')));
      await tester.pumpAndSettle();
      // Destructive: confirmed twice, as every delete.
      for (var i = 0; i < 2; i++) {
        final ok = find.byKey(const Key('invite-revoke-ok'));
        if (ok.evaluate().isEmpty) break;
        await tester.tap(ok);
        await tester.pumpAndSettle();
      }
      expect(invites.calls.last, 'revoke');
      expect(find.byKey(const Key('invite-popup-url')), findsNothing);
    },
  );
}
