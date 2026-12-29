// Pagina "Aspetto" delle Impostazioni globali sul modello della pagina
// Privacy (COERENZA F): frase introduttiva e card espandibili con icona,
// titolo e scelta attuale (Testo, Unità, Data e ora, Valute). Ogni scelta
// si salva subito (dispositivo e profilo); gli importi non cambiano mai.
// Sesto giro, blocco D: Tema in cima e niente Testo (sta in Accessibilità).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'appearance_currency_row.dart';
import 'appearance_hikari_tips.dart';
import 'appearance_preview.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';

part 'appearance_page_cards.dart';

class AppearancePage extends ConsumerStatefulWidget {
  const AppearancePage({super.key});

  @override
  ConsumerState<AppearancePage> createState() => _AppearancePageState();
}

class _AppearancePageState extends ConsumerState<AppearancePage> {
  final _open = <String>{};

  /// Blocco G: scelte in prova, salvate solo con Conferma.
  AmaterasuAppearance? _draft;

  Future<void> _set(AmaterasuAppearance value) async {
    if (amaterasuSettingsV2Enabled) return setState(() => _draft = value);
    await _save(value);
  }

  Future<void> _save(AmaterasuAppearance value) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context)!.appearanceSaveFailed;
    final ok = await ref
        .read(amaterasuAppearanceProvider.notifier)
        .update(value);
    if (!ok) showAmaterasuMessageOn(messenger, failed);
  }

  Widget _card(
    String id,
    IconData icon,
    String title,
    String subtitle,
    List<Widget> children,
  ) => Padding(
    padding: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy10),
    child: AmaterasuSettingsCard(
      key: Key('appearance-card-$id'),
      icon: icon,
      title: title,
      subtitle: subtitle,
      isExpanded: _open.contains(id),
      onTap: () =>
          setState(() => _open.contains(id) ? _open.remove(id) : _open.add(id)),
      children: children,
    ),
  );

  bool get _fixed => amaterasuSettingsV2Enabled && amaterasuPuntiMinoriEnabled;

  void _cancel() => setState(() => _draft = null);

  Future<void> _confirm(AmaterasuAppearance a) async {
    await _save(a);
    if (mounted) setState(() => _draft = null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final saved = ref.watch(amaterasuAppearanceProvider);
    final a = _draft ?? saved;
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      // Giro 20 (S116): Annulla / Conferma always in view, above the bar.
      bottomNavigationBar: !_fixed
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AmaterasuSpacing.md),
                child: AppearanceActions(
                  changed: _draft != null,
                  onCancel: _cancel,
                  onConfirm: () => _confirm(a),
                ),
              ),
            ),
      appBar: AppBar(
        backgroundColor: AmaterasuColors.page,
        elevation: 0,
        title: Text(
          l10n.settingsAppearance,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontSize: AmaterasuTextSize.display,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        key: const Key('appearance-page'),
        padding: const EdgeInsets.fromLTRB(
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.sm2,
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.xl,
        ),
        children: [
          Text(
            l10n.appearanceIntro,
            style: const TextStyle(
              color: AmaterasuColors.textMuted,
              fontSize: AmaterasuTextSize.body,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          if (amaterasuImpostazioniTavoleEnabled)
            _card(
              'theme',
              Icons.dark_mode_rounded,
              l10n.appearanceTheme,
              l10n.appearanceThemeDark,
              [_themeChoices(l10n)],
            )
          else
            _card(
              'text',
              Icons.format_size_rounded,
              l10n.appearanceTextSize,
              '${a.textScale}%',
              [_textChoices(l10n, a)],
            ),
          _card(
            'units',
            Icons.straighten_rounded,
            l10n.appearanceUnits,
            _unitLabel(l10n, a.units),
            [_unitChoices(l10n, a)],
          ),
          _card(
            'datetime',
            Icons.schedule_rounded,
            l10n.appearanceDateTime,
            '${_dateLabel(l10n, a.dateFormat)} · '
                '${_timeLabel(l10n, a.timeFormat)}',
            _dateTimeChoices(l10n, a),
          ),
          _card(
            'currencies',
            Icons.currency_exchange_rounded,
            l10n.appearanceCurrencies,
            _currencySummary(l10n, a),
            _currencyRows(l10n, a),
          ),
          if (amaterasuMascotEnabled)
            _card(
              'hikari',
              (amaterasuRoundedIconsEnabled
                  ? Icons.tips_and_updates_rounded
                  : Icons.tips_and_updates_outlined),
              l10n.appearanceHikariTips,
              l10n.appearanceHikariTipsSummary,
              const [AppearanceHikariTips()],
            ),
          if (amaterasuSettingsV2Enabled)
            AppearancePreview(
              draft: a,
              changed: _draft != null,
              onCancel: _cancel,
              onConfirm: () => _confirm(a),
              withButtons: !_fixed,
            ),
        ],
      ),
    );
  }
}
