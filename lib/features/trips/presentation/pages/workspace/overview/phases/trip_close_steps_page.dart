// "Chiudi il viaggio" come la tavola DopoChiusura (amaterasuPhasesV2Enabled):
// Hikari, quattro passi con la spunta ricordata sul dispositivo (conti,
// voti ai posti, cartella dei ricordi, report), poi "Archivia il viaggio"
// (giro 20: conferma e archivia qui, TripCloseArchiveButton).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_close_archive.dart';

class TripCloseStepsPage extends StatefulWidget {
  const TripCloseStepsPage({super.key, required this.trip, required this.now});

  final Trip trip;
  final DateTime now;

  @override
  State<TripCloseStepsPage> createState() => _TripCloseStepsPageState();
}

class _TripCloseStepsPageState extends State<TripCloseStepsPage> {
  static const _steps = ['accounts', 'rate', 'folder', 'report'];
  Set<String> _done = {};

  String get _key => 'amaterasu-trip-close-${widget.trip.id}';

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((prefs) {
      if (mounted) {
        setState(() => _done = (prefs.getStringList(_key) ?? []).toSet());
      }
    });
  }

  Future<void> _toggle(String step) async {
    setState(() => _done.contains(step) ? _done.remove(step) : _done.add(step));
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, _done.toList());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final trip = widget.trip;
    final end = trip.endDate;
    final back = DateTime.utc(
      widget.now.year,
      widget.now.month,
      widget.now.day,
    ).difference(DateTime.utc(end.year, end.month, end.day)).inDays;
    final texts = {
      'accounts': (
        // Giro 20 (D35): always "Conti", also in the closing step.
        amaterasuPuntiMinoriEnabled
            ? l10n.speseContiTitle
            : l10n.tripCloseAccounts,
        l10n.tripCloseAccountsHint,
        'more/expenses',
        Icons.balance_rounded,
      ),
      'rate': (
        l10n.tripCloseRate,
        l10n.tripCloseRateHint,
        'more/restaurants',
        Icons.star_rounded,
      ),
      'folder': (
        l10n.tripCloseFolder,
        l10n.tripCloseFolderHint,
        'settings/drive',
        Icons.folder_rounded,
      ),
      'report': (
        l10n.tripCloseReport,
        l10n.tripCloseReportHint,
        'more/export',
        Icons.picture_as_pdf_rounded,
      ),
    };
    const muted = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.bodySmall,
    );
    return Scaffold(
      backgroundColor: AmaterasuColors.background,
      appBar: AppBar(title: Text(l10n.tripCloseTitle)),
      // Giro 20 (D36): as wide as the other pages, from the same edge.
      body: Align(
        alignment: amaterasuPuntiMinoriEnabled
            ? Alignment.topLeft
            : Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: amaterasuPuntiMinoriEnabled
                ? AmaterasuLayout.listMaxWidth
                : AmaterasuLayout.narrowMaxWidth,
          ),
          child: ListView(
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            children: [
              Text(
                '${trip.name} · ${l10n.tripCloseBackSince(back < 0 ? 0 : back)}',
                style: muted,
              ),
              const SizedBox(height: AmaterasuSpacing.md),
              AmaterasuHikariNote(
                text: l10n.tripCloseHikari,
                mood: HikariMoods.celebrate,
              ),
              const SizedBox(height: AmaterasuSpacing.md),
              Text(
                l10n.tripHomeReadyOf(_done.length, _steps.length),
                key: const Key('trip-close-progress'),
                style: const TextStyle(
                  color: AmaterasuColors.accentAmber,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
              for (final step in _steps)
                AmaterasuCardSurface(
                  key: Key('trip-close-$step'),
                  common: true,
                  today: AmaterasuCardLook.common(),
                  margin: const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AmaterasuSpacing.sm,
                  ),
                  onTap: () =>
                      context.go('/trips/${trip.id}/${texts[step]!.$3}'),
                  child: Row(
                    children: [
                      Checkbox(
                        key: Key('trip-close-$step-done'),
                        value: _done.contains(step),
                        onChanged: (_) => _toggle(step),
                      ),
                      Icon(
                        texts[step]!.$4,
                        color: AmaterasuColors.accentBudget,
                      ),
                      const SizedBox(width: AmaterasuSpacing.sm),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AmaterasuSpacing.sm2,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                texts[step]!.$1,
                                style: const TextStyle(
                                  color: AmaterasuColors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(texts[step]!.$2, style: muted),
                            ],
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: AmaterasuColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: AmaterasuSpacing.sm),
              Text(l10n.tripCloseFooter, style: muted),
              const SizedBox(height: AmaterasuSpacing.md),
              TripCloseArchiveButton(trip: trip),
            ],
          ),
        ),
      ),
    );
  }
}
