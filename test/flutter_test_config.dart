// Impostazioni comuni a tutti i test (lancio 2.0.0): Hikari non "respira",
// come con "Riduci animazioni", così le attese dei test finiscono. Il test
// della mascotte la rimette in moto da sé. Il sole del caricamento NON è
// fermato: se gira per sempre, il test lo deve vedere.
import 'dart:async';

import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  amaterasuMascotAnimation = false;
  await testMain();
}
