// Scheda di un elemento a pagina intera (blocco C): sul telefono la freccia
// › della card apre questa pagina con la stessa TripSectionDetail del
// pannello del computer; si torna indietro con la freccia in alto.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'trip_section_detail.dart';
import 'trip_section_entry.dart';

/// Opens the sheet of [entry] as a page; [actionsOf] gets the page context
/// (to close it before a deletion); [body] replaces the whole sheet.
Future<void> openTripSectionDetail(
  BuildContext context, {
  required String keyPrefix,
  required TripSectionEntry entry,
  Widget? extra,
  List<Widget> Function(BuildContext pageContext)? actionsOf,
  Widget? top,
  Widget Function(BuildContext pageContext)? body,
}) => Navigator.of(context).push<void>(
  MaterialPageRoute(
    builder: (pageContext) => Scaffold(
      key: Key('$keyPrefix-detail-page'),
      backgroundColor: AmaterasuColors.page,
      appBar: AppBar(backgroundColor: AmaterasuColors.page, elevation: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            0,
            AmaterasuSpacing.md,
            AmaterasuSpacing.xl,
          ),
          child:
              body?.call(pageContext) ??
              TripSectionDetail(
                keyPrefix: keyPrefix,
                entry: entry,
                extra: extra,
                top: top,
                actions: actionsOf?.call(pageContext) ?? const [],
              ),
        ),
      ),
    ),
  ),
);
