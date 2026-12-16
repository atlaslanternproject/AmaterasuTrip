// Pagina "Conformità e normative" (Extra F): tabella con norma,
// riferimento ufficiale, "Ci riguarda?" e come la rispettiamo, letta dal
// file assets/compliance/compliance.json (it/en). Principi che applichiamo,
// non una certificazione né consulenza legale, con la data di verifica.

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_chip.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'compliance_table.dart';

class CompliancePage extends StatelessWidget {
  const CompliancePage({super.key});

  static const asset = 'assets/compliance/compliance.json';

  static Future<Map<String, dynamic>> _load() async =>
      jsonDecode(await rootBundle.loadString(asset, cache: false))
          as Map<String, dynamic>;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode == 'it'
        ? 'it'
        : 'en';
    String text(Object? map) =>
        map is Map ? (map[lang] ?? map['en'] ?? '').toString() : '';
    String applies(Object? v) => switch (v) {
      'yes' => l10n.supportComplianceYes,
      'no' => l10n.supportComplianceNo,
      _ => l10n.supportCompliancePartial,
    };
    Color color(Object? v) => switch (v) {
      'yes' => AmaterasuColors.success,
      'no' => AmaterasuColors.textMuted,
      _ => AmaterasuColors.accentGold,
    };
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      appBar: AppBar(
        backgroundColor: AmaterasuColors.page,
        elevation: 0,
        title: Text(l10n.supportCompliance),
      ),
      body: FutureBuilder(
        future: _load(),
        builder: (context, snap) {
          final data = snap.data;
          if (data == null) {
            return const Center(child: AmaterasuLoader());
          }
          final rows = (data['rows'] as List).cast<Map<String, dynamic>>();
          final checked = DateTime.tryParse('${data['checkedOn']}');
          return ListView(
            key: const Key('compliance-page'),
            padding: const EdgeInsets.fromLTRB(
              AmaterasuSpacing.legacy20,
              AmaterasuSpacing.xs,
              AmaterasuSpacing.legacy20,
              AmaterasuSpacing.xl,
            ),
            children: [
              Text(
                l10n.supportComplianceDisclaimer(
                  checked == null ? '—' : AmaterasuDates.day(context, checked),
                ),
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
              const SizedBox(height: AmaterasuSpacing.sm2),
              // Terzo giro, blocco B (tavola Conformita): the table first,
              // then the same details with their sources.
              if (amaterasuConformitaV2Enabled) ...[
                AmaterasuGroupLabel(l10n.complianceTitle),
                const AmaterasuCardSurface(
                  common: true,
                  today: AmaterasuCardLook(radius: AmaterasuRadius.lg2),
                  padding: EdgeInsets.symmetric(
                    horizontal: AmaterasuSpacing.md,
                    vertical: AmaterasuSpacing.xs,
                  ),
                  child: ComplianceTable(),
                ),
                AmaterasuGroupLabel(l10n.complianceDetails),
              ],
              for (final row in rows)
                Container(
                  margin: const EdgeInsets.only(
                    bottom: AmaterasuSpacing.legacy10,
                  ),
                  padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
                  decoration: BoxDecoration(
                    color: AmaterasuColors.surface,
                    borderRadius: BorderRadius.circular(AmaterasuRadius.md),
                    border: Border.all(color: AmaterasuColors.borderWarm),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        text(row['norm']),
                        style: const TextStyle(
                          color: AmaterasuColors.textCream,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.legacy6),
                      Text(
                        '${l10n.supportComplianceApplies}: ${applies(row['applies'])}',
                        style: TextStyle(color: color(row['applies'])),
                      ),
                      const SizedBox(height: AmaterasuSpacing.legacy6),
                      Text(
                        text(row['how']),
                        style: const TextStyle(
                          color: AmaterasuColors.textPrimary,
                          fontSize: AmaterasuTextSize.bodySmall,
                        ),
                      ),
                      if ('${row['ref']}'.startsWith('http'))
                        Padding(
                          padding: const EdgeInsets.only(
                            top: AmaterasuSpacing.legacy6,
                          ),
                          child: AmaterasuLinkChip(link: '${row['ref']}'),
                        ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
