// Guardiano R3 dell'ottavo giro (blocco E): le card delle sezioni con
// testi lunghi (indirizzo giapponese, aeroporti, "¥") a 390, 958 e 1440 px
// in righe di card larghe almeno 360: nessun testo oltre 3 righe dentro
// una card e nessun overflow. Gira solo con l'anteprima accesa.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_format.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_card.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_chip.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _address = '〒150-0041 東京都渋谷区神南1丁目19−11 パークウェースクエア2 4階 渋谷区 東京都 日本';

TripSectionEntry _entry(int i) => TripSectionEntry(
  id: 'e$i',
  icon: Icons.flight_rounded,
  title:
      'Aeroporto Internazionale di Tokyo Haneda → Aeroporto di Dubai International $i',
  subtitle: _address,
  highlight:
      'mercoledì 18 agosto 2027 alle 10:45 · giovedì 19 agosto 2027 alle 06:30',
  chips: const [
    TripSectionChip(label: 'Prenotato', color: AmaterasuColors.accentGold),
    TripSectionChip(
      label: 'Cucina giapponese tradizionale',
      color: AmaterasuColors.textSecondary,
    ),
  ],
  lines: [
    TripSectionLine(
      Icons.payments_rounded,
      'Costo previsto: ${amaterasuFormatSoldi(1234500, 'JPY')}',
    ),
    const TripSectionLine(
      Icons.notes_rounded,
      'Una nota lunghissima che racconta tutto il viaggio, con molti dettagli '
      'sulle coincidenze, sui bagagli, sui posti a sedere e sul cibo a bordo.',
    ),
  ],
);

/// Lines the paragraph [p] shows at its width.
int _lines(RenderParagraph p) {
  final painter = TextPainter(
    text: p.text,
    textDirection: p.textDirection,
    maxLines: p.maxLines,
    textScaler: p.textScaler,
  )..layout(maxWidth: p.size.width);
  final n = painter.computeLineMetrics().length;
  painter.dispose();
  return n;
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('"¥" never alone on a new line', () {
    expect(amaterasuFormatSoldi(300000, 'JPY'), contains(' '));
  }, skip: !amaterasuPreview);

  for (final width in const [390.0, 958.0, 1440.0]) {
    testWidgets('section cards at $width px', (tester) async {
      tester.view.physicalSize = Size(width, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            locale: const Locale('it'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SingleChildScrollView(
                child: LayoutBuilder(
                  builder: (context, box) {
                    final columns = AmaterasuLayout.cardColumnsMin(
                      box.maxWidth,
                    );
                    final w = (box.maxWidth - 16 * (columns - 1)) / columns;
                    // R3: never narrower than 360 when there are more columns.
                    if (columns > 1) expect(w, greaterThanOrEqualTo(360));
                    return Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: [
                        for (var i = 0; i < 3; i++)
                          SizedBox(
                            width: w,
                            child: TripSectionCard(
                              keyPrefix: 'g',
                              entry: _entry(i),
                              actions: const SizedBox.shrink(),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      for (final p in tester.renderObjectList<RenderParagraph>(
        find.descendant(
          of: find.byType(TripSectionCard),
          matching: find.byType(RichText),
        ),
      )) {
        expect(
          _lines(p),
          lessThanOrEqualTo(3),
          reason: p.text.toPlainText(),
        );
      }
    }, skip: !amaterasuPreview);
  }
}
