// Test del quinto giro, blocco B: giorno della settimana scritto una volta
// ("ven 13 ago", mai "ven ven 13 ago"), email nascosta nel Profilo, il
// caricamento che non resta un sole infinito e "Fatto" che chiude i
// filtri con un tocco solo.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_patient_loader.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_sheet.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/profile/widgets/profile_email_mask.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Widget _app(Widget child, {String lang = 'it'}) => MaterialApp(
  locale: Locale(lang),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  home: Scaffold(body: child),
);

void main() {
  for (final lang in ['it', 'en']) {
    testWidgets('giorno della settimana una volta sola ($lang)', (
      tester,
    ) async {
      late String text;
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) {
              text = AmaterasuDates.dayWithWeekday(
                context,
                DateTime(2027, 8, 13),
              );
              return Text(text);
            },
          ),
          lang: lang,
        ),
      );
      final weekday = lang == 'it' ? 'ven' : 'Fri';
      expect(weekday.allMatches(text), hasLength(1), reason: text);
      expect(text, contains('13'));
    });
  }

  test('email nascosta: prima lettera e dominio', () {
    expect(profileMaskedEmail('nina@gmail.com'), 'n••••@gmail.com');
    expect(profileMaskedEmail(null), '—');
    expect(profileMaskedEmail('  '), '—');
    expect(profileMaskedEmail('strano'), '••••');
  });

  testWidgets('il sole lascia il posto a un testo', (tester) async {
    await tester.pumpWidget(
      _app(
        const AmaterasuPatientLoader(
          slowText: 'Errore di caricamento',
          after: Duration(seconds: 2),
        ),
      ),
    );
    expect(find.byType(AmaterasuLoader), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(find.byType(AmaterasuLoader), findsNothing);
    expect(find.text('Errore di caricamento'), findsOneWidget);
  });

  testWidgets('"Fatto" chiude i filtri con un tocco', (tester) async {
    await tester.pumpWidget(
      _app(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showAmaterasuFilterSheet<int>(
              context,
              keyPrefix: 't',
              initial: 0,
              onChanged: (_) {},
              isActive: (f) => f != 0,
              cleared: (_) => 0,
              groupsOf: (f, update) => [
                AmaterasuFilterGroup('Gruppo', [
                  AmaterasuFilterOption(
                    key: 'uno',
                    label: 'Uno',
                    selected: f == 1,
                    onTap: () => update(1),
                  ),
                ]),
              ],
            ),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('t-sheet-done')), findsOneWidget);
    await tester.tap(find.byKey(const Key('t-sheet-done')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('t-sheet-done')), findsNothing);
  });
}
