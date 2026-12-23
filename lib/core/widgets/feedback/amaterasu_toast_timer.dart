// Lancio 2.0.0: il tempo dell'avviso breve vive dentro l'avviso. Finito il
// tempo lo chiude; se l'avviso sparisce prima (tocco, pagina chiusa) il
// timer si spegne con lui, invece di restare acceso a vuoto.

import 'dart:async';

import 'package:flutter/widgets.dart';

class AmaterasuToastTimer extends StatefulWidget {
  const AmaterasuToastTimer({
    super.key,
    required this.duration,
    required this.onDone,
    required this.child,
  });

  final Duration duration;
  final VoidCallback onDone;
  final Widget child;

  @override
  State<AmaterasuToastTimer> createState() => _AmaterasuToastTimerState();
}

class _AmaterasuToastTimerState extends State<AmaterasuToastTimer> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.duration, widget.onDone);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
