// Test della tabella della Conformità (terzo giro, blocco B): 12 righe,
// ognuna con norma, perché e stato, in italiano e in inglese.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/features/support/presentation/compliance_table.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<void> _open(WidgetTester tester, String lang) => tester.pumpWidget(
  MaterialApp(
    locale: Locale(lang),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: const Scaffold(body: SingleChildScrollView(child: ComplianceTable())),
  ),
);

void main() {
  for (final lang in ['it', 'en']) {
    testWidgets('tabella completa ($lang)', (tester) async {
      await _open(tester, lang);
      for (var i = 0; i < 12; i++) {
        expect(find.byKey(Key('compliance-row-$i')), findsOneWidget);
      }
      final l = lookupAppLocalizations(Locale(lang));
      final rows = complianceRows(l);
      expect(rows, hasLength(12));
      for (final (norm, _, why) in rows) {
        expect(norm.trim(), isNotEmpty);
        expect(why.trim(), isNotEmpty);
      }
      // PSD2 and 21 CFR Part 11 are not needed; GDPR is yes.
      expect(rows.first.$2, ComplianceStatus.yes);
      expect(
        rows.where((r) => r.$2 == ComplianceStatus.notNeeded),
        hasLength(2),
      );
      expect(find.text(l.complianceNotNeeded), findsNWidgets(2));
    });
  }
}
