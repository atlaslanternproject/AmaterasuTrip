// Numero delle richieste di entrare (giro 15, 2.1.4) sull'icona di
// Viaggiatori in Altro: solo per l'Organizzatore, letto una volta quando la
// pagina si apre (niente controlli continui). Senza richieste, solo l'icona.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';

class TripJoinRequestBadge extends ConsumerWidget {
  const TripJoinRequestBadge({
    super.key,
    required this.tripId,
    required this.child,
  });

  /// Null: no badge (every item of Altro but Viaggiatori).
  final String? tripId;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = tripId;
    if (id == null) return child;
    final access = ref.watch(tripAccessProvider(id));
    if (!(access?.can(TripPermission.manageInvitations) ?? false)) {
      return child;
    }
    final count =
        ref
            .watch(tripReadableLinksProvider(id))
            .asData
            ?.value
            .requests
            .length ??
        0;
    return Badge(
      key: const Key('join-request-badge'),
      isLabelVisible: count > 0,
      label: Text('$count'),
      child: child,
    );
  }
}
