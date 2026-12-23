// Invito come la tavola Invito (amaterasuAuthV2Enabled): copertina del
// viaggio, "Sei stato invitato", nome in serif e date, il consiglio di
// Hikari, "Unisciti al viaggio" e la nota sullo username. Chi invita, i
// membri e "Solo guardare" non ci sono: la verifica dell'invito non li
// restituisce e i ruoli restano solo OWNER e TRAVELER.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_dates.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_cover_presets.dart';
import 'package:amaterasutrip/core/theme/amaterasu_fonts.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/features/trips/data/repositories/trip_invite_repository.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripInviteV2Content extends StatelessWidget {
  const TripInviteV2Content({
    super.key,
    required this.invite,
    required this.onContinue,
  });

  final ValidatedTripInvite invite;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final start = invite.startDate;
    final end = invite.endDate;
    final dates = [
      if (start != null) AmaterasuDates.day(context, start),
      if (end != null) AmaterasuDates.day(context, end),
    ].join(' – ');
    final cover = invite.coverUrl;
    final fallback = DecoratedBox(
      decoration: BoxDecoration(gradient: AmaterasuCoverPreset.dawn.gradient),
    );
    const muted = TextStyle(
      color: AmaterasuColors.textSecondary,
      fontSize: AmaterasuTextSize.bodySmall,
    );
    return Align(
      alignment: Alignment.topCenter,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AmaterasuSpacing.lg),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AmaterasuLayout.narrowMaxWidth,
          ),
          child: Column(
            key: const Key('trip-invite-v2'),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AmaterasuCardSurface(
                common: true,
                photo: true,
                today: AmaterasuCardLook.common(photo: true),
                child: SizedBox(
                  height: 160,
                  child: cover == null || cover.isEmpty
                      ? fallback
                      : Image.network(
                          cover,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => fallback,
                        ),
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.lg),
              Text(
                l10n.tripInviteInvited,
                textAlign: TextAlign.center,
                style: muted,
              ),
              Text(
                invite.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AmaterasuColors.textPrimary,
                  fontFamily: AmaterasuFonts.title,
                  fontSize: AmaterasuTextSize.display,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (dates.isNotEmpty)
                Text(
                  '$dates · ${invite.destination}',
                  textAlign: TextAlign.center,
                  style: muted,
                ),
              const SizedBox(height: AmaterasuSpacing.lg),
              AmaterasuHikariNote(text: l10n.tripInviteHikari),
              const SizedBox(height: AmaterasuSpacing.lg),
              AmaterasuButton.primary(
                key: const Key('trip-invite-join'),
                label: l10n.tripInviteJoin,
                onPressed: onContinue,
              ),
              const SizedBox(height: AmaterasuSpacing.sm),
              Text(
                l10n.tripInviteOnlyUsername,
                textAlign: TextAlign.center,
                style: muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
