// Lancio 2.0.0: le righe della card di prima nella scheda nuova di un
// alloggio (piattaforma e codice, costo previsto, servizi, indicazioni,
// arrivo, porta, Wi-Fi, accesso, tassa, ospiti): stessi testi e icone di
// TripStayCardDetails, perché la card corta non le mostra più.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/format/amaterasu_format.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_entry.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stay_extras_lines.dart';
import 'trip_stay_labels.dart';

List<TripSectionLine> tripStayInfoLines(
  TripStay stay,
  AppLocalizations l10n,
  List<String> guestNames,
) {
  final booking = [
    ?TripStayLabels.bookedVia(stay, l10n),
    if (stay.confirmationCode case final code?)
      l10n.staysConfirmationCode(code),
  ].join(' · ');
  final cost = stay.estimatedCostMinorUnits;
  final currency = stay.estimatedCostCurrency;
  final amenities = stay.amenities
      .map((a) => TripStayLabels.amenity(a, l10n))
      .join(' · ');
  return [
    if (booking.isNotEmpty)
      TripSectionLine(Icons.confirmation_number_rounded, booking),
    if (cost != null && currency != null)
      TripSectionLine(
        Icons.payments_rounded,
        l10n.staysCostEstimated(BudgetMoneyFormatter.format(cost, currency)),
        key: const Key('stay-cost-line'),
        // In the display currency of Appearance (Extra E7).
        money: (cost, currency),
        moneyText: l10n.staysCostEstimated,
      ),
    if (amenities.isNotEmpty)
      TripSectionLine(
        Icons.room_service_rounded,
        l10n.staysAmenities(amenities),
        key: const Key('stay-amenities-line'),
      ),
    if (stay.directions case final directions?)
      TripSectionLine(
        Icons.directions_rounded,
        '${l10n.staysDirections}: $directions',
        key: const Key('stay-directions-line'),
      ),
    for (final (icon, text, key) in tripStayExtrasLines(stay, l10n))
      TripSectionLine(icon, text, key: key),
    if (guestNames.isNotEmpty)
      TripSectionLine(
        Icons.people_rounded,
        l10n.staysGuests(amaterasuNomiViaggiatori(guestNames).join(', ')),
        key: const Key('stay-guests-line'),
      ),
  ];
}
