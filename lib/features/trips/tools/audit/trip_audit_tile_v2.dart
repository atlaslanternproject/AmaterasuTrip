// Voce del registro leggibile (ottavo giro, blocco C): "Yato ha eliminato
// il ristorante «Kamakura»", sotto solo l'ora (la data è nel titolo del
// giorno) e i cambiamenti in frasi. Qui anche l'elenco delle voci, con le
// modifiche dello stesso minuto unite quando l'interruttore è acceso.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_audit_data.dart';
import 'trip_audit_names.dart';
import 'trip_audit_readable.dart';
import 'trip_audit_tile.dart';
import 'trip_audit_v2.dart';

/// The register entries with their day titles.
List<Widget> tripAuditEntryList(
  BuildContext context,
  List<TripAuditEntry> raw,
  Map<String, String?> members,
) {
  final l10n = AppLocalizations.of(context)!;
  final on = amaterasuRegistroLeggibileEnabled;
  final entries = on ? tripAuditMerge(raw) : raw;
  return [
    for (final (n, e) in entries.indexed) ...[
      if (amaterasuToolsV2Enabled && tripAuditNewDay(entries, n))
        TripAuditDayHeader(at: e.at),
      if (on)
        TripAuditTileV2(entry: e, members: members)
      else
        TripAuditTile(entry: e, who: tripAuditName(l10n, members, e.actorUid)),
    ],
  ];
}

class TripAuditTileV2 extends StatelessWidget {
  const TripAuditTileV2({
    super.key,
    required this.entry,
    required this.members,
  });

  final TripAuditEntry entry;
  final Map<String, String?> members;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final at = entry.at;
    String two(int v) => v.toString().padLeft(2, '0');
    final lines = [
      for (final c in entry.changes)
        ?tripAuditChangeLine(
          l10n,
          c,
          nameOf: (uid) => tripAuditName(l10n, members, uid),
          dateOf: (d) => AmaterasuDates.day(context, d),
        ),
    ];
    if (entry.action == 'update' && lines.isEmpty) {
      lines.add(
        entry.changes.isEmpty ? l10n.auditRevertedV2 : l10n.auditOtherDetailsV2,
      );
    }
    final sentence = l10n.auditSentenceV2(
      entry.action,
      tripAuditName(l10n, members, entry.actorUid),
      l10n.auditKindV2(entry.section),
      entry.itemName.isEmpty ? l10n.auditUntitled : entry.itemName,
    );
    const small = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.bodySmall,
    );
    return Container(
      key: Key('audit-entry-${entry.id}'),
      margin: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
      padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
      decoration: BoxDecoration(
        color: AmaterasuColors.surfaceRaised,
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        border: Border.all(color: AmaterasuColors.borderWarm),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            tripAuditSectionIcon(entry.section),
            color: AmaterasuColors.accentBudget,
          ),
          const SizedBox(width: AmaterasuSpacing.sm2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sentence,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (at != null)
                  Text(
                    AmaterasuDates.time(
                      context,
                      '${two(at.hour)}:${two(at.minute)}',
                    ),
                    style: const TextStyle(
                      color: AmaterasuColors.textMuted,
                      fontSize: AmaterasuTextSize.label,
                    ),
                  ),
                for (final (i, line) in lines.indexed)
                  Padding(
                    padding: const EdgeInsets.only(top: AmaterasuSpacing.xs),
                    child: Text(
                      line,
                      key: Key('audit-line-${entry.id}-$i'),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: small,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
