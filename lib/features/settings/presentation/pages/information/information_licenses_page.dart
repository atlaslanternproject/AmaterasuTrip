// Licenze dei pacchetti usati dall'app.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'information_licenses_search.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class InformationLicensesPage extends StatefulWidget {
  const InformationLicensesPage({super.key});

  @override
  State<InformationLicensesPage> createState() =>
      _InformationLicensesPageState();
}

class _InformationLicensesPageState extends State<InformationLicensesPage> {
  final List<LicenseEntry> _licenses = [];
  bool _loading = true;

  static const Color _backgroundColor = AmaterasuColors.surfaceDeep;
  static const Color _sectionColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;

  @override
  void initState() {
    super.initState();
    _loadLicenses();
  }

  Future<void> _loadLicenses() async {
    final licenses = <LicenseEntry>[];

    await for (final license in LicenseRegistry.licenses) {
      licenses.add(license);
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _licenses
        ..clear()
        ..addAll(licenses);

      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        elevation: 0,
        title: Text(
          l10n.informationOpenSourceLicenses,
          style: const TextStyle(
            color: _titleColor,
            fontSize: AmaterasuTextSize.display,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: _loading
          ? const Center(child: AmaterasuLoader())
          : amaterasuSettingsV2Enabled
          ? InformationLicensesSearch(licenses: _licenses)
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.sm2,
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.xl,
              ),
              itemCount: _licenses.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: AmaterasuSpacing.legacy10),
              itemBuilder: (context, index) {
                final license = _licenses[index];
                final packages = license.packages.toList()..sort();

                return Container(
                  decoration: BoxDecoration(
                    color: _sectionColor,
                    borderRadius: BorderRadius.circular(AmaterasuRadius.sm2),
                    border: Border.all(color: _borderColor, width: 1),
                  ),
                  padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            (amaterasuRoundedIconsEnabled
                                ? Icons.description_rounded
                                : Icons.description_outlined),
                            color: _accentColor,
                            size: 20,
                          ),
                          const SizedBox(width: AmaterasuSpacing.legacy10),
                          Expanded(
                            child: Text(
                              packages.join(', '),
                              style: const TextStyle(
                                color: _titleColor,
                                fontSize: AmaterasuTextSize.legacy15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AmaterasuSpacing.sm2),
                      ...license.paragraphs.map(
                        (paragraph) => Padding(
                          padding: const EdgeInsets.only(
                            bottom: AmaterasuSpacing.legacy10,
                          ),
                          child: Text(
                            paragraph.text,
                            style: const TextStyle(
                              color: _subtitleColor,
                              fontSize: AmaterasuTextSize.label,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
