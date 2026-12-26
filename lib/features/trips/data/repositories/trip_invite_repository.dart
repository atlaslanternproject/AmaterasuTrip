// Vecchio invito /invite/ (tramite Cloud Functions): revoca, stato,
// validazione e richiesta di entrare. Dal giro 15 (2.1.4) non si crea più:
// l'invito unico è quello leggibile (TripReadableLinksRepository).

import 'package:cloud_functions/cloud_functions.dart';

enum TripInviteStatus { missing, active, revoked }

/// What the old link did: a request was sent, or (old server) joined.
enum TripJoinOutcome { requested, joined }

/// Reads both answers of acceptTripInvite, the new and the old one.
TripJoinOutcome tripJoinOutcomeOf(Map<String, dynamic> data, String tripId) {
  if (data['requested'] == true) return TripJoinOutcome.requested;
  if (data['accepted'] == true &&
      data['tripId'] == tripId &&
      data['role'] == 'traveler') {
    return TripJoinOutcome.joined;
  }
  throw StateError('Invalid invitation acceptance response.');
}

class TripInviteRepository {
  TripInviteRepository({FirebaseFunctions? functions})
    : _functions =
          functions ?? FirebaseFunctions.instanceFor(region: 'europe-west1');

  final FirebaseFunctions _functions;

  Future<bool> revokeTripInvite({required String tripId}) async {
    final callable = _functions.httpsCallable('revokeTripInvite');

    final result = await callable.call<Map<String, dynamic>>({
      'tripId': tripId,
    });

    final revoked = result.data['revoked'];

    if (revoked is! bool) {
      throw StateError('Invalid revokeTripInvite response.');
    }

    return revoked;
  }

  Future<TripInviteStatus> getTripInviteStatus({required String tripId}) async {
    final callable = _functions.httpsCallable('getTripInviteStatus');

    final result = await callable.call<Map<String, dynamic>>({
      'tripId': tripId,
    });

    final status = result.data['status'];

    return switch (status) {
      'missing' => TripInviteStatus.missing,
      'active' => TripInviteStatus.active,
      'revoked' => TripInviteStatus.revoked,
      _ => throw StateError('Invalid getTripInviteStatus response.'),
    };
  }

  Future<ValidatedTripInvite> validateTripInvite({
    required String tripId,
    required String token,
  }) async {
    final callable = _functions.httpsCallable('validateTripInvite');

    final result = await callable.call<Map<String, dynamic>>({
      'tripId': tripId,
      'token': token,
    });

    final data = result.data;
    final valid = data['valid'];
    final trip = data['trip'];

    if (valid is! bool || valid != true || trip is! Map) {
      throw StateError('Invalid validateTripInvite response.');
    }

    final normalizedTrip = Map<String, dynamic>.from(trip);

    return ValidatedTripInvite(
      tripId: normalizedTrip['id'] as String? ?? tripId,
      name: normalizedTrip['name'] as String? ?? '',
      destination: normalizedTrip['destination'] as String? ?? '',
      coverUrl: normalizedTrip['coverUrl'] as String?,
      startDate: _dateTimeFromMilliseconds(normalizedTrip['startDate']),
      endDate: _dateTimeFromMilliseconds(normalizedTrip['endDate']),
    );
  }

  /// Old /invite/ link: since 2.1.4 it asks to join (the server answers
  /// requested); a server still on the old code answers accepted.
  Future<TripJoinOutcome> joinTripInvite({
    required String tripId,
    required String token,
  }) async {
    final callable = _functions.httpsCallable('acceptTripInvite');
    final result = await callable.call<Map<String, dynamic>>({
      'tripId': tripId,
      'token': token,
      'presenceConfirmed': true,
    });
    return tripJoinOutcomeOf(result.data, tripId);
  }

  Future<int> migrateOwnedTripsMembership() async {
    final callable = _functions.httpsCallable('migrateOwnedTripsMembership');

    final result = await callable.call<Map<String, dynamic>>();

    final migratedTrips = result.data['migratedTrips'];

    if (migratedTrips is! int) {
      throw StateError('Invalid migrateOwnedTripsMembership response.');
    }

    return migratedTrips;
  }

  static DateTime? _dateTimeFromMilliseconds(dynamic value) {
    if (value is! num) {
      return null;
    }

    return DateTime.fromMillisecondsSinceEpoch(value.toInt());
  }
}

class ValidatedTripInvite {
  const ValidatedTripInvite({
    required this.tripId,
    required this.name,
    required this.destination,
    required this.startDate,
    required this.endDate,
    this.coverUrl,
  });

  final String tripId;
  final String name;
  final String destination;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? coverUrl;
}
