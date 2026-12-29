// Elenco dei luoghi raccolti per zona (blocco D, tavola LuoghiSalvati),
// separato dal raccoglitore nel giro 11 senza cambiarlo: ogni luogo con le
// sezioni dove compare; il tocco lo apre dove è salvato ("Vai a").

part of 'trip_places_collector.dart';

class _ZonedList extends StatelessWidget {
  const _ZonedList({required this.tripId, required this.places, this.onOwn});

  final String tripId;
  final List<TripCollectedPlace> places;
  final ValueChanged<String>? onOwn;

  void _open(BuildContext context, TripCollectedPlace p) {
    final r = p.refs.first;
    // Giro 20 (punto 20): already on Luoghi salvati, "Vai a" moved
    // nothing: the place opens here.
    if (r.section == TripSearchSection.savedPlaces && onOwn != null) {
      return onOwn!(r.refId);
    }
    final route = r.section.route(tripId, r.refId);
    if (r.section.highlights) {
      tripSectionGoTo(context, route: route, id: r.refId);
    } else {
      context.go(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    const small = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    return Align(
      alignment: AmaterasuLayout.listAlignment,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.listMaxWidth,
        ),
        child: ListView(
          key: const Key('places-collector'),
          padding: const EdgeInsets.all(AmaterasuSpacing.md),
          children: [
            for (final (zone, list) in tripPlacesByZone(places)) ...[
              Padding(
                padding: const EdgeInsets.only(top: AmaterasuSpacing.sm2),
                child: Text(
                  zone ??
                      (amaterasuDatiScorrimentoEnabled
                          ? l10n.placesNoZone
                          : l10n.placesOther),
                  style: const TextStyle(
                    color: AmaterasuColors.accentAmber,
                    fontSize: AmaterasuTextSize.section,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              for (final p in list)
                ListTile(
                  key: Key('places-row-${p.refs.first.refId}'),
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    p.refs.first.section.icon,
                    color: AmaterasuColors.accentBudget,
                  ),
                  title: Text(
                    p.name,
                    style: const TextStyle(color: AmaterasuColors.textPrimary),
                  ),
                  subtitle: Text(
                    p.sections.map((s) => s.label(l10n)).join(' · '),
                    style: small,
                  ),
                  onTap: () => _open(context, p),
                ),
            ],
            const SizedBox(height: AmaterasuSpacing.md),
            Text(l10n.placesOnce, style: small),
          ],
        ),
      ),
    );
  }
}
