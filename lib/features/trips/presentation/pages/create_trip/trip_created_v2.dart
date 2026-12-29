// "Viaggio creato" come la tavola ViaggioCreato (amaterasuNewTripStepsEnabled):
// titolo serif, giorni mancanti e i primi passi in card comuni (invita i
// viaggiatori, primo alloggio), poi "Vai al viaggio". "Incolla una
// conferma" arriverà con la sua funzione (oggi non esiste).

part of 'trip_created_page.dart';

/// The title with its last word never alone on a line; giro 20 (D11):
/// "è pronto!" also stays with the end of the name.
String tripCreatedTitleText(AppLocalizations l10n, String name) => l10n
    .tripCreatedTitle(name)
    .replaceFirstMapped(
      RegExp(amaterasuPuntiMinoriEnabled ? r' (\S+) (\S+)$' : r' (\S+)$'),
      (m) => m.groupCount == 2 ? '\u00A0${m[1]}\u00A0${m[2]}' : '\u00A0${m[1]}',
    );

extension _TripCreatedV2 on _TripCreatedPageState {
  Widget _v2(AppLocalizations l10n) {
    final start = widget.startDate;
    final now = DateTime.now();
    final days = start == null
        ? -1
        : DateTime.utc(
            start.year,
            start.month,
            start.day,
          ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
    final subtitle = days < 0
        ? l10n.tripCreatedImportant
        : '${l10n.tripCreatedDaysLeft(days)} ${l10n.tripCreatedImportant}';
    return Scaffold(
      backgroundColor: AmaterasuColors.background,
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AmaterasuSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AmaterasuLayout.pageFormMaxWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: AmaterasuSpacing.xl),
                  Text(
                    // Ottavo giro: the last word never alone on a line.
                    amaterasuNuovoViaggioEnabled
                        ? tripCreatedTitleText(l10n, widget.tripName)
                        : l10n.tripCreatedTitle(widget.tripName),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AmaterasuColors.textPrimary,
                      fontFamily: AmaterasuFonts.title,
                      fontSize: AmaterasuTextSize.display,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AmaterasuSpacing.sm),
                  Text(
                    subtitle,
                    key: const Key('trip-created-days'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AmaterasuColors.textSecondary,
                      fontSize: AmaterasuTextSize.body,
                    ),
                  ),
                  if (amaterasuNuovoViaggioEnabled) ...[
                    const SizedBox(height: AmaterasuSpacing.md),
                    AmaterasuHikariNote(
                      text: l10n.createTripReadyHikari,
                      mood: HikariMoods.celebrate,
                    ),
                  ],
                  const SizedBox(height: AmaterasuSpacing.lg),
                  _firstStep(
                    key: 'trip-created-invite',
                    icon: Icons.group_add_rounded,
                    title: l10n.tripCreatedInviteTravellers,
                    subtitle: l10n.tripCreatedInviteHint,
                    onTap: _shareInvitation,
                  ),
                  _firstStep(
                    key: 'trip-created-stay',
                    icon: Icons.hotel_rounded,
                    title: l10n.tripCreatedFirstStay,
                    subtitle: l10n.tripCreatedFirstStayHint,
                    onTap: () => context.go(
                      amaterasuAddRoute('/trips/${widget.tripId}/more/hotels'),
                    ),
                  ),
                  if (amaterasuSectionsV2Enabled)
                    _firstStep(
                      key: 'trip-created-paste',
                      icon: Icons.content_paste_rounded,
                      title: l10n.pasteTitle,
                      subtitle: amaterasuNuovoViaggioEnabled
                          ? l10n.pasteHintShortV2
                          : l10n.pasteHintShort,
                      onTap: () => tripPasteConfirmationFlow(
                        context,
                        ref,
                        widget.tripId,
                      ),
                    ),
                  const SizedBox(height: AmaterasuSpacing.lg),
                  AmaterasuButton.primary(
                    key: const Key('trip-created-go'),
                    label: l10n.tripCreatedGoToTrip,
                    onPressed: widget.onEnterTrip,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _firstStep({
    required String key,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return AmaterasuCardSurface(
      key: Key(key),
      common: true,
      today: AmaterasuCardLook.common(),
      margin: const EdgeInsets.only(bottom: AmaterasuSpacing.sm2),
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      onTap: onTap,
      child: Row(
        children: [
          AmaterasuIconBadge(icon: icon, color: AmaterasuColors.accentBudget),
          const SizedBox(width: AmaterasuSpacing.sm2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AmaterasuColors.textPrimary,
                    fontSize: AmaterasuTextSize.body,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AmaterasuColors.textSecondary,
                    fontSize: AmaterasuTextSize.bodySmall,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AmaterasuColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
