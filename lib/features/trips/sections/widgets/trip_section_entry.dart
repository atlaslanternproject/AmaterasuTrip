// Come appare un elemento di una sezione nelle tre viste: icona, titolo,
// sottotitolo, riga evidenziata (date/orari), etichette, righe di
// dettaglio, link, foto Google facoltativa, mappa e contatti.

import 'package:flutter/material.dart';
import 'trip_section_link_names.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

class TripSectionLine {
  const TripSectionLine(
    this.icon,
    this.text, {
    this.key,
    this.formatted = false,
    this.money,
    this.moneyText,
  });

  final IconData icon;
  final String text;
  final Key? key;

  /// Basic formatting of notes: "# " title, "- " list, **bold**.
  final bool formatted;

  /// Amount of the line (minor units, currency) and the line for a
  /// formatted amount: shown in the display currency of Appearance.
  final (int, String)? money;
  final String Function(String amount)? moneyText;
}

class TripSectionEntry {
  const TripSectionEntry({
    required this.id,
    required this.icon,
    required this.title,
    this.subtitle,
    this.highlight,
    this.chips = const [],
    this.lines = const [],
    this.links = const [],
    this.inactive = false,
    this.photoPlaceId,
    this.maps,
    this.phone,
    this.email,
    this.website,
  });

  /// Giro 20 (S63, S76): the short card on the phone, without the lines
  /// and links (they are in the detail).
  TripSectionEntry get short => TripSectionEntry(
    id: id,
    icon: icon,
    title: title,
    subtitle: subtitle,
    highlight: highlight,
    chips: chips,
    inactive: inactive,
    photoPlaceId: photoPlaceId,
    maps: maps,
    phone: phone,
    email: email,
    website: website,
  );

  final String id;
  final IconData icon;
  final String title;

  /// Place or route, under the title.
  final String? subtitle;

  /// Dates and times, in the accent color.
  final String? highlight;
  final List<Widget> chips;
  final List<TripSectionLine> lines;

  /// (label, url) links, opened with the shared links module.
  final List<(String, String)> links;

  /// Cancelled or done: muted and struck through.
  final bool inactive;

  /// Google place with photos (only for sections with a place).
  final String? photoPlaceId;

  /// Google Maps link, when there is a place.
  final Uri? maps;
  final String? phone;
  final String? email;
  final String? website;
}

/// "amazon.it · taccuino-moleskine": the site and the end of the page.
String tripSectionLinkPage(String label, String url) {
  final uri = Uri.tryParse(url.trim());
  final site = label.startsWith('www.') ? label.substring(4) : label;
  final page = uri?.pathSegments.where((p) => p.isNotEmpty).lastOrNull;
  if (page == null) return site;
  final short = page.length > 24 ? '${page.substring(0, 24)}…' : page;
  return '$site · $short';
}

/// Links without repeats (giro 2): the same address once; two addresses
/// with the same label get a number ("www.amazon.it (2)").
List<(String, String)> tripSectionUniqueLinks(
  List<(String, String)> links, {
  String Function(int n)? nth,
}) {
  final seen = <String>{};
  final labels = <String, int>{};
  if (amaterasuLinkChiariEnabled && nth != null) {
    // Decimo giro, punto 3: only the site, clear words when repeated.
    return tripSectionClearLinks([
      for (final (label, url) in links)
        if (seen.add(url.trim())) (label, url),
    ], nth);
  }
  if (amaterasuAncoraVeriEnabled) {
    // Ottavo giro, blocco I: "amazon.it · taccuino-moleskine", not "(2)".
    final unique = [
      for (final (label, url) in links)
        if (seen.add(url.trim())) (label, url),
    ];
    final count = <String, int>{};
    for (final (label, _) in unique) {
      count[label] = (count[label] ?? 0) + 1;
    }
    return [
      for (final (label, url) in unique)
        (count[label]! > 1 ? tripSectionLinkPage(label, url) : label, url),
    ];
  }
  return [
    for (final (label, url) in links)
      if (seen.add(url.trim()))
        (
          (labels[label] = (labels[label] ?? 0) + 1) == 1
              ? label
              : '$label (${labels[label]})',
          url,
        ),
  ];
}
