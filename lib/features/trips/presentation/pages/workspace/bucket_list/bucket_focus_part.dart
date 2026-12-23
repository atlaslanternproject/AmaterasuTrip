// Parte di trip_bucket_list_page.dart: piccolo aggancio di sola navigazione
// (1.81.0, ok del proprietario): aperta da "Portami alla selezione" della
// Mappa con ?focus=<id>, la pagina scorre fino all'attività e la evidenzia
// per 3 secondi, come le sezioni nuove. Nessun dato o funzione cambiati.

// ignore_for_file: invalid_use_of_protected_member
part of 'trip_bucket_list_page.dart';

extension _BucketFocus on _TripBucketListPageState {
  /// [child] with an accent border when it is the activity to reach.
  Widget _focused(BucketListItem item, Widget child) {
    if (item.id != _focusId) return child;
    if (!_focusShown) {
      _focusShown = true;
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        final target = _focusKey.currentContext;
        if (target != null && target.mounted) {
          await Scrollable.ensureVisible(
            target,
            alignment: 0.1,
            duration: const Duration(milliseconds: 250),
          );
        }
        await Future<void>.delayed(const Duration(seconds: 3));
        if (mounted) setState(() => _focusId = null);
      });
    }
    return DecoratedBox(
      key: _focusKey,
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
        border: Border.all(color: AmaterasuColors.primary, width: 2),
      ),
      child: child,
    );
  }
}
