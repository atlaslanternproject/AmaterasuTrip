// Blocco J: quale suggerimento di Hikari per quale schermata, e la
// priorità delle Hikari mentre il suggerimento è aperto.

import 'package:flutter_test/flutter_test.dart';

import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_tip_routes.dart';
import 'package:amaterasutrip/l10n/app_localizations_it.dart';

void main() {
  tearDown(() {
    amaterasuTipShown.value = false;
    amaterasuOfflineCardShown.value = false;
    amaterasuToastHikariShown.value = false;
  });

  test('percorso -> suggerimento', () {
    expect(hikariTipIdFor('/home'), 'home');
    expect(hikariTipIdFor('/trips'), 'trips');
    expect(hikariTipIdFor('/trips/create'), isNull);
    expect(hikariTipIdFor('/trips/abc'), 'trip');
    expect(hikariTipIdFor('/trips/abc/itinerary'), 'itinerary');
    expect(hikariTipIdFor('/trips/abc/more/expenses'), 'expenses');
    expect(hikariTipIdFor('/trips/abc/more/checklists/l1'), isNull);
    expect(hikariTipIdFor('/trips/abc/settings/privacy'), isNull);
    expect(hikariTipIdFor('/settings/appearance'), isNull);
  });

  test('ogni suggerimento ha il suo testo', () {
    final l10n = AppLocalizationsIt();
    final texts = {for (final id in hikariTipIds) hikariTipText(l10n, id)};
    expect(texts.length, hikariTipIds.length);
  });

  test('col suggerimento aperto resta solo la sua Hikari', () {
    amaterasuTipShown.value = true;
    expect(amaterasuMascotHidden(), isTrue);
    expect(amaterasuMascotHidden(inTip: true), isFalse);
    amaterasuOfflineCardShown.value = true;
    expect(amaterasuMascotHidden(inTip: true), isTrue);
    expect(amaterasuMascotHidden(keepOffline: true), isFalse);
  });
}
