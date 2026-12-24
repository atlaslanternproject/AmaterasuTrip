// Mostra [child] solo a chi può fare [action] nel viaggio (giro 11, G,
// 2.1.0): così il "+" di Bucket list, Alloggi, Spese e Itinerario sparisce
// per "Solo lettura" invece di portare a un errore. Senza i ruoli accesi
// mostra sempre [child], come prima.

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';

class TripCanGate extends StatelessWidget {
  const TripCanGate({
    super.key,
    required this.tripId,
    required this.action,
    required this.child,
  });

  final String tripId;
  final TripAction action;
  final Widget child;

  /// [child] behind the gate; null stays null.
  static Widget? wrap(String tripId, TripAction action, Widget? child) =>
      child == null || !amaterasuRuoliEnabled
      ? child
      : TripCanGate(tripId: tripId, action: action, child: child);

  @override
  Widget build(BuildContext context) {
    // A page shown outside the app (some tests) has no roles to read.
    try {
      ProviderScope.containerOf(context, listen: false);
    } on StateError {
      return child;
    }
    return Consumer(
      builder: (context, ref, child) =>
          ref.watch(tripCanProvider((tripId, action)))
          ? child!
          : const SizedBox.shrink(),
      child: child,
    );
  }
}
