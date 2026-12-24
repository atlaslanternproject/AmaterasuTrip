// Intestazione della pagina Alloggi: indietro verso Altro, titolo grande e
// "+". Con amaterasuSectionsV2Enabled sotto il titolo c'è la riga di
// riepilogo "4 alloggi · 14 notti coperte" (tavola Alloggi). Con
// amaterasuSpacesV2Enabled "Aggiungi" è scritto su computer. Settimo giro
// (amaterasuModuliAllineatiEnabled): l'intestazione comune delle sezioni.

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_add_button.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_can_gate.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';

class TripHotelsHeader extends StatelessWidget {
  const TripHotelsHeader({
    super.key,
    required this.tripId,
    required this.onAdd,
    this.summary,
  });

  final String tripId;
  final VoidCallback onAdd;
  final String? summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (amaterasuModuliAllineatiEnabled) {
      final line = summary;
      return TripSectionHeader(
        tripId: tripId,
        title: amaterasuPiccoliEnabled
            ? l10n.tripStaysShort
            : l10n.tripHotelsTitle,
        subtitle: line == null
            ? null
            : Text(
                line,
                key: const Key('stays-summary'),
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
        // Giro 11 (G): not for "Solo lettura".
        action: TripCanGate.wrap(
          tripId,
          TripAction.addEdit,
          amaterasuHeaderAdd(
            context,
            keyPrefix: 'stays',
            label: l10n.staysAdd,
            onAdd: onAdd,
          ),
        ),
      );
    }
    final title = Text(
      amaterasuPiccoliEnabled ? l10n.tripStaysShort : l10n.tripHotelsTitle,
      style: const TextStyle(
        color: AmaterasuColors.textPrimary,
        fontSize: AmaterasuTextSize.display,
        fontWeight: FontWeight.w700,
      ),
    );
    final line = summary;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.legacy20,
        AmaterasuSpacing.sm2,
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: () => context.go('/trips/$tripId/more'),
            icon: const Icon(
              Icons.arrow_back_rounded,
              color: AmaterasuColors.textPrimary,
            ),
          ),
          const SizedBox(width: AmaterasuSpacing.xs),
          Expanded(
            child: line == null
                ? title
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      title,
                      Text(
                        line,
                        key: const Key('stays-summary'),
                        style: const TextStyle(
                          color: AmaterasuColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
          ),
          ?amaterasuHeaderAdd(
            context,
            keyPrefix: 'stays',
            label: l10n.staysAdd,
            onAdd: onAdd,
            // Blocco A (16/12): "Aggiungi" scritto su computer e tablet,
            // come le altre sezioni; sul telefono resta il "+" tondo.
            adaptive:
                amaterasuSpacesV2Enabled &&
                !amaterasuAddIsFloating(context, adaptive: true),
          ),
        ],
      ),
    );
  }
}
