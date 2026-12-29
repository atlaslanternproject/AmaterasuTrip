// Riquadri della fase "Durante" della Home del viaggio (1.98.0): "Oggi",
// "Sul posto" (ora locale ed emergenze da Info paese, ora di casa) e pulsanti
// rapidi (Crea spesa, nota, Converti, Emergenze; tavola TripDurante).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/time_zones/amaterasu_zone_clock.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_create.dart';
import 'package:amaterasutrip/features/trips/notes/providers/trip_notes_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/editor/trip_note_editor.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/tools/country_info/trip_country_info_data.dart';
import 'package:amaterasutrip/features/trips/tools/country_info/trip_country_info_entries.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'trip_home_during_data.dart';
import 'trip_home_local_zone.dart';
import 'trip_home_tile.dart';
import 'trip_home_today_tile.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripHomeDuringTiles extends ConsumerWidget {
  const TripHomeDuringTiles({
    super.key,
    required this.tripId,
    required this.now,
    this.dayText,
  });

  final String tripId;
  final DateTime now;

  /// Nono giro, blocco E: "Giorno 3 di 10" inside the card "Oggi".
  final String? dayText;

  Future<void> _addExpense(BuildContext context, WidgetRef ref) async {
    final api = ref.read(tripStaysBudgetApiProvider(tripId));
    final currency =
        amaterasuDefaultEntryCurrency(context) ?? await api.tripCurrency();
    if (!context.mounted) return;
    await showDialog<bool>(
      context: context,
      // Same look as on the expenses page.
      builder: (dialogContext) => Theme(
        data: Theme.of(dialogContext).copyWith(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AmaterasuColors.accentBudget,
            brightness: Brightness.dark,
          ),
        ),
        child: speseV2CreateDialog(api: api, currency: currency),
      ),
    );
  }

  Future<void> _addNote(BuildContext context, WidgetRef ref) async {
    final store = ref.read(tripNotesStoreProvider);
    final uid = store.currentUid;
    if (uid == null) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final saved = await showTripSectionEditor(
      context,
      TripNoteEditor(tripId: tripId, authorUid: uid, onSave: store.create),
    );
    if (saved) {
      showAmaterasuMessageOn(messenger, l10n.sectionsSaved);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final data = ref.watch(tripHomeDuringProvider(tripId)).asData?.value;
    final code = ref.watch(tripCountryCodeProvider(tripId));
    final country = code == null
        ? null
        : ref.watch(tripCountryInfoBookProvider).asData?.value.countries[code];
    final zone = tripHomeLocalZone(
      ref,
      tripId,
      todayZone: data?.zone,
      code: code,
      country: country,
    );
    final time = zone == null
        ? null
        : AmaterasuZoneClock.localTimeNow(zone, now: now);
    const style = TextStyle(color: AmaterasuColors.textPrimary);
    return Column(
      children: [
        if (data != null || dayText != null)
          TripHomeTodayTile(
            tripId: tripId,
            data: data ?? const TripHomeDuring(),
            now: now,
            dayText: dayText,
          ),
        if (time != null || (country?.emergency.isNotEmpty ?? false))
          TripHomeTile(
            key: const Key('trip-home-place'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.place_rounded
                : Icons.place_outlined),
            title: l10n.tripHomePlaceTitle,
            onTap: () => context.go('/trips/$tripId/more/country-info'),
            children: [
              if (time != null)
                Text(
                  l10n.tripHomeLocalTime(time, zone!),
                  key: const Key('trip-home-local-time'),
                  style: style,
                ),
              if (time != null && amaterasuPhasesV2Enabled)
                Text(
                  l10n.tripHomeAtHome(
                    AmaterasuDates.time(
                      context,
                      '${now.hour.toString().padLeft(2, '0')}:'
                      '${now.minute.toString().padLeft(2, '0')}',
                    ),
                  ),
                  key: const Key('trip-home-home-time'),
                  style: const TextStyle(color: AmaterasuColors.textSecondary),
                ),
              if (country != null && country.emergency.isNotEmpty) ...[
                const SizedBox(height: AmaterasuSpacing.legacy6),
                Text(
                  l10n.countryInfoEmergency,
                  style: const TextStyle(color: AmaterasuColors.textSecondary),
                ),
                Text(
                  tripCountryEmergencyText(l10n, country),
                  key: const Key('trip-home-emergency'),
                  style: style,
                ),
              ],
            ],
          ),
        TripHomeTile(
          key: const Key('trip-home-quick'),
          icon: (amaterasuRoundedIconsEnabled
              ? Icons.bolt_rounded
              : Icons.bolt_outlined),
          title: l10n.tripHomeQuickTitle,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                // Giro 20 (punto 52): adding is not for Solo lettura.
                if (tripHomeCanAdd(ref, tripId)) ...[
                  AmaterasuButton.secondary(
                    key: const Key('trip-home-add-expense'),
                    icon: (amaterasuRoundedIconsEnabled
                        ? Icons.receipt_long_rounded
                        : Icons.receipt_long_outlined),
                    label: l10n.tripHomeAddExpense,
                    onPressed: () => _addExpense(context, ref),
                  ),
                  AmaterasuButton.secondary(
                    key: const Key('trip-home-add-note'),
                    icon: (amaterasuRoundedIconsEnabled
                        ? Icons.sticky_note_2_rounded
                        : Icons.sticky_note_2_outlined),
                    label: l10n.tripHomeAddNote,
                    onPressed: () => _addNote(context, ref),
                  ),
                ],
                if (amaterasuPhasesV2Enabled) ...[
                  AmaterasuButton.secondary(
                    key: const Key('trip-home-convert'),
                    icon: Icons.currency_exchange_rounded,
                    label: l10n.tripHomeConvert,
                    onPressed: () => context.go('/trips/$tripId/more/convert'),
                  ),
                  AmaterasuButton.secondary(
                    key: const Key('trip-home-emergencies'),
                    icon: Icons.emergency_rounded,
                    label: l10n.tripHomeEmergencies,
                    onPressed: () =>
                        context.go('/trips/$tripId/more/country-info'),
                  ),
                ],
              ],
            ),
          ],
        ),
      ],
    );
  }
}
