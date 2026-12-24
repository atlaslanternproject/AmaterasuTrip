// Inviti leggibili e link di sola lettura (giro 11, J, 2.1.0): chiamate
// alle functions del blocco J. L'app non legge mai direttamente questi
// dati (le regole li chiudono a tutti): passa sempre dal server.

import 'package:cloud_functions/cloud_functions.dart';

/// What a read-only link shows; booking codes off by default.
class TripViewParts {
  const TripViewParts({
    this.itinerary = true,
    this.staysTransports = true,
    this.bucket = true,
    this.bookingCodes = false,
  });

  factory TripViewParts.fromMap(Map<Object?, Object?>? map) => TripViewParts(
    itinerary: map?['itinerary'] != false,
    staysTransports: map?['staysTransports'] != false,
    bucket: map?['bucket'] != false,
    bookingCodes: map?['bookingCodes'] == true,
  );

  final bool itinerary, staysTransports, bucket, bookingCodes;

  Map<String, bool> toMap() => {
    'itinerary': itinerary,
    'staysTransports': staysTransports,
    'bucket': bucket,
    'bookingCodes': bookingCodes,
  };

  TripViewParts copyWith({
    bool? itinerary,
    bool? staysTransports,
    bool? bucket,
    bool? bookingCodes,
  }) => TripViewParts(
    itinerary: itinerary ?? this.itinerary,
    staysTransports: staysTransports ?? this.staysTransports,
    bucket: bucket ?? this.bucket,
    bookingCodes: bookingCodes ?? this.bookingCodes,
  );
}

/// A person asking to join with the readable invite (username only).
typedef TripJoinRequest = ({String uid, String username});

class TripReadableLinks {
  const TripReadableLinks({
    this.invite,
    this.view,
    this.viewParts = const TripViewParts(),
    this.requests = const [],
  });

  final String? invite, view;
  final TripViewParts viewParts;
  final List<TripJoinRequest> requests;
}

class TripReadableLinksRepository {
  /// Without [functions], the region of the app (tests pass a fake).
  TripReadableLinksRepository([this._custom]);

  final FirebaseFunctions? _custom;

  FirebaseFunctions get _functions =>
      _custom ?? FirebaseFunctions.instanceFor(region: 'europe-west1');

  Future<Map<Object?, Object?>> _call(
    String name,
    Map<String, Object?> data,
  ) async {
    final result = await _functions.httpsCallable(name).call<Object?>(data);
    return (result.data as Map<Object?, Object?>?) ?? const {};
  }

  Future<TripReadableLinks> get(String tripId) async {
    final data = await _call('getReadableLinks', {'tripId': tripId});
    final view = data['view'] as Map<Object?, Object?>?;
    return TripReadableLinks(
      invite: data['invite'] as String?,
      view: view?['slug'] as String?,
      viewParts: TripViewParts.fromMap(
        view?['parts'] as Map<Object?, Object?>?,
      ),
      requests: [
        for (final r in (data['requests'] as List<Object?>? ?? const []))
          if (r is Map<Object?, Object?>)
            (uid: '${r['uid']}', username: '${r['username'] ?? ''}'),
      ],
    );
  }

  /// New (or regenerated) link of [kind] ("invite" or "view").
  Future<String> create(
    String tripId,
    String kind, {
    TripViewParts? parts,
  }) async {
    final data = await _call('createReadableLink', {
      'tripId': tripId,
      'kind': kind,
      if (parts != null) 'parts': parts.toMap(),
    });
    return '${data['slug']}';
  }

  Future<void> revoke(String tripId, String kind) =>
      _call('revokeReadableLink', {'tripId': tripId, 'kind': kind});

  Future<void> decide(String tripId, String uid, {required bool approve}) =>
      _call('decideTripJoin', {
        'tripId': tripId,
        'targetUid': uid,
        'approve': approve,
      });

  /// Asks to join; returns the trip name.
  Future<String> requestJoin(String slug) async {
    final data = await _call('requestTripJoin', {'slug': slug});
    final trip = data['trip'] as Map<Object?, Object?>?;
    return '${trip?['name'] ?? ''}';
  }

  /// The read-only view of a trip (no account needed).
  Future<Map<Object?, Object?>> view(String slug) =>
      _call('getTripView', {'slug': slug});
}
