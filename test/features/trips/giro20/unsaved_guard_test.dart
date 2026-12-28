// Giro 20 (punto 3): Annulla, Esc e il tocco fuori non buttano via quello
// che si è scritto. Senza modifiche il modulo si chiude subito; con una
// modifica compare l'avviso comune (Scarta / Salva ed esci / Annulla).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/notes/models/trip_note.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/editor/trip_note_editor.dart';
import 'package:amaterasutrip/features/trips/sections/data/trip_section_categories_store.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

const _skip = !amaterasuAvvisoModificheEnabled;

final _note = TripNote(
  id: 'n1',
  tripId: 't1',
  createdByUid: 'o',
  title: 'Treni',
  body: 'Shinkansen alle 9',
);

class _NoCategories implements TripSectionCategoriesStore {
  @override
  Future<List<String>> labels(String tripId) async => const [];
  @override
  Future<void> add(String tripId, String label) async {}
}

class _Run {
  final saved = <TripNote>[];
  bool? result;
}

Future<_Run> _open(
  WidgetTester tester, {
  double width = 390,
  TripNote? initial,
}) async {
  tester.view.physicalSize = Size(width, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final run = _Run();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        tripSectionCategoriesStoreProvider.overrideWithValue(_NoCategories()),
      ],
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                key: const Key('open'),
                onPressed: () async => run.result = await showTripSectionEditor(
                  context,
                  TripNoteEditor(
                    tripId: 't1',
                    authorUid: 'o',
                    initial: initial,
                    templates: false,
                    onSave: (n) async => run.saved.add(n),
                  ),
                ),
                child: const Text('apri'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.byKey(const Key('open')));
  await tester.pumpAndSettle();
  return run;
}

Finder get _editor => find.byType(TripNoteEditor);

Future<void> _cancel(WidgetTester tester) async {
  final cancel = find.text('Annulla').last;
  await tester.ensureVisible(cancel);
  await tester.tap(cancel);
  await tester.pumpAndSettle();
}

Future<void> _write(WidgetTester tester, String text) async {
  final title = find.byKey(const Key('note-title'));
  if (title.evaluate().isEmpty) {
    await tester.tap(find.text('Nota').first);
    await tester.pumpAndSettle();
  }
  await tester.enterText(title, text);
  await tester.pumpAndSettle();
}

void main() {
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('nothing written: Annulla closes at once ($width px)', (
      tester,
    ) async {
      final run = await _open(tester, width: width, initial: _note);
      await _cancel(tester);
      expect(_editor, findsNothing);
      expect(run.result, isFalse);
    }, skip: _skip);

    testWidgets('edit then Annulla: asks, Annulla keeps it ($width px)', (
      tester,
    ) async {
      final run = await _open(tester, width: width, initial: _note);
      await _write(tester, 'Treni e bus');
      await _cancel(tester);
      expect(find.text('Hai delle modifiche non salvate.'), findsOneWidget);
      // "Annulla" of the warning: back to the form, the text is there.
      await tester.tap(find.text('Annulla').last);
      await tester.pumpAndSettle();
      expect(_editor, findsOneWidget);
      expect(find.text('Treni e bus'), findsOneWidget);
      expect(run.saved, isEmpty);
    }, skip: _skip);
  }

  testWidgets('edit then Esc: asks; Scarta closes without saving', (
    tester,
  ) async {
    final run = await _open(tester, initial: _note);
    await _write(tester, 'Treni e bus');
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Hai delle modifiche non salvate.'), findsOneWidget);
    await tester.tap(find.text('Esci senza salvare'));
    await tester.pumpAndSettle();
    expect(_editor, findsNothing);
    expect(run.saved, isEmpty);
  }, skip: _skip);

  testWidgets('edit then tap outside: asks; Salva ed esci saves', (
    tester,
  ) async {
    final run = await _open(tester, width: 1280, initial: _note);
    await _write(tester, 'Treni e bus');
    await tester.tapAt(const Offset(4, 4));
    await tester.pumpAndSettle();
    expect(find.text('Hai delle modifiche non salvate.'), findsOneWidget);
    await tester.tap(find.text('Salva ed esci'));
    await tester.pumpAndSettle();
    expect(_editor, findsNothing);
    expect(run.saved.single.title, 'Treni e bus');
  }, skip: _skip);

  testWidgets('nothing written: a tap outside closes at once', (tester) async {
    await _open(tester, width: 1280, initial: _note);
    await tester.tapAt(const Offset(4, 4));
    await tester.pumpAndSettle();
    expect(_editor, findsNothing);
  }, skip: _skip);

  testWidgets('written and put back as before: closes at once', (
    tester,
  ) async {
    await _open(tester, initial: _note);
    await _write(tester, 'Treni e bus');
    await _write(tester, 'Treni');
    await _cancel(tester);
    expect(_editor, findsNothing);
  }, skip: _skip);
}
