// Stato della rete per l'app (decisione 11): parte dal valore del browser e
// cambia con i suoi eventi. Un solo ascolto per tutta l'app.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'amaterasu_online.dart';

class AmaterasuOnlineNotifier extends Notifier<bool> {
  @override
  bool build() {
    amaterasuListenOnline((on) => state = on);
    return amaterasuIsOnline();
  }

  /// For tests.
  void set(bool online) => state = online;
}

final amaterasuOnlineProvider = NotifierProvider<AmaterasuOnlineNotifier, bool>(
  AmaterasuOnlineNotifier.new,
);
