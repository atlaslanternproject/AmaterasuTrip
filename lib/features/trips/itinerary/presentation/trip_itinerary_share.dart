// "Condividi il programma del giorno" come testo (WhatsApp e simili) con
// share_plus, già nel progetto: data, giornate libere, poi le voci con lo
// stesso numero e lo stesso titolo dell'elenco (1.90.0), ora, luogo, link di
// Google Maps e "fatto invece". Nei test si sostituisce [tripItineraryShare].

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:share_plus/share_plus.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_itinerary_item.dart';
import 'trip_itinerary_day_content.dart';
import 'trip_itinerary_tile.dart';

Future<ShareResultStatus> _realShareStatus(String text) async =>
    (await SharePlus.instance.share(ShareParams(text: text))).status;
Future<void> _realShare(String text) => _realShareStatus(text);

/// Sends the text; replaced in tests.
Future<void> Function(String text) tripItineraryShare = _realShare;

String tripItineraryDayText(
  BuildContext context,
  DateTime day,
  List<TripItineraryItem> items,
) {
  final l10n = AppLocalizations.of(context)!;
  final lines = [l10n.itineraryShareHeader(AmaterasuDates.day(context, day))];
  for (final f in items.where((i) => i.kind == TripItineraryKind.freeDay)) {
    lines.add('• ${f.title}');
  }
  for (final (n, i) in tripItineraryNumbered(items).indexed) {
    final time = i.time == null
        ? ''
        : '${AmaterasuDates.time(context, i.time!)} ';
    final place = i.place;
    final maps = place == null
        ? null
        : AmaterasuWebLink.googleMaps(
            name: place.name,
            latitude: place.latitude,
            longitude: place.longitude,
          );
    lines.add(
      [
        '${n + 1}. $time${tripItineraryTitle(l10n, i)}',
        if (place != null && place.name != i.title) place.name,
        ?maps?.toString(),
        if (i.actual != null) l10n.itineraryActual(i.actual!),
      ].join(' — '),
    );
  }
  return lines.join('\n');
}

Future<void> tripItineraryShareDay(
  BuildContext context,
  DateTime day,
  List<TripItineraryItem> items,
) async {
  final text = tripItineraryDayText(context, day, items);
  if (!amaterasuPulsantiVeriEnabled) return tripItineraryShare(text);
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  // Giro 20 (punto 26): a browser that cannot share gets the text copied,
  // and says so.
  ShareResultStatus? status;
  try {
    status = await tripItineraryShareStatus(text);
  } catch (_) {
    status = ShareResultStatus.unavailable;
  }
  if (status != ShareResultStatus.unavailable) return;
  try {
    await Clipboard.setData(ClipboardData(text: text));
    showAmaterasuMessageOn(messenger, l10n.itineraryShareCopied);
  } catch (_) {
    showAmaterasuMessageOn(messenger, l10n.itineraryShareFailed);
  }
}

/// Shares and tells how it went; replaced in tests (a replaced
/// [tripItineraryShare] counts as shared).
Future<ShareResultStatus> Function(String text) tripItineraryShareStatus =
    (text) async {
      if (!identical(tripItineraryShare, _realShare)) {
        await tripItineraryShare(text);
        return ShareResultStatus.success;
      }
      return _realShareStatus(text);
    };
