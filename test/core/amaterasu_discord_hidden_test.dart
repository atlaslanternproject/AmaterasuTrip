// Test del pulsante Discord nascosto (1.115.1): finché l'accesso con
// Discord non è attivo il pulsante non compare in accesso e registrazione.

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_discord_button.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Discord sign-in is hidden until it works', () {
    expect(amaterasuDiscordEnabled, isFalse);
  });
}
