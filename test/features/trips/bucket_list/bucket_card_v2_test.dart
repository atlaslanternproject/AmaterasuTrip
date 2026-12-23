// Card della bucket list come la tavola (settimo giro, blocco A): stato dei
// voti, voto comune del gruppo, "Il mio voto" che chiama onVote e nessuna
// media in decimi.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_priority.dart';
import 'package:amaterasutrip/features/trips/bucket_list/presentation/widgets/bucket_card_v2.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import '../../../support/amaterasu_steps.dart';

Widget bucketCardSample({
  ValueChanged<BucketPriority>? onVote,
  int voted = 3,
  String id = 'a1',
  String name = 'Fushimi Inari',
  String? level = 'SS',
  BucketPriority? mine = BucketPriority.s,
}) => BucketCardV2(
  id: id,
  name: name,
  line: 'Kyoto · Tempio · 120 min',
  photo: const SizedBox(height: 154, child: ColoredBox(color: Colors.brown)),
  myVote: mine,
  groupLevel: level,
  voted: voted,
  members: 4,
  onVote: onVote ?? (_) {},
  actions: const Icon(Icons.chevron_right_rounded),
);

Widget _app(Widget child) => MaterialApp(
  locale: const Locale('it'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: SingleChildScrollView(child: child)),
);

void main() {
  testWidgets('shows the votes status, group vote and no average', (
    tester,
  ) async {
    await tester.pumpWidget(_app(bucketCardSample()));
    expect(find.text('Manca 1 voto'), findsOneWidget);
    // Ottavo giro, blocco H: said once, by the pill above.
    expect(
      find.text('3 di 4 hanno votato'),
      amaterasuUnaVoltaEnabled ? findsNothing : findsOneWidget,
    );
    expect(find.text('Il mio voto'), findsOneWidget);
    expect(find.textContaining('/10'), findsNothing);
  });

  testWidgets('everyone voted and the vote buttons call onVote', (
    tester,
  ) async {
    BucketPriority? got;
    await tester.pumpWidget(
      _app(bucketCardSample(voted: 4, onVote: (p) => got = p)),
    );
    expect(find.text('Tutti hanno votato'), findsOneWidget);
    await reachKey(tester, 'bucket-vote-a1-a');
    await tester.tap(find.byKey(const Key('bucket-vote-a1-a')));
    expect(got, BucketPriority.a);
  });
}
