// Giro 19 (2.1.6): il file parte quando si salva. Prima "nome · si carica
// quando salvi" e niente nel Drive; Annulla = niente nel Drive; Salva carica
// con il nome finale e poi salva la voce con il link. File non arrivato:
// Riprova / Salva senza file / Torna alla scheda. Voce non salvata: Riprova
// con lo stesso link, o chiudi (cestino solo se di sicuro non salvata).
// A 360, 390 e 1280 px, con un Drive finto.

import 'dart:async';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/data/services/google_drive_archive_service.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/memories/editor/trip_memory_editor.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show FirebaseException;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/fake_drive.dart';

final _trip = Trip(
  id: 't1',
  name: 'PROVA Claude - da cancellare',
  destination: 'Giappone',
  startDate: DateTime(2027, 8, 10),
  endDate: DateTime(2027, 8, 25),
  currency: 'EUR',
  ownerUid: 'o',
  memberUids: const ['o', 'e'],
  status: TripStatus.active,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
  cloudArchive: const TripCloudArchive(
    provider: TripCloudProvider.googleDrive,
    folderId: 'root-id',
    folderName: 'PROVA',
    folderUrl: 'https://drive.google.com/drive/folders/root-id',
  ),
);

TripMemory _memory({String by = 'o', List<String> links = const []}) =>
    TripMemory(
      id: 'm1',
      tripId: 't1',
      createdByUid: by,
      kind: TripMemoryKind.day,
      date: DateTime(2027, 8, 18),
      moment: 'Cena',
      usefulLinks: ['https://example.com/menu', ...links],
    );

class _Run {
  final saved = <TripMemory>[];
  final failures = <Object>[];
  bool? result;
}

Future<_Run> _open(
  WidgetTester tester,
  FakeDrive drive, {
  double width = 390,
  TripMemory? initial,
  String me = 'o',
  List<Object> failures = const [],
}) async {
  tester.view.physicalSize = Size(width, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final run = _Run()..failures.addAll(failures);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tripProvider.overrideWith((ref, id) => Stream.value(_trip)),
        tripAccessProvider.overrideWith(
          (ref, id) => const TripAccess(role: TripRole.owner),
        ),
        tripDriveUploaderProvider.overrideWithValue(drive),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Consumer(
          builder: (context, ref, _) {
            ref.watch(tripProvider('t1'));
            ref.watch(tripAccessProvider('t1'));
            return Scaffold(
              body: Center(
                child: TextButton(
                  key: const Key('open'),
                  onPressed: () async =>
                      run.result = await showTripSectionEditor(
                        context,
                        TripMemoryEditor(
                          tripId: 't1',
                          authorUid: me,
                          initial: initial ?? _memory(),
                          onSave: (item) async {
                            if (run.failures.isNotEmpty) {
                              throw run.failures.removeAt(0);
                            }
                            run.saved.add(item);
                          },
                        ),
                      ),
                  child: const Text('apri'),
                ),
              ),
            );
          },
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('open')));
  await tester.pumpAndSettle();
  return run;
}

/// Some frames: while a popup asks, Save keeps its spinner turning.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tap(WidgetTester tester, String key) async {
  final finder = find.byKey(Key(key));
  await tester.ensureVisible(finder);
  await _settle(tester);
  await tester.tap(finder);
  await _settle(tester);
}

Future<void> _openBlock(WidgetTester tester, String key, String block) async {
  // Editing: the blocks are folded, open the one with [key].
  if (find.byKey(Key(key)).evaluate().isEmpty) {
    await tester.tap(find.text(block));
    await tester.pumpAndSettle();
  }
}

Future<void> _pickFile(WidgetTester tester) async {
  await _openBlock(tester, 'memory-drive-upload', 'Link utili');
  await _tap(tester, 'memory-drive-upload');
}

Future<void> _moment(WidgetTester tester, String text) async {
  await _openBlock(tester, 'memory-moment', 'Diario del giorno');
  final field = find.byKey(const Key('memory-moment'));
  await tester.ensureVisible(field);
  await tester.enterText(field, text);
  await tester.pumpAndSettle();
}

const _skip =
    !(amaterasuDriveAlSalvataggioEnabled && amaterasuDriveCaricaEnabled);

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets(
      'the file waits for Save, then goes with the final name ($width)',
      (tester) async {
        final drive = FakeDrive();
        final run = await _open(tester, drive, width: width);
        await _pickFile(tester);
        expect(
          find.textContaining('IMG_0042.JPG · si carica quando salvi'),
          findsOneWidget,
        );
        expect(drive.sent, isEmpty);
        expect(drive.preloaded, 1);
        await _moment(tester, 'Cena Osaka');
        await _tap(tester, 'memory-save');
        expect(drive.prepared, 1);
        expect(drive.sent.single.$1, ['Ricordi', '2027-08-18']);
        expect(drive.sent.single.$2, '2027-08-18 Cena Osaka.jpg');
        expect(run.saved.single.usefulLinks, [
          'https://example.com/menu',
          driveLink('FILE10000000'),
        ]);
        expect(run.result, isTrue);
        expect(drive.trashed, isEmpty);
        expect(tester.takeException(), isNull);
      },
      skip: _skip,
    );
  }

  testWidgets('while it uploads: Caricamento nel Drive…, no second tap', (
    tester,
  ) async {
    final gate = Completer<String>();
    final drive = FakeDrive(uploads: [gate.future]);
    final run = await _open(tester, drive);
    await _pickFile(tester);
    await _tap(tester, 'memory-save');
    // The old Save row (preview off) has no room for the label.
    expect(
      find.text('Caricamento nel Drive…'),
      amaterasuEditorCentraleEnabled ? findsOneWidget : findsNothing,
    );
    await tester.tap(find.byKey(const Key('memory-save')), warnIfMissed: false);
    await _settle(tester);
    expect(drive.sent.length, 1);
    gate.complete(driveLink('GATEFILE0001'));
    await _settle(tester);
    expect(run.saved.single.usefulLinks.last, driveLink('GATEFILE0001'));
    expect(find.text('Caricamento nel Drive…'), findsNothing);
  }, skip: _skip);

  testWidgets('Togli, then Annulla: nothing goes to Drive', (tester) async {
    final drive = FakeDrive();
    final run = await _open(tester, drive);
    await _pickFile(tester);
    await _tap(tester, 'memory-drive-pending-remove-0');
    expect(find.textContaining('si carica quando salvi'), findsNothing);
    await _pickFile(tester);
    await tester.tap(find.text('Annulla').last);
    await tester.pumpAndSettle();
    // Giro 20: a file chosen and not saved is a change: it asks first.
    if (amaterasuAvvisoModificheEnabled) {
      expect(find.text('Hai delle modifiche non salvate.'), findsOneWidget);
      await tester.tap(find.text('Esci senza salvare'));
      await tester.pumpAndSettle();
    }
    expect(find.byType(TripMemoryEditor), findsNothing);
    expect(drive.sent, isEmpty);
    expect(run.saved, isEmpty);
    expect(drive.trashed, isEmpty);
  }, skip: _skip);

  testWidgets('upload fails: Salva senza file saves without it', (
    tester,
  ) async {
    final drive = FakeDrive(uploads: [StateError('offline')]);
    final run = await _open(tester, drive);
    await _pickFile(tester);
    await _tap(tester, 'memory-save');
    expect(find.byKey(const Key('drive-save-upload-failed')), findsOneWidget);
    expect(find.text('Riprova'), findsOneWidget);
    expect(find.text('Torna alla scheda'), findsOneWidget);
    await _tap(tester, 'drive-save-upload-without');
    expect(run.saved.single.usefulLinks, ['https://example.com/menu']);
    expect(run.result, isTrue);
  }, skip: _skip);

  testWidgets('upload fails: Torna alla scheda keeps the form and the file', (
    tester,
  ) async {
    final drive = FakeDrive(uploads: [StateError('offline')]);
    final run = await _open(tester, drive);
    await _pickFile(tester);
    await _tap(tester, 'memory-save');
    await _tap(tester, 'drive-save-upload-back');
    expect(run.saved, isEmpty);
    expect(find.textContaining('si carica quando salvi'), findsOneWidget);
    // Riprova from the form: it goes.
    await _tap(tester, 'memory-save');
    expect(drive.sent.length, 2);
    expect(run.saved.single.usefulLinks.last, driveLink('FILE20000000'));
  }, skip: _skip);

  testWidgets('save fails: Riprova uses the same link, one upload only', (
    tester,
  ) async {
    final drive = FakeDrive();
    final run = await _open(
      tester,
      drive,
      failures: [FirebaseException(plugin: 'firestore', code: 'unavailable')],
    );
    await _pickFile(tester);
    await _tap(tester, 'memory-save');
    expect(find.byKey(const Key('drive-save-failed-ok')), findsOneWidget);
    await _tap(tester, 'drive-save-failed-ok');
    expect(drive.sent.length, 1);
    expect(run.saved.single.usefulLinks.last, driveLink('FILE10000000'));
    expect(drive.trashed, isEmpty);
  }, skip: _skip);

  for (final (code, trashed) in [
    ('permission-denied', true),
    ('unavailable', false),
  ]) {
    testWidgets('save fails ($code), close: trash only when surely not saved', (
      tester,
    ) async {
      final drive = FakeDrive();
      final run = await _open(
        tester,
        drive,
        failures: [FirebaseException(plugin: 'firestore', code: code)],
      );
      await _pickFile(tester);
      await _tap(tester, 'memory-save');
      await _tap(tester, 'drive-save-failed-cancel');
      expect(run.result, isFalse);
      expect(drive.trashed, trashed ? ['FILE10000000'] : isEmpty);
    }, skip: _skip);
  }

  testWidgets('edit by the creator: the Drive name follows the item', (
    tester,
  ) async {
    final drive = FakeDrive()
      ..files['APPFILE0001'] = const DriveFileInfo(
        id: 'APPFILE0001',
        name: '2027-08-18 Cena.jpg',
        appName: '2027-08-18 Cena.jpg',
        parents: ['day'],
      );
    await _open(
      tester,
      drive,
      initial: _memory(links: [driveLink('APPFILE0001')]),
    );
    await _moment(tester, 'Cena Osaka');
    await _tap(tester, 'memory-save');
    expect(drive.renamed.single.$2, '2027-08-18 Cena Osaka.jpg');
  }, skip: _skip);

  testWidgets('edit by someone else: no permission asked, no rename', (
    tester,
  ) async {
    final drive = FakeDrive()
      ..files['APPFILE0001'] = const DriveFileInfo(
        id: 'APPFILE0001',
        name: '2027-08-18 Cena.jpg',
        appName: '2027-08-18 Cena.jpg',
      );
    await _open(
      tester,
      drive,
      me: 'e',
      initial: _memory(by: 'o', links: [driveLink('APPFILE0001')]),
    );
    await _moment(tester, 'Cena Osaka');
    await _tap(tester, 'memory-save');
    expect(drive.renamed, isEmpty);
    expect(drive.prepared, 0);
  }, skip: _skip);
}
