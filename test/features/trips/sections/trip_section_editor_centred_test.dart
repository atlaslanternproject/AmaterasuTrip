// Giro 11, C1 (2.0.1): "Nuovo" e "Modifica" sono un popup al centro anche
// sul telefono, mai a tutto schermo né pannello di lato: margini attorno,
// titolo e Salva visibili, anche con il testo al 130% e la tastiera aperta.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/notes/models/trip_note.dart';
import 'package:amaterasutrip/features/trips/notes/providers/trip_notes_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/trip_notes_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../screenshots/screenshot_kit.dart';
import 'support/fake_section_store.dart';

void main() {
  setUpAll(screenshotFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final (width, height, scale, keyboard) in [
    (390.0, 844.0, 1.0, false),
    (390.0, 844.0, 1.3, true),
    (1280.0, 900.0, 1.3, false),
  ]) {
    testWidgets(
      'the editor is a centred popup ($width, $scale, keyboard $keyboard)',
      (tester) async {
        tester.view.physicalSize = Size(width, height);
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final store = FakeSectionStore<TripNote>(items: const []);
        await tester.pumpWidget(
          sectionsTestApp(
            const TripNotesPage(tripId: 't1'),
            overrides: [tripNotesStoreProvider.overrideWithValue(store)],
          ),
        );
        await tester.pumpAndSettle();
        await tapKey(tester, 'note-add');
        await reachKey(tester, 'note-title');
        if (keyboard) {
          tester.view.viewInsets = const FakeViewPadding(bottom: 300);
          await tester.pumpAndSettle();
        }
        expect(find.byKey(const Key('amaterasu-editor-panel')), findsNothing);
        final dialog = tester.getRect(
          find
              .descendant(
                of: find.byType(Dialog).last,
                matching: find.byType(Material),
              )
              .first,
        );
        final bottom = height - (keyboard ? 300 : 0);
        expect(dialog.left, greaterThanOrEqualTo(16));
        expect(width - dialog.right, greaterThanOrEqualTo(16));
        expect(dialog.top, greaterThanOrEqualTo(16));
        expect(dialog.bottom, lessThanOrEqualTo(bottom - 16));
        // Centred: the same room on the left and on the right.
        expect((dialog.left - (width - dialog.right)).abs(), lessThan(1));
        // The step button (Avanti, or Salva on the last step) is in view.
        final next = find.byKey(const Key('note-step-next'));
        final save = tester.getRect(
          next.evaluate().isNotEmpty
              ? next
              : find.byKey(const Key('note-save')),
        );
        expect(save.bottom, lessThanOrEqualTo(bottom));
        expect(dialog.contains(save.center), isTrue);
      },
      skip: !amaterasuEditorCentraleEnabled,
    );
  }
}
