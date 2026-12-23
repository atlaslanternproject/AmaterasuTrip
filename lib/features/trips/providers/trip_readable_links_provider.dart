// Provider dei link leggibili (giro 11, J, 2.1.0): il repository e lo stato
// dei link di un viaggio, riletto dopo ogni modifica.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/trip_readable_links_repository.dart';

final tripReadableLinksRepositoryProvider =
    Provider<TripReadableLinksRepository>(
      (ref) => TripReadableLinksRepository(),
    );

final tripReadableLinksProvider = FutureProvider.autoDispose
    .family<TripReadableLinks, String>(
      (ref, tripId) =>
          ref.watch(tripReadableLinksRepositoryProvider).get(tripId),
    );

final tripViewProvider = FutureProvider.autoDispose
    .family<Map<Object?, Object?>, String>(
      (ref, slug) => ref.watch(tripReadableLinksRepositoryProvider).view(slug),
    );
