// Spese v2, passo 3a e 3b: in cima ai conti "La tua situazione" (Ti devono,
// Devi restituire o Sei in pari, per valuta) e "Conti più corti" (quanti
// rimborsi bastano e quali), con l'interruttore per nasconderli. Solo
// lettura: i rimborsi si segnano qui sotto con "Ho pagato" e "Confermo".
// Blocco H: la scelta di "Conti più corti" resta salvata sul dispositivo,
// per ogni viaggio (si cancella all'uscita con le altre preferenze), e
// Hikari dice quanti rimborsi bastano (tavola SpeseConti).

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_status_pill.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_min_transfers.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_money_formatter.dart';
import 'package:amaterasutrip/features/trips/budget/calculations/budget_user_balances.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class SpeseV2Situation extends StatefulWidget {
  const SpeseV2Situation({
    super.key,
    required this.balances,
    required this.transfers,
    required this.names,
    this.tripId,
  });

  final BudgetUserBalances balances;
  final Map<String, List<BudgetTransfer>> transfers;
  final Map<String, String> names;

  /// When set, the "Conti più corti" choice is remembered for this trip.
  final String? tripId;

  @override
  State<SpeseV2Situation> createState() => _SituationState();
}

class _SituationState extends State<SpeseV2Situation> {
  bool _shortest = true;

  String? get _key =>
      widget.tripId == null ? null : 'spese.shortest.${widget.tripId}';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final key = _key;
    if (key == null) return;
    final saved = (await SharedPreferences.getInstance()).getBool(key);
    if (saved != null && mounted) setState(() => _shortest = saved);
  }

  Future<void> _remember(bool value) async {
    setState(() => _shortest = value);
    final key = _key;
    if (key != null) {
      await (await SharedPreferences.getInstance()).setBool(key, value);
    }
  }

  static int _sum(Map<String, int>? amounts) =>
      (amounts ?? const {}).values.fold(0, (a, b) => a + b);

  static const _title = TextStyle(
    color: AmaterasuColors.textPrimary,
    fontSize: AmaterasuTextSize.section,
    fontWeight: FontWeight.w700,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final b = widget.balances;
    // Solo le valute con qualcosa da dare o ricevere: tutto a 0 = in pari.
    final currencies =
        {...b.incoming.keys, ...b.outgoing.keys}
            .where((c) => _sum(b.incoming[c]) > 0 || _sum(b.outgoing[c]) > 0)
            .toList()
          ..sort();
    final count = widget.transfers.values.fold(0, (a, t) => a + t.length);
    String money(int units, String currency) =>
        BudgetMoneyFormatter.format(units, currency);
    return Column(
      key: const Key('spese-v2-situation'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (count > 0) ...[
          AmaterasuHikariNote(
            text: l10n.speseHikariShortest(count),
            mood: HikariMoods.tip,
          ),
          const SizedBox(height: AmaterasuSpacing.md),
        ],
        Text(l10n.speseSituationTitle, style: _title),
        const SizedBox(height: AmaterasuSpacing.sm),
        Wrap(
          spacing: AmaterasuSpacing.sm,
          runSpacing: AmaterasuSpacing.sm,
          children: [
            // Giro 14 (punto 11): da soli non c'è nessuno con cui essere in pari.
            if (currencies.isEmpty && widget.names.length > 1)
              AmaterasuStatusPill.tone(
                // Giro 20 (punto 47): with others still settling, it is you
                // who are even, not the group.
                label: amaterasuDatiTestiEnabled && count > 0
                    ? l10n.speseEven
                    : amaterasuBugStatiEnabled
                    ? l10n.speseEvenGroupV2
                    : l10n.speseEven,
                tone: AmaterasuStatusTone.success,
              )
            // Giro 20 (punto 47): alone, never an empty "La tua situazione".
            else if (currencies.isEmpty && amaterasuDatiTestiEnabled)
              AmaterasuStatusPill.tone(
                key: const Key('spese-v2-even'),
                label: l10n.speseEven,
                tone: AmaterasuStatusTone.success,
              ),
            for (final c in currencies) ...[
              if (_sum(b.incoming[c]) > 0)
                AmaterasuStatusPill.tone(
                  label: l10n.speseOweYou(money(_sum(b.incoming[c]), c)),
                  tone: AmaterasuStatusTone.success,
                ),
              if (_sum(b.outgoing[c]) > 0)
                AmaterasuStatusPill.tone(
                  label: l10n.speseYouOwe(money(_sum(b.outgoing[c]), c)),
                  tone: AmaterasuStatusTone.warning,
                ),
            ],
          ],
        ),
        const SizedBox(height: AmaterasuSpacing.md),
        SwitchListTile(
          key: const Key('spese-v2-shortest'),
          contentPadding: EdgeInsets.zero,
          value: _shortest,
          onChanged: _remember,
          title: Text(l10n.speseShortest, style: _title),
          subtitle: Text(
            count == 0
                ? l10n.speseShortestNone
                : l10n.speseShortestCount(count),
            style: const TextStyle(color: AmaterasuColors.textSecondary),
          ),
        ),
        if (_shortest && count > 0) ...[
          for (final e in widget.transfers.entries)
            for (final t in e.value)
              Padding(
                padding: const EdgeInsets.only(bottom: AmaterasuSpacing.xs),
                child: Text(
                  '${widget.names[t.fromUid] ?? t.fromUid} → '
                  '${widget.names[t.toUid] ?? t.toUid}: '
                  '${money(t.minorUnits, e.key)}',
                  style: const TextStyle(color: AmaterasuColors.textPrimary),
                ),
              ),
          Text(
            l10n.speseShortestNote,
            style: const TextStyle(
              color: AmaterasuColors.textSecondary,
              fontSize: AmaterasuTextSize.bodySmall,
            ),
          ),
        ],
      ],
    );
  }
}
