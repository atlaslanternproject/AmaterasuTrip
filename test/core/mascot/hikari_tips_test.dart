// Test dei suggerimenti di Hikari: una volta sola per id, interruttore
// generale e "Ripristina", tutto solo sul dispositivo.

import 'package:amaterasutrip/core/widgets/mascot/hikari_tips_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('un suggerimento compare una volta sola', () async {
    expect(await HikariTipsStore.shouldShow('home'), isTrue);
    await HikariTipsStore.markSeen('home');
    expect(await HikariTipsStore.shouldShow('home'), isFalse);
    expect(await HikariTipsStore.shouldShow('search'), isTrue);
  });

  test('spenti dall\'interruttore e ripristinati', () async {
    await HikariTipsStore.markSeen('home');
    await HikariTipsStore.setEnabled(false);
    expect(await HikariTipsStore.shouldShow('search'), isFalse);
    await HikariTipsStore.setEnabled(true);
    await HikariTipsStore.resetAll();
    expect(await HikariTipsStore.shouldShow('home'), isTrue);
  });
}
