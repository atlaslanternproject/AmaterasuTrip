// Riga sotto il risultato di Converti: da dove viene il cambio. Sesto giro,
// blocco F: al posto del nome tecnico "Frankfurter" e della data ISO,
// "Banca centrale europea" (la fonte dei suoi dati) e la data leggibile.

import 'package:flutter/widgets.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/features/trips/budget/data/budget_fx_service.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

String tripConvertSourceText(
  BuildContext context,
  AppLocalizations l10n,
  BudgetFxQuote quote, {
  bool readable = amaterasuAncoraDaFareEnabled,
}) {
  if (!readable || quote.source != 'Frankfurter') {
    return l10n.convertRateSource(quote.source, quote.observedIso);
  }
  return l10n.convertRateEcb(AmaterasuDates.day(context, quote.observedDate));
}
