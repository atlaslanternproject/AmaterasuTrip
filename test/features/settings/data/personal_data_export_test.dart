// Test dell'esportazione dei propri dati (1.114.0): un file JSON con
// profilo e viaggi; note e checklist private solo le proprie; spese
// condivise solo dove si partecipa; date in testo; il pulsante scarica.

import 'dart:convert';

import 'package:amaterasutrip/features/settings/data/services/personal_data_export.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/privacy/privacy_export_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// In memory: path -> documents; filters checked like Firestore.
class MemoryReader implements PersonalDataReader {
  MemoryReader(this.data);

  final Map<String, Map<String, Map<String, dynamic>>> data;
  final asked = <String>[];

  @override
  Future<Map<String, dynamic>?> doc(String path) async {
    final i = path.lastIndexOf('/');
    return data[path.substring(0, i)]?[path.substring(i + 1)];
  }

  @override
  Future<List<(String, Map<String, dynamic>)>> list(
    String path, {
    List<(String, Object)> where = const [],
    (String, Object)? contains,
  }) async {
    asked.add(path);
    return [
      for (final e in (data[path] ?? const {}).entries)
        if (where.every((w) => e.value[w.$1] == w.$2) &&
            (contains == null ||
                ((e.value[contains.$1] as List?) ?? const []).contains(
                  contains.$2,
                )))
          (e.key, e.value),
    ];
  }
}

MemoryReader reader() => MemoryReader({
  'viaggiatori': {
    'yato': {
      'username': 'Yato',
      'createdAt': Timestamp.fromMillisecondsSinceEpoch(0),
    },
  },
  'trips': {
    't1': {
      'name': 'Giappone',
      'memberUids': ['yato', 'hiyori'],
    },
    't2': {
      'name': 'Altro',
      'memberUids': ['hiyori'],
    },
  },
  'trips/t1/stays': {
    's1': {'name': 'Ryokan'},
  },
  'trips/t1/notes': {
    'n1': {'visibility': 'shared', 'createdByUid': 'hiyori'},
    'n2': {'visibility': 'private', 'createdByUid': 'yato'},
    'n3': {'visibility': 'private', 'createdByUid': 'hiyori'},
  },
  'trips/t1/budgetSharedExpenses': {
    'e1': {
      'participantUids': ['yato', 'hiyori'],
    },
    'e2': {
      'participantUids': ['hiyori'],
    },
  },
  'trips/t1/budgetPrivateOwners/yato/expenses': {
    'p1': {'title': 'Mia'},
  },
  'trips/t1/budgetPrivateOwners/yato/settings': {
    'personalBudget': {'amountMinor': 100000, 'currency': 'EUR'},
  },
});

void main() {
  test('only my trips and what I may read', () async {
    final out = await PersonalDataExport.collect(
      reader(),
      'yato',
      now: DateTime.utc(2026, 12, 1),
    );
    expect(out['exportedAt'], '2026-12-01T00:00:00.000Z');
    expect((out['profile'] as Map)['createdAt'], '1970-01-01T00:00:00.000Z');
    final trips = out['trips'] as List;
    expect(trips.single['id'], 't1');
    final t = trips.single as Map;
    expect((t['stays'] as List).single['name'], 'Ryokan');
    expect([for (final n in t['notes'] as List) n['id']], ['n1', 'n2']);
    expect([for (final e in t['sharedExpenses'] as List) e['id']], ['e1']);
    expect((t['myPrivateExpenses'] as List).single['title'], 'Mia');
    expect((t['myBudget'] as Map)['amountMinor'], 100000);
    // The whole is valid JSON.
    expect(jsonDecode(PersonalDataExport.text(out)), isA<Map>());
    expect(
      PersonalDataExport.fileName(DateTime(2026, 12, 1)),
      'amaterasu-dati-2026-12-01.json',
    );
  });

  testWidgets('the button downloads one file', (tester) async {
    final files = <(String, String)>[];
    // As in the app, under the ProviderScope (the page also lists the
    // trips for the expenses report, blocco D; none here).
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          userTripsProvider.overrideWith((ref) => Stream.value(const [])),
        ],
        child: MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: PrivacyExportPage(
                reader: reader(),
                uid: 'yato',
                download: (name, mime, text) {
                  files.add((name, text));
                  return true;
                },
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('privacy-export-download')));
    await tester.pumpAndSettle();
    expect(files.single.$1, startsWith('amaterasu-dati-'));
    expect(files.single.$2, contains('"Ryokan"'));
    expect(find.textContaining('File scaricato'), findsOneWidget);
  });
}
