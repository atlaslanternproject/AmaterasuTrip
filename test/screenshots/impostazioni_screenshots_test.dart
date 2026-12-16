// Fotografie dell'anteprima (sesto giro, blocco D): Aspetto, Dati e
// offline in una pagina e Supporto a 390x844. Di serie è saltato; per
// rifarle (docs/v2.0.0/screenshot, fuori da Git):
// flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/settings/data/services/offline_trips.dart';
import 'package:amaterasutrip/features/settings/data/services/offline_trips_actions.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/appearance/appearance_page.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/data/data_sync_page.dart';
import 'package:amaterasutrip/features/support/presentation/support_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/appearance/amaterasu_appearance_test.dart'
    show FakeAppearanceStore;
import '../features/trips/overview/trip_home_phase_test.dart'
    as phase
    show trip;
import 'screenshot_kit.dart';

class _Offline extends OfflineTripsActions {
  _Offline() : super(() => 'yato');

  @override
  Future<Map<String, OfflineTrip>> load() async => {
    phase.trip.id: OfflineTrip(bytes: 38 << 20, at: DateTime(2026, 12, 16)),
  };

  @override
  Future<int?> storageUsed() async => 52 << 20;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);
  const size = Size(390, 844);

  testWidgets('aspetto', (tester) async {
    await screenshot(
      tester,
      const AppearancePage(),
      size,
      'impostazioni_aspetto_390x844',
      overrides: [
        amaterasuAppearanceStoreProvider.overrideWithValue(
          FakeAppearanceStore(null),
        ),
      ],
    );
  }, skip: !amaterasuPreview);

  testWidgets('dati e offline', (tester) async {
    await screenshot(
      tester,
      const DataSyncPage(),
      const Size(390, 1400),
      'impostazioni_dati_390x1400',
      overrides: [
        offlineTripsActionsProvider.overrideWithValue(_Offline()),
        userTripsProvider.overrideWith((ref) => Stream.value([phase.trip])),
      ],
    );
  }, skip: !amaterasuPreview);

  testWidgets('supporto', (tester) async {
    await screenshot(
      tester,
      const SupportPage(),
      size,
      'impostazioni_supporto_390x844',
    );
  }, skip: !amaterasuPreview);
}
