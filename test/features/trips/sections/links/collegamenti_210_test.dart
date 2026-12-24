// Blocco I (2.1.0): "Collegamenti tra sezioni" accesi con le novità 2.1.0.
// Gruppo "Dalla bucket list", "Già in Ristoranti" / "Trasforma in" sulla
// card, "Aggiungi a Shopping" nelle checklist; nascosti a Solo lettura e
// spenti senza AMATERASU_210. Prova a 390 px con testo al 100% e al 200%.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_item_type.dart';
import 'package:amaterasutrip/features/trips/bucket_list/models/bucket_list_item.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/checklists/widgets/trip_checklist_shopping_link.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/bucket/trip_bucket_group.dart';
import 'package:amaterasutrip/features/trips/sections/bucket/trip_bucket_status.dart';
import 'package:amaterasutrip/features/trips/sections/bucket/trip_bucket_transform.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_sources.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import '../../../../screenshots/screenshot_kit.dart';

BucketListItem _item(String id, String name) => BucketListItem(
  id: id,
  tripId: 't1',
  name: name,
  city: 'Osaka',
  country: 'Giappone',
  type: BucketItemType.experience,
  createdByUid: 'o',
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

final _ramen = _item('b1', 'Ramen Ichiran');
final _sushi = _item('b2', 'Sushi Daiwa');

List<Override> _overrides(TripRole role) => [
  tripBucketItemsProvider.overrideWith((ref, id) async => [_ramen, _sushi]),
  tripBucketTransformsProvider.overrideWith(
    (ref, id) async => {'b2': (TripSearchSection.restaurants, 'r9')},
  ),
  tripChecklistShoppingLinksProvider.overrideWith(
    (ref, id) async => {'e2': 's1'},
  ),
  tripAccessProvider.overrideWith((ref, id) => TripAccess(role: role)),
  tripSearchUidProvider.overrideWithValue('o'),
];

const _list = TripChecklist(tripId: 't1', createdByUid: 'o', title: 'Valigia');
const _e1 = TripChecklistEntry(id: 'e1', text: 'Adattatore', category: 'x');
const _e2 = TripChecklistEntry(id: 'e2', text: 'Ombrello', category: 'x');

Future<void> _pump(
  WidgetTester tester,
  TripRole role,
  double scale, {
  double width = 390,
}) async {
  await screenshotFonts();
  tester.view.physicalSize = Size(width, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: _overrides(role),
      child: MaterialApp(
        locale: const Locale('it'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                const TripBucketGroup(
                  tripId: 't1',
                  target: TripBucketTarget.restaurants,
                ),
                TripBucketStatus(item: _ramen),
                TripBucketStatus(item: _sushi),
                const TripChecklistShoppingLink(list: _list, entry: _e1),
                const TripChecklistShoppingLink(list: _list, entry: _e2),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  // Giro 14 (punto 21): the button stands under the name, which keeps the
  // whole width.
  for (final width in [360.0, 390.0, 1280.0]) {
    testWidgets('Dalla bucket list: button under the name at $width px', (
      tester,
    ) async {
      await _pump(tester, TripRole.traveler, 1, width: width);
      if (!amaterasuSectionLinksEnabled) return;
      final name = tester.getRect(find.byKey(const Key('bucket-ref-b1')));
      final button = tester.getRect(
        find.byKey(const Key('bucket-transform-b1')),
      );
      expect(button.top, greaterThanOrEqualTo(name.bottom));
      expect(button.left, closeTo(name.left, 1));
    });
  }
  for (final scale in [1.0, 2.0]) {
    testWidgets('links in every place at 390 px, text x$scale', (tester) async {
      await _pump(tester, TripRole.traveler, scale);
      expect(tester.takeException(), isNull);
      final on = amaterasuSectionLinksEnabled ? findsOneWidget : findsNothing;
      // Ramen not yet transformed: in the group and with "Trasforma in".
      expect(find.byKey(const Key('bucket-group-restaurants')), on);
      expect(find.byKey(const Key('bucket-transform-b1')), on);
      expect(find.byKey(const Key('bucket-transform-menu-b1')), on);
      // Sushi already a restaurant: "Già in Ristoranti" with "Vai".
      expect(find.byKey(const Key('bucket-goto-b2')), on);
      expect(find.byKey(const Key('bucket-ref-b2')), findsNothing);
      // Checklist: one to add, one already in Shopping.
      expect(find.byKey(const Key('checklist-to-shopping-e1')), on);
      expect(find.byKey(const Key('checklist-shopping-goto-e2')), on);
    });
  }

  testWidgets('Solo lettura: sees "Già in", cannot transform or add', (
    tester,
  ) async {
    await _pump(tester, TripRole.viewer, 1);
    final hidden = amaterasuRuoliEnabled || !amaterasuSectionLinksEnabled;
    final gone = hidden ? findsNothing : findsOneWidget;
    expect(find.byKey(const Key('bucket-group-restaurants')), gone);
    expect(find.byKey(const Key('bucket-transform-menu-b1')), gone);
    expect(find.byKey(const Key('checklist-to-shopping-e1')), gone);
    expect(
      find.byKey(const Key('bucket-goto-b2')),
      amaterasuSectionLinksEnabled ? findsOneWidget : findsNothing,
    );
  });
}
