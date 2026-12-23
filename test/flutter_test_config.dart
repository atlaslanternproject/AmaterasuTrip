// Impostazioni comuni a tutti i test (lancio 2.0.0): Hikari non "respira"
// e la barra dell'avviso breve resta ferma, come con "Riduci animazioni",
// così le attese dei test finiscono. Il sole del caricamento NON è fermato:
// se gira per sempre, il test lo deve vedere. Giro 11: la coda dei popup
// che si aprono da soli riparte vuota a ogni test.
import 'dart:async';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_popup_queue.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_toast_hikari.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  amaterasuMascotAnimation = false;
  amaterasuToastBarAnimation = false;
  setUp(AmaterasuPopupQueue.reset);
  await testMain();
}
