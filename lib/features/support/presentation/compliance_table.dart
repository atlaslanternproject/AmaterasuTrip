// Tabella della Conformità come la tavola (terzo giro, blocco B): norma,
// stato (Sì / In parte / Non serve) e il perché in una riga. Testi in
// lib/l10n, presi da docs/audit/CONFORMITA-LACUNE.md: solo cose vere.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

enum ComplianceStatus { yes, partial, notNeeded }

typedef ComplianceRow = (String norm, ComplianceStatus status, String why);

/// The rows of the table, in the order of the mockup.
List<ComplianceRow> complianceRows(AppLocalizations l) => [
  (l.complianceGdpr, ComplianceStatus.yes, l.complianceGdprWhy),
  (l.complianceRights, ComplianceStatus.yes, l.complianceRightsWhy),
  (l.complianceCookies, ComplianceStatus.partial, l.complianceCookiesWhy),
  (
    l.complianceAccessibility,
    ComplianceStatus.partial,
    l.complianceAccessibilityWhy,
  ),
  (l.compliancePayments, ComplianceStatus.notNeeded, l.compliancePaymentsWhy),
  (l.complianceMinors, ComplianceStatus.partial, l.complianceMinorsWhy),
  (l.complianceTerms, ComplianceStatus.partial, l.complianceTermsWhy),
  (l.complianceFirebase, ComplianceStatus.yes, l.complianceFirebaseWhy),
  (l.complianceMaps, ComplianceStatus.partial, l.complianceMapsWhy),
  (l.complianceDrive, ComplianceStatus.partial, l.complianceDriveWhy),
  (l.complianceOpenData, ComplianceStatus.yes, l.complianceOpenDataWhy),
  (
    l.complianceCfr,
    ComplianceStatus.notNeeded,
    amaterasuFormattatoriEnabled ? l.glossCfrWhy : l.complianceCfrWhy,
  ),
];

class ComplianceTable extends StatelessWidget {
  const ComplianceTable({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final rows = complianceRows(l10n);
    return Column(
      key: const Key('compliance-table'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          if (i > 0)
            const Divider(height: 1, color: AmaterasuColors.borderWarm),
          _Line(row: rows[i], index: i),
        ],
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.row, required this.index});

  final ComplianceRow row;
  final int index;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (norm, status, why) = row;
    final (label, tone) = switch (status) {
      ComplianceStatus.yes => (
        l10n.supportComplianceYes,
        AmaterasuStatusTone.success,
      ),
      ComplianceStatus.partial => (
        l10n.complianceInPart,
        AmaterasuStatusTone.warning,
      ),
      ComplianceStatus.notNeeded => (
        l10n.complianceNotNeeded,
        AmaterasuStatusTone.neutral,
      ),
    };
    return Padding(
      key: Key('compliance-row-$index'),
      padding: const EdgeInsets.symmetric(vertical: AmaterasuSpacing.sm2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  norm,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.xs),
                Text(
                  why,
                  style: const TextStyle(
                    color: AmaterasuColors.textSecondary,
                    fontSize: AmaterasuTextSize.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AmaterasuSpacing.sm2),
          AmaterasuStatusPill.tone(label: label, tone: tone),
        ],
      ),
    );
  }
}
