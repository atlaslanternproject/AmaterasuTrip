// Giro 17 (parte B): tra due card c'è sempre lo stesso spazio, mai sotto
// AmaterasuSpacing.cardGap (12), in verticale e in orizzontale. Misura le
// card vere della pagina Shopping (elenco comune delle sezioni) a 360, 390
// e 1280 px con il testo al 100% e al 130%, in vista Card ed Elenco.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/shopping/trip_shopping_page.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_card.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_list_row.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_packing_item.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/trips/sections/support/fake_section_store.dart';

/// The smallest gap between two neighbour boxes, down or across.
double? smallestGap(List<Rect> boxes) {
  double? best;
  void keep(double g) => best = best == null || g < best! ? g : best;
  for (final a in boxes) {
    for (final b in boxes) {
      if (identical(a, b)) continue;
      final sameColumn = a.left < b.right && b.left < a.right;
      final sameRow = a.top < b.bottom && b.top < a.bottom;
      if (sameColumn && b.top >= a.bottom - 0.5) keep(b.top - a.bottom);
      if (sameRow && b.left >= a.right - 0.5) keep(b.left - a.right);
    }
  }
  return best;
}

Future<void> openShopping(
  WidgetTester tester,
  double width,
  double scale,
) async {
  tester.view.physicalSize = Size(width, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    sectionsTestApp(
      const TripShoppingPage(tripId: 't1'),
      overrides: [
        tripShoppingStoreProvider.overrideWithValue(
          FakeSectionStore<TripShoppingItem>(
            items: [
              for (var i = 1; i <= 6; i++)
                TripShoppingItem(
                  id: 'i$i',
                  tripId: 't1',
                  createdByUid: 'anna',
                  name: 'Acquisto $i',
                ),
            ],
          ),
        ),
        tripPackingStoreProvider.overrideWithValue(
          FakeSectionStore<TripPackingItem>(items: const []),
        ),
      ],
    ),
  );
  await tester.pumpAndSettle();
}

List<Rect> rectsOf(WidgetTester tester, Type type) => find
    .byType(type)
    .evaluate()
    .map((e) => tester.getRect(find.byWidget(e.widget)))
    .toList();

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('la costante è 12', () => expect(AmaterasuSpacing.cardGap, 12));

  for (final width in [360.0, 390.0, 1280.0]) {
    for (final scale in [1.0, 1.3]) {
      testWidgets(
        'card a $width px, testo ${(scale * 100).round()}%',
        skip: !amaterasuPreview,
        (tester) async {
          await openShopping(tester, width, scale);
          final cards = rectsOf(tester, TripSectionCard);
          expect(cards.length, greaterThan(1));
          expect(
            smallestGap(cards),
            greaterThanOrEqualTo(AmaterasuSpacing.cardGap - 0.01),
          );
          await tester.tap(find.byKey(const Key('shopping-view-list')));
          await tester.pumpAndSettle();
          final rows = rectsOf(tester, TripSectionListRow);
          expect(rows.length, greaterThan(1));
          expect(
            smallestGap(rows),
            greaterThanOrEqualTo(AmaterasuSpacing.cardGap - 0.01),
          );
        },
      );
    }
  }
}
