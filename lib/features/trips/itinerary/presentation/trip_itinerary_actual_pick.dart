// "Fatto invece" con un elemento (decisione 5, 1.90.0): ricerca per nome tra
// gli elementi del viaggio già letti (catalogo della Mappa, nessuna lettura
// in più), con la sezione sotto il nome. Restituisce l'elemento scelto.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/core/widgets/inputs/amaterasu_text_field.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_ref.dart';
import 'trip_itinerary_thumb.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

Future<TripItineraryRef?> pickTripItineraryActual(
  BuildContext context,
  List<TripItineraryRef> catalog,
) => showAmaterasuSheet<TripItineraryRef>(
  context,
  builder: (_) => _Pick(catalog: catalog),
);

class _Pick extends StatefulWidget {
  const _Pick({required this.catalog});

  final List<TripItineraryRef> catalog;

  @override
  State<_Pick> createState() => _PickState();
}

class _PickState extends State<_Pick> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final q = _query.trim().toLowerCase();
    final found =
        widget.catalog
            .where((c) => q.isEmpty || c.title.toLowerCase().contains(q))
            .take(30)
            .toList()
          ..sort((a, b) => a.title.compareTo(b.title));
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.md,
        AmaterasuSpacing.md,
      ),
      child: SingleChildScrollView(
        child: Column(
          key: const Key('itinerary-actual-pick'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.itineraryActualLink,
              style: const TextStyle(
                color: AmaterasuColors.textPrimary,
                fontSize: AmaterasuTextSize.legacy18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            AmaterasuTextField(
              key: const Key('itinerary-actual-search'),
              hintText: l10n.itinerarySearchHint,
              prefixIcon: Icons.search_rounded,
              onChanged: (v) => setState(() => _query = v),
            ),
            const SizedBox(height: AmaterasuSpacing.sm),
            if (found.isEmpty)
              Text(
                l10n.itinerarySearchNone,
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
            for (final c in found)
              ListTile(
                key: Key('itinerary-actual-pick-${c.refId}'),
                contentPadding: EdgeInsets.zero,
                leading: TripItineraryThumb(icon: c.section.icon, size: 40),
                title: Text(
                  c.title,
                  style: const TextStyle(color: AmaterasuColors.textPrimary),
                ),
                subtitle: Text(
                  c.section.label(l10n),
                  style: const TextStyle(color: AmaterasuColors.textMuted),
                ),
                onTap: () => Navigator.pop(context, c),
              ),
          ],
        ),
      ),
    );
  }
}
