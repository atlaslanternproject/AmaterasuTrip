// Test dei componenti unici del passo 2 della rifinitura: avviso breve al
// centro (si chiude al tocco o dopo 6 secondi) e pillole.

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_pill.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('avviso al centro, si chiude dopo 6 secondi', (tester) async {
    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showAmaterasuToast(context, 'Salvato'),
            child: const Text('apri'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pump();
    expect(find.text('Salvato'), findsOneWidget);
    final screen = tester.getCenter(find.byType(Scaffold));
    final toast = tester.getCenter(find.byKey(const Key('amaterasu-toast')));
    expect((toast.dy - screen.dy).abs(), lessThan(1));
    await tester.pump(const Duration(seconds: 6));
    expect(find.text('Salvato'), findsNothing);
  });

  testWidgets('avviso chiuso da un tocco fuori', (tester) async {
    await tester.pumpWidget(
      _wrap(
        Builder(
          builder: (context) => Align(
            alignment: Alignment.topLeft,
            child: TextButton(
              onPressed: () => showAmaterasuToast(context, 'Copiato'),
              child: const Text('apri'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('apri'));
    await tester.pump();
    await tester.tapAt(const Offset(5, 500));
    await tester.pump();
    expect(find.text('Copiato'), findsNothing);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('pillole', (tester) async {
    await tester.pumpWidget(
      _wrap(
        Column(
          children: [
            const AmaterasuPill(icon: Icons.schedule, label: '2 ore'),
            AmaterasuStatusPill.tone(
              label: 'Prenotato',
              tone: AmaterasuStatusTone.success,
              icon: Icons.check,
            ),
          ],
        ),
      ),
    );
    expect(find.text('2 ore'), findsOneWidget);
    final text = tester.widget<Text>(find.text('Prenotato'));
    expect(text.style?.color, AmaterasuColors.success);
  });
}
