// Guardiano del glossario (quinto giro, blocco C, docs/v2.0.0/GLOSSARIO.md):
// nei testi (lib/l10n) e nelle stringhe del codice non compaiono "Debiti",
// "Audit Trail", "Bucket List", "Yen", "UTC", "No Bio". Le chiavi vecchie
// restano solo per l'interruttore spento: elenco qui sotto, da togliere
// alla 2.0.0. Se fallisce: usa la parola del glossario (chiavi gloss...).

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'guardian_scan.dart';

const _words = ['Debiti', 'Audit Trail', 'Bucket List', 'Yen', 'UTC', 'No Bio'];

/// Old keys kept only for amaterasuFormattatoriEnabled off.
const _legacyKeys = {
  'tripNavBucketList',
  'btRefundsDebtsAndReimbursements',
  'tripMoreAudit',
  'auditTitle',
  'complianceCfrWhy',
  'tripHomeDebtsTitle',
  'bucketThisActivityAlreadyExists',
  'bucketThisActivityNoLonger',
  'bucketTheActivityWasChanged',
  'bucketTheActivityWillRemain',
  'bucketThisGoogleMapsPlace',
};

/// A string literal with one of the words (comments are not code).
final _literal = RegExp(
  '''['"][^'"]*(${_words.map(RegExp.escape).join('|')})[^'"]*['"]''',
);

void main() {
  for (final lang in ['it', 'en']) {
    test('testi senza le parole vietate ($lang)', () {
      final arb =
          jsonDecode(File('lib/l10n/app_$lang.arb').readAsStringSync())
              as Map<String, dynamic>;
      final bad = [
        for (final e in arb.entries)
          if (!e.key.startsWith('@') &&
              !_legacyKeys.contains(e.key) &&
              e.value is String &&
              _words.any((w) => (e.value as String).contains(w)))
            e.key,
      ];
      expect(bad, isEmpty, reason: 'Usa le parole di GLOSSARIO.md');
    });
  }

  test('codice senza le parole vietate a schermo', () {
    // Old texts behind the switch off, and messages never shown (errors
    // for the logs, zone names): to remove at 2.0.0.
    const exceptions = <String>[
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_summary_line.dart',
      'lib/features/trips/presentation/pages/workspace/more/transport/widgets/trip_transport_labels.dart',
      'lib/core/time_zones/amaterasu_zone_clock.dart',
      'lib/features/trips/bucket_list/models/bucket_list_item.dart',
      'lib/features/trips/bucket_list/models/bucket_list_item_codec.dart',
      'lib/features/trips/presentation/pages/workspace/bucket_list/bucket_method_refresh.dart',
    ];
    final result = guardianCheck(
      (f) => f.lines.any(
        (line) => !line.trimLeft().startsWith('//') && _literal.hasMatch(line),
      ),
      exceptions: exceptions,
    );
    expect(result.offenders, isEmpty, reason: 'Usa le parole di GLOSSARIO.md');
    expect(result.cleanExceptions, isEmpty, reason: 'Togli dalle eccezioni.');
  });
}
