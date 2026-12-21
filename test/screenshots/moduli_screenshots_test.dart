// Fotografie dei moduli allineati alle tavole (settimo giro, blocco A):
// Bucket (gli stessi pezzi comuni della pagina, che legge Firebase da
// sola), Alloggi e Conti delle Spese, a 390x844 e 1440x900. Di serie è
// saltato; per rifarle: flutter test --update-goldens --dart-define=AMATERASU_ANTEPRIMA=true test/screenshots

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_fixed_header_page.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_conti_page.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/hotels/trip_hotels_page.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_view.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_toolbar.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/trips/bucket_list/bucket_card_v2_test.dart'
    show bucketCardSample;
import '../features/trips/budget/presentation/b87_screens_test.dart'
    show legacyApi;
import '../features/trips/stays/support/fake_trip_stays.dart';
import 'screenshot_kit.dart';

/// The bucket list page as built by the app, with sample cards.
class _BucketBoard extends StatelessWidget {
  const _BucketBoard();

  @override
  Widget build(BuildContext context) {
    void add() {}
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      floatingActionButton: amaterasuFloatingAdd(
        context,
        keyPrefix: 'bucket',
        label: 'Aggiungi attività',
        onAdd: add,
      ),
      body: SafeArea(
        child: AmaterasuFixedHeaderPage(
          maxWidth: AmaterasuLayout.wideMaxWidth,
          header: Column(
            children: [
              TripSectionHeader(
                tripId: 't1',
                title: 'Bucket list',
                showBack: false,
                subtitle: const Text(
                  '37 idee · 4 viaggiatori · 3 da votare per te',
                  style: TextStyle(color: AmaterasuColors.textSecondary),
                ),
                action: amaterasuHeaderAdd(
                  context,
                  keyPrefix: 'bucket',
                  label: 'Aggiungi attività',
                  onAdd: add,
                ),
              ),
              TripSectionToolbar(
                keyPrefix: 'bucket',
                groups: [
                  TripSectionFilterGroup(
                    id: 'sort',
                    title: 'Ordina',
                    isSort: true,
                    options: const [('priority', 'Priorità del gruppo')],
                    selected: 'priority',
                    onSelected: (_) {},
                  ),
                ],
                view: TripSectionView.cards,
                onView: (_) {},
                onClear: () {},
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.md,
            ),
            children: [
              bucketCardSample(),
              const SizedBox(height: AmaterasuSpacing.sm2),
              bucketCardSample(
                id: 'a2',
                name: 'Shibuya Crossing',
                level: 'A',
                mine: null,
                voted: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  setUpAll(screenshotFonts);

  for (final (size, tag) in [
    (const Size(390, 844), '390x844'),
    (const Size(1440, 900), '1440x900'),
  ]) {
    testWidgets('bucket $tag', (tester) async {
      await screenshot(tester, const _BucketBoard(), size, 'bucket_$tag');
    }, skip: !amaterasuPreview);

    testWidgets('alloggi $tag', (tester) async {
      final repository = FakeTripStaysRepository();
      await screenshot(
        tester,
        const TripHotelsPage(tripId: 't1'),
        size,
        'alloggi_$tag',
        overrides: [
          tripStaysProvider('t1').overrideWith(
            (ref) => Stream.value([
              testStay('a', name: 'Hotel Gracery Shinjuku', day: 12),
              testStay('b', name: 'Ryokan Sawanoya', day: 16),
            ]),
          ),
          tripStaysRepositoryProvider.overrideWithValue(repository),
          tripStaysOwnerUidProvider('t1').overrideWith((ref) => 'anna'),
          tripStaysMemberNamesProvider(
            't1',
          ).overrideWith((ref) => const {'anna': 'Anna'}),
          tripStaysTripInfoProvider('t1').overrideWith((ref) => null),
          tripStaysBudgetApiProvider(
            't1',
          ).overrideWith((ref) => FakeBudgetApi(uid: 'anna')),
          amaterasuPlaceInfoProvider.overrideWithValue(FakePlaceInfo()),
        ],
      );
    }, skip: !amaterasuPreview);

    testWidgets('spese conti $tag', (tester) async {
      await screenshot(
        tester,
        SpeseV2ContiPage(api: legacyApi(), displayCurrency: 'EUR'),
        size,
        'spese_conti_$tag',
      );
    }, skip: !amaterasuPreview);
  }
}
