// Giro 18: la pagina Cartella Drive. Per ogni stato l'icona giusta, un solo
// pulsante principale e nessuna azione doppia; chi non ha il permesso vede
// lo stato ma non cambia la cartella; la voce di Impostazioni viaggio apre
// la pagina con lo stesso nome; 360, 390 e 1280 px con testo 100% e 130%.

import 'dart:io';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/data/services/trip_archive_management_service.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/drive/trip_drive_folder_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/settings/drive/trip_drive_folder_plan.dart';
import 'package:amaterasutrip/features/trips/providers/trip_cloud_archive_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _archive = TripCloudArchive(
  provider: TripCloudProvider.googleDrive,
  folderId: 'root',
  folderName: 'Giappone 2027',
);

Trip _trip(TripCloudArchive? archive) => Trip(
  id: 't1',
  name: 'Giappone',
  destination: 'Giappone',
  startDate: DateTime(2027, 8, 10),
  endDate: DateTime(2027, 8, 25),
  currency: 'EUR',
  ownerUid: 'o',
  memberUids: const ['o'],
  status: TripStatus.active,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
  cloudArchive: archive,
);

class _FakeService implements TripArchiveManagementService {
  _FakeService(this.status);
  final TripArchiveStatus status;

  @override
  Future<TripArchiveVerificationResult> verify(
    TripCloudArchive archive, {
    bool requestAuthorization = false,
  }) async => TripArchiveVerificationResult(
    status: status,
    folderName: archive.folderName,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> _open(
  WidgetTester t, {
  TripCloudArchive? archive = _archive,
  TripArchiveStatus status = TripArchiveStatus.available,
  TripRole role = TripRole.owner,
  double width = 390,
  double scale = 1,
}) async {
  t.view.physicalSize = Size(width, 900);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  t.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        tripProvider.overrideWith((ref, id) => Stream.value(_trip(archive))),
        tripAccessProvider.overrideWith((ref, id) => TripAccess(role: role)),
        tripArchiveManagementServiceProvider.overrideWithValue(
          _FakeService(status),
        ),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const TripDriveFolderPage(tripId: 't1'),
      ),
    ),
  );
  await t.pumpAndSettle();
}

/// The labels of the primary button and of the rows: never twice.
List<String> _actions(WidgetTester t) => [
  for (final e
      in find
          .descendant(
            of: find.byType(ListView),
            matching: find.byWidgetPredicate(
              (w) =>
                  w.key is ValueKey<String> &&
                  ((w.key! as ValueKey<String>).value ==
                          'drive-folder-primary' ||
                      (w.key! as ValueKey<String>).value.startsWith(
                        'drive-folder-row-',
                      )),
            ),
          )
          .evaluate())
    (e.widget.key! as ValueKey<String>).value,
];

void main() {
  final it = AppLocalizationsIt();
  final cases = <TripArchiveStatus?, (TripDriveFolderLook, String)>{
    null: (TripDriveFolderLook.none, it.tripDriveFolderChoose),
    TripArchiveStatus.available: (
      TripDriveFolderLook.ok,
      it.tripDriveFolderOpen,
    ),
    TripArchiveStatus.authorizationRequired: (
      TripDriveFolderLook.warning,
      it.tripDriveFolderReconnect,
    ),
    TripArchiveStatus.unchecked: (
      TripDriveFolderLook.warning,
      it.tripDriveFolderOpen,
    ),
    TripArchiveStatus.networkUnavailable: (
      TripDriveFolderLook.warning,
      it.tripDriveFolderOpen,
    ),
    TripArchiveStatus.inaccessible: (
      TripDriveFolderLook.broken,
      it.tripDriveFolderReconnect,
    ),
    TripArchiveStatus.notFound: (
      TripDriveFolderLook.broken,
      it.tripDriveFolderChoose,
    ),
  };

  cases.forEach((status, want) {
    testWidgets('stato ${status?.name ?? 'nessuna cartella'}', (t) async {
      await _open(
        t,
        archive: status == null ? null : _archive,
        status: status ?? TripArchiveStatus.available,
      );
      expect(
        find.byKey(Key('drive-folder-look-${want.$1.name}')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('drive-folder-primary')), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const Key('drive-folder-primary')),
          matching: find.text(want.$2),
        ),
        findsOneWidget,
      );
      // No action twice: the primary label is not also a row.
      expect(find.text(want.$2), findsOneWidget);
      final keys = _actions(t);
      expect(keys.toSet().length, keys.length);
      expect(t.takeException(), isNull);
    });
  });

  testWidgets('la spunta solo se controllata e raggiungibile', (t) async {
    for (final s in TripArchiveStatus.values) {
      final plan = tripDriveFolderPlan(linked: true, google: true, status: s);
      expect(
        plan.look == TripDriveFolderLook.ok,
        s == TripArchiveStatus.available,
        reason: s.name,
      );
      expect(plan.rows.contains(plan.primary), isFalse, reason: s.name);
    }
  });

  // Con i ruoli spenti (2.1.0) Solo lettura non esiste.
  testWidgets(
    'senza permesso: vede lo stato, non cambia la cartella',
    skip: !amaterasuRuoliEnabled,
    (t) async {
      await _open(t, role: TripRole.viewer);
      expect(find.byKey(const Key('drive-folder-status')), findsOneWidget);
      expect(find.byKey(const Key('drive-folder-read-only')), findsOneWidget);
      final primary = t.widget<ButtonStyleButton>(
        find.descendant(
          of: find.byKey(const Key('drive-folder-primary')),
          matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
        ),
      );
      expect(primary.onPressed, isNull);
      await t.tap(find.byKey(const Key('drive-folder-row-change')));
      await t.pumpAndSettle();
      expect(find.text(it.tripDriveFolderChangeTitle), findsNothing);
    },
  );

  for (final width in [360.0, 390.0, 1280.0]) {
    for (final scale in [1.0, 1.3]) {
      testWidgets('$width px, testo ${(scale * 100).round()}%', (t) async {
        await _open(
          t,
          width: width,
          scale: scale,
          status: TripArchiveStatus.authorizationRequired,
        );
        expect(t.takeException(), isNull);
        expect(find.text(it.tripSettingsDrive), findsWidgets);
      });
    }
  }

  test(
    'ogni voce di Impostazioni viaggio apre la pagina con lo stesso nome',
    () {
      const dir = 'lib/features/trips/presentation/pages/workspace/settings';
      final settings = File('$dir/trip_settings_page.dart').readAsStringSync();
      final pages = {
        'tripSettingsInformation':
            '$dir/information/trip_information_settings_page.dart',
        'tripSettingsDrive': '$dir/drive/trip_drive_folder_page.dart',
        'tripSettingsPrivacy': '$dir/privacy/trip_privacy_settings_page.dart',
        'tripSettingsManagement':
            '$dir/management/trip_management_settings_page.dart',
      };
      final routes = {
        'tripSettingsInformation': 'settings/information',
        'tripSettingsDrive': 'settings/drive',
        'tripSettingsPrivacy': 'settings/privacy',
        'tripSettingsManagement': 'settings/management',
      };
      for (final key in pages.keys) {
        final item = RegExp(
          'title: l10n\\.$key,[\\s\\S]*?route: \'/trips/\\\$tripId/([a-z/]+)\'',
        ).firstMatch(settings);
        expect(item?.group(1), routes[key], reason: key);
        expect(
          File(pages[key]!).readAsStringSync(),
          contains('l10n.$key'),
          reason: '${pages[key]} titolo',
        );
      }
      final router = File('lib/app/router.dart').readAsStringSync();
      expect(router, contains("'/trips/:tripId/settings/drive'"));
      expect(router, contains('TripDriveFolderPage('));
    },
  );
}
