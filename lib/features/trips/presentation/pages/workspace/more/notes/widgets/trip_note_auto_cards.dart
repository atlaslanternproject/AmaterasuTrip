// Note automatiche in cima alle Note (blocco D, tavola Note; decisione 18,
// interruttore "Da approvare"): "Indirizzi per il taxi" dagli Alloggi e
// "Numeri di emergenza" dal paese del viaggio. Calcolate dai dati già letti
// (alloggi e file locale di Info paese): nessuna scrittura, nessuna rete.
// Giro 11, K: in Giappone la frase per il taxi in giapponese sopra gli
// indirizzi e le "Frasi utili in giapponese" (testi scritti a mano).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_display_name.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_toast.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_provider.dart';
import 'package:amaterasutrip/features/trips/tools/country_info/trip_country_info_data.dart';
import 'package:amaterasutrip/features/trips/tools/country_info/trip_country_info_entries.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// "Nome: indirizzo" per ogni alloggio attivo con indirizzo, uno per riga.
String tripNoteTaxiText(List<TripStay> stays) => {
  for (final s in stays)
    if (s.isActive && (s.address?.trim().isNotEmpty ?? false))
      '${amaterasuShownName(s.name)}: ${s.address!.trim()}',
}.join('\n');

class TripNoteAutoCards extends ConsumerWidget {
  const TripNoteAutoCards({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stays = ref.watch(tripStaysProvider(tripId)).asData?.value;
    final code = ref.watch(tripCountryCodeProvider(tripId));
    final book = ref.watch(tripCountryInfoBookProvider).asData?.value;
    final country = code == null ? null : book?.countries[code];
    final japan = amaterasuCoseSaltateEnabled && code == 'JP';
    final addresses = stays == null ? '' : tripNoteTaxiText(stays);
    final taxi = japan && addresses.isNotEmpty
        ? '${l10n.noteAutoTaxiJapanese}\n\n$addresses'
        : addresses;
    final emergency = country == null
        ? ''
        : tripCountryEmergencyText(l10n, country);
    return Column(
      children: [
        if (taxi.isNotEmpty)
          _AutoCard(
            keyName: 'note-auto-taxi',
            title: l10n.noteAutoTaxiTitle,
            body: taxi,
            source: l10n.noteAutoTaxiSource,
          ),
        if (emergency.isNotEmpty)
          _AutoCard(
            keyName: 'note-auto-emergency',
            title: l10n.noteAutoEmergencyTitle,
            body: emergency,
            source: l10n.noteAutoEmergencySource,
          ),
        if (japan)
          _AutoCard(
            keyName: 'note-auto-phrases-jp',
            title: l10n.noteAutoPhrasesJpTitle,
            body: l10n.noteAutoPhrasesJpBody,
            source: l10n.noteAutoPhrasesJpSource,
          ),
      ],
    );
  }
}

class _AutoCard extends StatelessWidget {
  const _AutoCard({
    required this.keyName,
    required this.title,
    required this.body,
    required this.source,
  });

  final String keyName;
  final String title;
  final String body;
  final String source;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AmaterasuCardSurface(
      key: Key(keyName),
      today: AmaterasuCardLook.common(),
      margin: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.section,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                l10n.noteAutoBadge,
                style: const TextStyle(
                  color: AmaterasuColors.accentBudget,
                  fontSize: AmaterasuTextSize.label,
                  fontWeight: FontWeight.w600,
                ),
              ),
              // Quinto giro, blocco I: copy (e.g. the address for the taxi).
              if (amaterasuAccessoResiduiEnabled)
                IconButton(
                  key: Key('$keyName-copy'),
                  tooltip: l10n.placesContactCopy,
                  icon: const Icon(Icons.copy_rounded),
                  color: AmaterasuColors.textSecondary,
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: body));
                    showAmaterasuToast(context, l10n.placesContactCopied);
                  },
                ),
            ],
          ),
          const SizedBox(height: AmaterasuSpacing.xs),
          SelectableText(
            body,
            style: const TextStyle(color: AmaterasuColors.textPrimary),
          ),
          const SizedBox(height: AmaterasuSpacing.xs),
          Text(
            source,
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.label,
            ),
          ),
        ],
      ),
    );
  }
}
