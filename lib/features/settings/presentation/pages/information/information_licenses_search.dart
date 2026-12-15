// Licenze come la tavola (blocco G): "Cerca una libreria", una card per
// licenza con i nomi e il tipo (MIT, BSD-3-Clause, Apache-2.0, OFL-1.1)
// riconosciuto dal testo; il testo intero si apre al tocco.

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/inputs/amaterasu_text_field.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// The kind of a license from its text, or '' when not recognised.
String licenseKindOf(String text) {
  final t = text.toLowerCase();
  if (t.contains('apache license')) return 'Apache-2.0';
  if (t.contains('permission is hereby granted, free of charge')) return 'MIT';
  if (t.contains('sil open font license')) return 'OFL-1.1';
  if (t.contains('redistribution and use in source and binary forms')) {
    return t.contains('neither the name') ? 'BSD-3-Clause' : 'BSD-2-Clause';
  }
  return '';
}

class InformationLicensesSearch extends StatefulWidget {
  const InformationLicensesSearch({super.key, required this.licenses});

  final List<LicenseEntry> licenses;

  @override
  State<InformationLicensesSearch> createState() =>
      _InformationLicensesSearchState();
}

class _InformationLicensesSearchState extends State<InformationLicensesSearch> {
  String _query = '';
  int? _open;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final q = _query.trim().toLowerCase();
    final shown = [
      for (final (n, l) in widget.licenses.indexed)
        if (q.isEmpty || l.packages.any((p) => p.toLowerCase().contains(q)))
          (n, l),
    ];
    return ListView(
      key: const Key('licenses-search-page'),
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.legacy20,
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.legacy20,
        AmaterasuSpacing.xl,
      ),
      children: [
        AmaterasuTextField(
          key: const Key('licenses-search'),
          hintText: l10n.licensesSearch,
          prefixIcon: Icons.search_rounded,
          onChanged: (v) => setState(() => _query = v),
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        if (shown.isEmpty)
          Text(
            l10n.licensesNone,
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        for (final (n, l) in shown)
          Padding(
            padding: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy10),
            child: AmaterasuSettingsCard(
              key: Key('licenses-item-$n'),
              icon: Icons.description_rounded,
              title: (l.packages.toList()..sort()).join(', '),
              subtitle: licenseKindOf(
                l.paragraphs.map((p) => p.text).join('\n'),
              ),
              isExpanded: _open == n,
              onTap: () => setState(() => _open = _open == n ? null : n),
              children: [
                for (final p in l.paragraphs)
                  Padding(
                    padding: const EdgeInsets.only(
                      bottom: AmaterasuSpacing.legacy10,
                    ),
                    child: Text(
                      p.text,
                      style: const TextStyle(
                        color: AmaterasuColors.textMuted,
                        height: 1.4,
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
