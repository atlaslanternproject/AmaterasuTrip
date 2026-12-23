// Esporta unico (quinto giro, scelta 4): "Aggiungi al calendario" non è più
// una voce a parte in Altro; dal blocco Calendario di Esporta questo
// pulsante apre la stessa pagina (eventi per categoria), niente si perde.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripExportCalendarLink extends StatelessWidget {
  const TripExportCalendarLink({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context) {
    if (!amaterasuEsportaUnicoEnabled || !amaterasuToolsV2Enabled) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: AmaterasuSpacing.sm2),
      child: AmaterasuButton.secondary(
        key: const Key('export-open-calendar'),
        icon: Icons.event_available_rounded,
        label: AppLocalizations.of(context)!.tripMoreCalendar,
        onPressed: () => context.go('/trips/$tripId/more/calendar'),
      ),
    );
  }
}
