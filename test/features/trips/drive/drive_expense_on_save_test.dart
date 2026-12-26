// Giro 19 (2.1.6): in "Nuova spesa" la ricevuta scelta resta nella scheda e
// va nel Drive (Spese) solo con Salva, con il nome finale; la spesa nasce
// con il suo link. Annulla prima di salvare: niente nel Drive.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_expense_form.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../budget/support/fake_budget_api.dart';
import 'support/fake_drive.dart';

final _trip = Trip(
  id: 'trip1',
  name: 'PROVA Claude - da cancellare',
  destination: 'Giappone',
  startDate: DateTime(2027, 8, 10),
  endDate: DateTime(2027, 8, 25),
  currency: 'EUR',
  ownerUid: 'A',
  memberUids: const ['A'],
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

Future<void> _open(
  WidgetTester tester,
  FakeBudgetApi api,
  FakeDrive drive,
  double width,
) async {
  tester.view.physicalSize = Size(width, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tripProvider.overrideWith((ref, id) => Stream.value(_trip)),
        tripAccessProvider.overrideWith(
          (ref, id) => const TripAccess(role: TripRole.owner),
        ),
        tripDriveUploaderProvider.overrideWithValue(drive),
      ],
      child: budgetTestApp(
        Consumer(
          builder: (context, ref, _) {
            ref.watch(tripProvider('trip1'));
            return TextButton(
              onPressed: () => showDialog<bool>(
                context: context,
                builder: (_) => Dialog(
                  child: SpeseV2ExpenseForm(
                    api: api,
                    currency: 'EUR',
                    initialDate: DateTime(2027, 8, 18),
                  ),
                ),
              ),
              child: const Text('open'),
            );
          },
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('open'));
  await _settle(tester);
  await tester.enterText(find.byKey(const Key('spese-v2-amount')), '30');
  await tester.enterText(find.byKey(const Key('spese-v2-title')), 'Cena');
  for (var i = 0; i < 3; i++) {
    await _tap(tester, 'spese-v2-step-next');
  }
}

const _skip =
    !(amaterasuDriveAlSalvataggioEnabled &&
        amaterasuDriveCaricaEnabled &&
        amaterasuSpeseV2Enabled);

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('receipt uploads on Save, the expense has its link ($width)', (
      tester,
    ) async {
      final api = FakeBudgetApi(
        members: const [
          {'uid': 'A', 'name': 'yato'},
        ],
      );
      final drive = FakeDrive();
      await _open(tester, api, drive, width);
      await _tap(tester, 'spese-v2-receipt-drive-upload');
      expect(find.textContaining('si carica quando salvi'), findsOneWidget);
      expect(drive.sent, isEmpty);
      // One receipt: no second file while one waits.
      final add = tester.widget<ButtonStyleButton>(
        find.descendant(
          of: find.byKey(const Key('spese-v2-receipt-drive-upload')),
          matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
        ),
      );
      expect(add.onPressed, isNull);
      await _tap(tester, 'spese-v2-save');
      expect(drive.sent.single.$1, ['Spese']);
      expect(drive.sent.single.$2, '2027-08-18 Cena.jpg');
      expect(api.createdExpenses.single['link'], driveLink('FILE10000000'));
      expect(api.createdExpenses.single['minorUnits'], 3000);
      expect(tester.takeException(), isNull);
    }, skip: _skip);
  }

  testWidgets('Annulla before saving: nothing goes to Drive', (tester) async {
    final api = FakeBudgetApi(
      members: const [
        {'uid': 'A', 'name': 'yato'},
      ],
    );
    final drive = FakeDrive();
    await _open(tester, api, drive, 390);
    await _tap(tester, 'spese-v2-receipt-drive-upload');
    await _tap(tester, 'spese-v2-step-back');
    for (var i = 0; i < 3; i++) {
      await _tap(tester, 'spese-v2-step-back');
      if (find.byType(SpeseV2ExpenseForm).evaluate().isEmpty) break;
    }
    expect(find.byType(SpeseV2ExpenseForm), findsNothing);
    expect(drive.sent, isEmpty);
    expect(api.createdExpenses, isEmpty);
  }, skip: _skip);
}
