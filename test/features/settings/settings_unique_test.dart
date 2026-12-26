// Giro 11, blocco E (2.0.1): una sola card per le impostazioni (freccia,
// interruttore, solo testo, spenta, pericolosa) con la stessa altezza;
// Impostazioni viaggio senza "Viaggiatori" (il popup dell'invito è in
// test/features/trips/invite/one_invite_test.dart).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_tile.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/trip_settings_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../trips/sections/support/fake_section_store.dart';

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
  // Giro 15 (2.1.4): il popup dell'invito è provato in one_invite_test.
}
