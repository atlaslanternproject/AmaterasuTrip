// Anteprima dal vivo di Aspetto (decisione 8, tavola Aspetto): una card di
// esempio con data, ora, distanza e grandezza del testo scelti, e i
// pulsanti Annulla / Conferma (le scelte valgono solo dopo Conferma).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/itinerary/models/trip_itinerary_logic.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class AppearancePreview extends StatelessWidget {
  const AppearancePreview({
    super.key,
    required this.draft,
    required this.changed,
    required this.onCancel,
    required this.onConfirm,
    this.withButtons = true,
  });

  /// Giro 20 (S116): false when the buttons stay fixed at the bottom.
  final bool withButtons;

  final AmaterasuAppearance draft;
  final bool changed;
  final VoidCallback onCancel, onConfirm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final line = l10n.appearancePreviewLine(
      AmaterasuDates.withFormat(
        context,
        draft.dateFormat,
        DateTime(2027, 4, 14),
      ),
      AmaterasuDates.timeWith(draft.timeFormat, '20:30'),
      amaterasuPiccoli2Enabled
          ? TripItineraryLogic.distanceLabelIn(
              1.2,
              draft.units,
              Localizations.localeOf(context).toLanguageTag(),
            )
          : TripItineraryLogic.distanceLabel(1.2, draft.units),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.appearancePreview,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.sm),
        MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(draft.textScale / 100)),
          child: Container(
            key: const Key('appearance-preview'),
            padding: const EdgeInsets.all(AmaterasuSpacing.md),
            decoration: BoxDecoration(
              color: AmaterasuColors.surfaceRaised,
              borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
              border: Border.all(color: AmaterasuColors.borderWarm),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Ramen Fuunji',
                  style: TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  line,
                  key: const Key('appearance-preview-line'),
                  style: const TextStyle(color: AmaterasuColors.textSecondary),
                ),
              ],
            ),
          ),
        ),
        if (changed)
          Padding(
            padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
            child: Text(
              l10n.appearancePending,
              style: const TextStyle(color: AmaterasuColors.accentGold),
            ),
          ),
        if (withButtons) ...[
          const SizedBox(height: AmaterasuSpacing.md),
          AppearanceActions(
            changed: changed,
            onCancel: onCancel,
            onConfirm: onConfirm,
          ),
        ],
      ],
    );
  }
}

/// Annulla / Conferma of Aspetto (the choices count only after Conferma).
class AppearanceActions extends StatelessWidget {
  const AppearanceActions({
    super.key,
    required this.changed,
    required this.onCancel,
    required this.onConfirm,
  });

  final bool changed;
  final VoidCallback onCancel, onConfirm;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      children: [
        Expanded(
          child: AmaterasuButton.secondary(
            key: const Key('appearance-cancel'),
            label: l10n.appearanceCancel,
            onPressed: changed ? onCancel : null,
          ),
        ),
        const SizedBox(width: AmaterasuSpacing.sm),
        Expanded(
          child: AmaterasuButton.primary(
            key: const Key('appearance-confirm'),
            label: l10n.appearanceConfirm,
            onPressed: changed ? onConfirm : null,
          ),
        ),
      ],
    );
  }
}
