// Parte di trip_bucket_list_page.dart: salvataggio di un'attività.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketMethodSaveActivity on _TripBucketListPageState {
  Future<void> _saveActivity({
    BucketListItem? existing,
    required String name,
    required String city,
    required String country,
    required BucketItemType type,
    required int? duration,
    required String notes,
    required String customCategory,
    required List<String> usefulLinks,
    required String? placeId,
    required String? address,
    required double? latitude,
    required double? longitude,
  }) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      throw StateError('Authentication required');
    }

    final normalizedName = name.trim().toLowerCase().replaceAll(
      RegExp(r'[^\p{L}\p{N}]', unicode: true),
      '',
    );
    final normalizedCity = city.trim().toLowerCase().replaceAll(
      RegExp(r'[^\p{L}\p{N}]', unicode: true),
      '',
    );
    final existingDocs = await FirebaseFirestore.instance
        .collection('trips')
        .doc(widget.tripId)
        .collection('bucketList')
        .get();
    for (final doc in existingDocs.docs) {
      if (doc.id == existing?.id) continue;
      final fields = doc.data();
      final otherPlace = (fields['googlePlaceId'] as String? ?? '').trim();
      if (placeId != null &&
          placeId.trim().isNotEmpty &&
          otherPlace == placeId.trim()) {
        throw StateError(
          amaterasuFormattatoriEnabled
              ? _l.glossBucketPlaceExists
              : _l.bucketThisGoogleMapsPlace,
        );
      }
      String norm(Object? v) => (v?.toString() ?? '')
          .trim()
          .toLowerCase()
          .replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');
      if (normalizedName.isNotEmpty &&
          normalizedName == norm(fields['name']) &&
          normalizedCity == norm(fields['city'])) {
        throw StateError(_l.bucketAnActivityWithThe);
      }
    }
    await _registerCategory(customCategory);
    final now = DateTime.now().toUtc();

    if (existing == null) {
      final id = (placeId?.trim().isNotEmpty ?? false)
          ? 'place_${base64Url.encode(utf8.encode(placeId!.trim())).replaceAll('=', '')}'
          : _activities.newActivityId(widget.tripId);

      final item = BucketListItem(
        id: id,
        tripId: widget.tripId,
        name: name.trim(),
        city: city.trim(),
        country: country.trim(),
        type: type,
        durationMinutes: duration,
        notes: notes.trim(),
        customCategory: customCategory.trim().isEmpty
            ? null
            : customCategory.trim(),
        usefulLinks: usefulLinks,
        googlePlaceId: placeId,
        address: address,
        latitude: latitude,
        longitude: longitude,
        createdByUid: uid,
        createdAt: now,
        updatedAt: now,
      );

      await _activities.create(item);
      _createdForItinerary = id;
    } else {
      final updated = BucketListItem(
        id: existing.id,
        tripId: existing.tripId,
        name: name.trim(),
        city: city.trim(),
        country: country.trim(),
        type: type,
        durationMinutes: duration,
        notes: notes.trim(),
        customCategory: customCategory.trim().isEmpty
            ? null
            : customCategory.trim(),
        usefulLinks: usefulLinks,
        googlePlaceId: placeId,
        address: address,
        latitude: latitude,
        longitude: longitude,
        createdByUid: existing.createdByUid,
        createdAt: existing.createdAt,
        updatedAt: now.isAfter(existing.updatedAt)
            ? now
            : existing.updatedAt.add(const Duration(milliseconds: 1)),
      );

      await _activities.update(updated);
    }
    // Giro 20 (punto 6): Mappa, Itinerario and Luoghi salvati read again.
    if (mounted) {
      try {
        ProviderScope.containerOf(
          context,
          listen: false,
        ).invalidate(tripMapDataProvider(widget.tripId));
      } on StateError {
        // A page shown without providers (some tests).
      }
    }
  }
}
