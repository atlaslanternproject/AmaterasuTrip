// Parte di trip_bucket_list_page.dart: "Nuovo" dal "+" dell'Itinerario
// (1.106.0). Apre lo stesso editor della pagina; se l'attività viene
// creata la aggiunge all'itinerario (giorno predefinito, in fondo) e torna
// all'Itinerario. Nessun cambio a campi, dati, regole o comportamento.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketItineraryNew on _TripBucketListPageState {
  Future<void> _openNewForItinerary() async {
    if (!mounted) return;
    await _openEditor();
    if (!mounted) return;
    final router = GoRouter.of(context);
    final id = _createdForItinerary;
    if (id != null) {
      await addElementToTripItinerary(
        context,
        tripId: widget.tripId,
        section: TripSearchSection.bucketList,
        refId: id,
      );
    }
    router.go('/trips/${widget.tripId}/itinerary');
  }
}
