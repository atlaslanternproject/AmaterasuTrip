// Parte alta di Informazioni come la tavola InfoApp (blocco G): Hikari che
// presenta le novità, "Rivedi le novità" e lo storico delle ultime versioni
// (dal file delle Novità già incluso nell'app, nessuna chiamata).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/changelog/amaterasu_changelog.dart';
import 'package:amaterasutrip/core/changelog/amaterasu_whats_new.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class InformationHistory extends StatefulWidget {
  const InformationHistory({super.key, this.load = AmaterasuChangelog.load});

  /// Reads the changelog; replaced in tests.
  final Future<List<AmaterasuVersionNews>> Function() load;

  @override
  State<InformationHistory> createState() => _InformationHistoryState();
}

class _InformationHistoryState extends State<InformationHistory> {
  late final Future<List<AmaterasuVersionNews>> _news = widget.load();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AmaterasuHikariNote(text: l10n.infoHikari, mood: HikariMoods.whatsNew),
        const SizedBox(height: AmaterasuSpacing.sm),
        Align(
          alignment: Alignment.centerLeft,
          child: AmaterasuButton.tertiary(
            key: const Key('info-replay'),
            label: l10n.infoReplay,
            onPressed: () => AmaterasuWhatsNew.showAll(context),
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        Text(
          l10n.infoHistory,
          style: const TextStyle(
            color: AmaterasuColors.accentGold,
            fontWeight: FontWeight.w700,
          ),
        ),
        FutureBuilder(
          future: _news,
          builder: (context, snap) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final v in (snap.data ?? const []).take(4))
                Padding(
                  key: Key('info-version-${v.version}'),
                  padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: v.date == null
                              ? '${v.version}\n'
                              : '${v.version} · '
                                    '${AmaterasuDates.day(context, v.date!)}\n',
                          style: const TextStyle(
                            color: AmaterasuColors.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        TextSpan(text: v.linesFor(lang).take(2).join('\n')),
                      ],
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AmaterasuColors.textSecondary,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.md),
      ],
    );
  }
}
