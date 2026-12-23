// Nono giro, blocco A (G8): un acquisto con la spesa collegata è "Comprato"
// sulla card, quindi non deve mai mostrare "Segna comprato" e il contatore
// in alto lo conta. Riproduce il difetto del viaggio vero (Taccuino).
// Gira solo con l'anteprima accesa (dove la card lo dice comprato).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/shopping/trip_shopping_page.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_packing_item.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../sections/support/fake_section_store.dart';

const notebook = TripShoppingItem(
  id: 'nb',
  tripId: 't1',
  createdByUid: 'anna',
  name: 'Taccuino + Penna per timbri',
  expenseId: 'e1',
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets(
    'bought through its expense: no "Segna comprato", counted',
    (tester) async {
      bigWindow(tester, width: 1000);
      final shop = FakeSectionStore<TripShoppingItem>(items: const [notebook]);
      final pack = FakeSectionStore<TripPackingItem>(items: const []);
      await tester.pumpWidget(
        sectionsTestApp(
          const TripShoppingPage(tripId: 't1'),
          overrides: [
            tripShoppingStoreProvider.overrideWithValue(shop),
            tripPackingStoreProvider.overrideWithValue(pack),
          ],
        ),
      );
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(find.text('Comprato'), findsWidgets);
      expect(find.text('Segna comprato'), findsNothing);
      expect(find.textContaining('1 comprata'), findsOneWidget);
    },
    skip: !amaterasuPreview,
  );
}
