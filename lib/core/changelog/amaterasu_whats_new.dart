// "Cosa c'è di nuovo": dopo un aggiornamento mostra UNA volta sola le
// novità della versione installata, nella lingua dell'app. Alla prima
// installazione non mostra nulla (ricorda solo la versione). Contiene
// anche l'elenco di tutte le versioni, a tendina, per le Impostazioni.
// Con la mascotte accesa le presenta Hikari "saluta" e la versione si
// segna come vista solo quando si chiude il pannello.

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_mascot.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'amaterasu_changelog.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';

abstract final class AmaterasuWhatsNew {
  static const seenKey = 'whatsNew.lastSeenVersion';

  /// The news to show for [version], or null (already seen, first run,
  /// or no entry). Remembers [version] now, or only when there is
  /// nothing to show if [remember] is false (then call [markSeen]).
  static Future<AmaterasuVersionNews?> pending(
    String version,
    List<AmaterasuVersionNews> all, {
    bool remember = true,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final seen = prefs.getString(seenKey);
      if (remember || seen == null || seen == version) {
        await prefs.setString(seenKey, version);
      }
      if (seen == null || seen == version) return null;
    } catch (_) {
      return null;
    }
    for (final entry in all) {
      if (entry.version == version) return entry;
    }
    return null;
  }

  /// Remembers [version] as seen.
  static Future<void> markSeen(String version) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(seenKey, version);
    } catch (_) {}
  }

  static Future<void> show(BuildContext context, AmaterasuVersionNews entry) =>
      showAmaterasuSheet<void>(
        context,
        mood: HikariMoods.whatsNew,
        builder: (sheetContext) {
          final l10n = AppLocalizations.of(sheetContext)!;
          final lang = Localizations.localeOf(sheetContext).languageCode;
          return SingleChildScrollView(
            key: const Key('whats-new'),
            padding: const EdgeInsets.fromLTRB(
              AmaterasuSpacing.lg,
              AmaterasuSpacing.sm,
              AmaterasuSpacing.lg,
              AmaterasuSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Blocco B: Hikari sta già in testa alla card del popup.
                if (amaterasuMascotEnabled && !amaterasuLucienPopupsEnabled)
                  const Padding(
                    padding: EdgeInsets.only(bottom: AmaterasuSpacing.sm),
                    child: AmaterasuMascot(
                      key: Key('whats-new-hikari'),
                      mood: HikariMoods.whatsNew,
                      size: 56,
                    ),
                  ),
                Text(
                  l10n.whatsNewTitle(entry.version),
                  style: const TextStyle(
                    color: AmaterasuColors.textCream,
                    fontSize: AmaterasuTextSize.title,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.sm2),
                ..._lines(entry.linesFor(lang)),
                const SizedBox(height: AmaterasuSpacing.legacy20),
                Align(
                  alignment: Alignment.centerRight,
                  child: AmaterasuButton.primary(
                    key: const Key('whats-new-ok'),
                    label: l10n.whatsNewOk,
                    onPressed: () => Navigator.pop(sheetContext),
                  ),
                ),
              ],
            ),
          );
        },
      );

  static List<Widget> _lines(List<String> lines) => [
    for (final line in lines)
      Padding(
        padding: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
        child: Text(
          '• $line',
          style: const TextStyle(color: AmaterasuColors.textPrimary),
        ),
      ),
  ];

  /// Every past version, newest first, each in a fold with date and news.
  static Future<void> showAll(BuildContext context) async {
    final all = await AmaterasuChangelog.load();
    if (!context.mounted) return;
    await showAmaterasuSheet<void>(
      context,
      mood: HikariMoods.whatsNew,
      builder: (sheetContext) {
        final l10n = AppLocalizations.of(sheetContext)!;
        final lang = Localizations.localeOf(sheetContext).languageCode;
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.8,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: ListView(
              key: const Key('versions-list'),
              shrinkWrap: true,
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.md,
                AmaterasuSpacing.sm,
                AmaterasuSpacing.md,
                AmaterasuSpacing.lg,
              ),
              children: [
                Text(
                  l10n.versionsTitle,
                  style: const TextStyle(
                    color: AmaterasuColors.textCream,
                    fontSize: AmaterasuTextSize.legacy18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                for (final (index, entry) in all.indexed)
                  ExpansionTile(
                    key: Key('version-${entry.version}'),
                    initiallyExpanded: index == 0,
                    title: Text(entry.version),
                    subtitle: entry.date == null
                        ? null
                        : Text(AmaterasuDates.day(sheetContext, entry.date!)),
                    childrenPadding: const EdgeInsets.fromLTRB(
                      AmaterasuSpacing.md,
                      0,
                      AmaterasuSpacing.md,
                      AmaterasuSpacing.sm,
                    ),
                    expandedCrossAxisAlignment: CrossAxisAlignment.start,
                    children: _lines(entry.linesFor(lang)),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
