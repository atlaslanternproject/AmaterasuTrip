// Vista "Linea" dei Trasporti (blocco D, tavola Trasporti): le tratte con
// lo stesso codice di prenotazione stanno in una card sola, con data,
// "da → a", codice e scali; ogni tratta è una riga con partenza e ora,
// vettore, numero e durata (solo se i fusi sono noti), arrivo e posti.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_journeys.dart';
import 'package:amaterasutrip/features/trips/transports/models/trip_transport_timeline.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';

class TripTransportLineView extends StatelessWidget {
  const TripTransportLineView({
    super.key,
    required this.items,
    required this.onOpen,
    this.header = const [],
  });

  final List<TripTransport> items;
  final ValueChanged<TripTransport> onOpen;
  final List<Widget> header;

  @override
  Widget build(BuildContext context) {
    final groups = tripTransportLineGroups(items);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.listMaxWidth,
        ),
        child: ListView(
          key: const Key('transport-line'),
          padding: const EdgeInsets.all(AmaterasuSpacing.md),
          children: [
            ...header,
            for (final g in groups) ...[
              _Group(
                legs: g,
                onOpen: onOpen,
                part: tripTransportJourneyPart(groups, g),
              ),
              const SizedBox(height: AmaterasuSpacing.sm2),
            ],
          ],
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.legs, required this.onOpen, this.part});

  final List<TripTransport> legs;

  /// 0 = outbound, 1 = return (two journeys with the same code), else null.
  final int? part;
  final ValueChanged<TripTransport> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final first = legs.first;
    final last = legs.last;
    final day = amaterasuFormattatoriEnabled
        ? AmaterasuDates.day(context, first.departureDate)
        : MaterialLocalizations.of(
            context,
          ).formatMediumDate(first.departureDate);
    final title = switch (part) {
      0 => '${l10n.transportLineOutbound} · $day',
      1 => '${l10n.transportLineReturn} · $day',
      _ => day,
    };
    final code = first.bookingCode?.trim();
    final meta = [
      if (code != null && code.isNotEmpty) l10n.transportLineCode(code),
      if (legs.length > 1)
        l10n.transportLineStops(legs.length - 1, legs.first.to.name ?? ''),
    ].join(' · ');
    const secondary = TextStyle(color: AmaterasuColors.textSecondary);
    return AmaterasuCardSurface(
      today: AmaterasuCardLook.common(),
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: secondary)),
              Text(
                TripSectionLabels.status(first.status, l10n),
                style: TextStyle(
                  color: TripSectionLabels.statusColor(first.status),
                  fontSize: AmaterasuTextSize.label,
                ),
              ),
            ],
          ),
          Text(
            '${first.from.name ?? '—'} → ${last.to.name ?? '—'}',
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.section,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (meta.isNotEmpty) Text(meta, style: secondary),
          const SizedBox(height: AmaterasuSpacing.sm),
          for (final leg in legs) _Leg(leg: leg, onOpen: onOpen),
        ],
      ),
    );
  }
}

class _Leg extends StatelessWidget {
  const _Leg({required this.leg, required this.onOpen});

  final TripTransport leg;
  final ValueChanged<TripTransport> onOpen;

  String? _duration() {
    if (leg.departureOffset == null || leg.arrivalOffset == null) return null;
    final m = TripTransportTimeline.durationMinutes(leg);
    if (m == null || m <= 0) return null;
    return '${m ~/ 60}h ${(m % 60).toString().padLeft(2, '0')}m';
  }

  @override
  Widget build(BuildContext context) {
    final service = [
      [leg.carrier, leg.number].whereType<String>().join(' '),
      ?_duration(),
    ].where((s) => s.isNotEmpty).join(' · ');
    const strong = TextStyle(
      color: AmaterasuColors.textPrimary,
      fontWeight: FontWeight.w600,
    );
    const small = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.label,
    );
    return InkWell(
      key: Key('transport-line-${leg.id}'),
      onTap: () => onOpen(leg),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.sm),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(leg.from.name ?? '—', style: strong),
                  if (leg.departureTime != null)
                    Text(leg.departureTime!, style: small),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(service, style: small, textAlign: TextAlign.center),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(leg.to.name ?? '—', style: strong),
                  if (leg.seats != null) Text(leg.seats!, style: small),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
