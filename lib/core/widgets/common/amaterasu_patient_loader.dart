// Caricamento con pazienza (quinto giro, blocco B): il sole di
// AmaterasuLoader, ma dopo [after] lascia il posto a un testo. Così un
// caricamento che non finisce non resta mai un sole che gira per sempre.

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'amaterasu_loader.dart';

class AmaterasuPatientLoader extends StatefulWidget {
  const AmaterasuPatientLoader({
    super.key,
    required this.slowText,
    this.after = const Duration(seconds: 15),
  });

  /// Shown instead of the sun when the wait is too long.
  final String slowText;
  final Duration after;

  @override
  State<AmaterasuPatientLoader> createState() => _AmaterasuPatientLoaderState();
}

class _AmaterasuPatientLoaderState extends State<AmaterasuPatientLoader> {
  late final Timer _timer = Timer(widget.after, () {
    if (mounted) setState(() => _slow = true);
  });
  bool _slow = false;

  @override
  void initState() {
    super.initState();
    _timer;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _slow
      ? Text(
          widget.slowText,
          key: const Key('patient-loader-slow'),
          style: const TextStyle(color: AmaterasuColors.textSecondary),
        )
      : const AmaterasuLoader();
}
