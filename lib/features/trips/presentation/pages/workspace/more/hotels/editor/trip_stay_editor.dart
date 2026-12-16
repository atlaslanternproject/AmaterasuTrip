// Editor di un soggiorno (creazione e modifica) in un dialogo largo al
// massimo 640 punti (aperto da showTripStayEditor): sezioni luogo, tipo,
// contatti, date, stato, prenotazione, costo e cancellazione, servizi,
// ospiti e note; al salvataggio mostra i problemi trovati con messaggi chiari.

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/inputs/amaterasu_fold_section.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/services/destination_places_service.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_validator.dart';
import 'package:amaterasutrip/core/places/amaterasu_place_info.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_stay_arrival_section.dart';
import 'trip_stay_booking_section.dart';
import 'trip_stay_contacts_section.dart';
import 'trip_stay_cost_section.dart';
import 'trip_stay_dates_section.dart';
import 'trip_stay_draft.dart';
import 'trip_stay_guests_notes_sections.dart';
import 'trip_stay_place_section.dart';
import 'trip_stay_problem_text.dart';
import 'trip_stay_services_section.dart';
import 'trip_stay_status_section.dart';
import 'trip_stay_type_section.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class TripStayEditor extends StatefulWidget {
  const TripStayEditor({
    super.key,
    required this.tripId,
    required this.authorUid,
    required this.memberNames,
    required this.places,
    required this.placeInfo,
    required this.onSave,
    this.initial,
    this.defaultCurrency = 'EUR',
  });

  final String tripId;
  final String authorUid;
  final Map<String, String> memberNames;
  final DestinationPlacesService places;
  final AmaterasuPlaceInfoService placeInfo;
  final Future<void> Function(TripStay stay) onSave;
  final TripStay? initial;

  /// Starting currency of the expected cost (the trip currency).
  final String defaultCurrency;

  @override
  State<TripStayEditor> createState() => _TripStayEditorState();
}

class _TripStayEditorState extends State<TripStayEditor> {
  late final _draft = TripStayDraft(
    initial: widget.initial,
    today: DateTime.now(),
    defaultCurrency: widget.defaultCurrency,
  );
  List<String> _messages = const [];
  bool _saving = false;

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  void _changed() => setState(() {});

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    final stay = _draft.toStay(
      tripId: widget.tripId,
      authorUid: widget.authorUid,
    );
    final problems = TripStayValidator.problems(stay);
    if (problems.isNotEmpty) {
      setState(
        () => _messages = problems
            .map((p) => tripStayProblemText(p, l10n))
            .toSet()
            .toList(),
      );
      return;
    }
    setState(() {
      _saving = true;
      _messages = const [];
    });
    try {
      await widget.onSave(stay);
      if (mounted) Navigator.pop(context, true);
    } catch (_) {
      if (mounted) setState(() => _messages = [l10n.staysSaveError]);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  /// New stay (Giro 5, 1.89.0): place, type, dates and status first, the
  /// rest under "Aggiungi dettagli"; editing: the same order as before.
  List<Widget> _sections(BuildContext context) {
    final place = TripStayPlaceSection(
      draft: _draft,
      places: widget.places,
      placeInfo: widget.placeInfo,
      onChanged: _changed,
    );
    final type = TripStayTypeSection(draft: _draft, onChanged: _changed);
    final contacts = TripStayContactsSection(
      draft: _draft,
      onChanged: _changed,
    );
    final dates = TripStayDatesSection(draft: _draft, onChanged: _changed);
    final status = TripStayStatusSection(draft: _draft, onChanged: _changed);
    final rest = [
      TripStayBookingSection(draft: _draft, onChanged: _changed),
      TripStayCostSection(draft: _draft, onChanged: _changed),
      TripStayServicesSection(draft: _draft, onChanged: _changed),
      TripStayArrivalSection(draft: _draft, onChanged: _changed),
      TripStayGuestsSection(
        draft: _draft,
        memberNames: widget.memberNames,
        onChanged: _changed,
      ),
      TripStayNotesSection(draft: _draft),
    ];
    if (!_draft.isNew) return [place, type, contacts, dates, status, ...rest];
    return [
      place,
      type,
      dates,
      status,
      AmaterasuFoldSection(
        key: const Key('stay-details'),
        title: AppLocalizations.of(context)!.sectionsAddDetails,
        icon: Icons.add_circle_outline_rounded,
        initiallyOpen: false,
        // A problem in a detail: open so that it can be seen.
        forceOpen: _messages.isNotEmpty,
        children: [contacts, ...rest],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.legacy20,
            AmaterasuSpacing.legacy18,
            AmaterasuSpacing.legacy20,
            AmaterasuSpacing.sm,
          ),
          child: Text(
            _draft.isNew ? l10n.staysEditorNewTitle : l10n.staysEditorEditTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.md,
            ),
            child: Column(children: _sections(context)),
          ),
        ),
        for (final message in _messages)
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AmaterasuSpacing.legacy20,
              AmaterasuSpacing.xs,
              AmaterasuSpacing.legacy20,
              0,
            ),
            child: Text(
              message,
              key: const Key('stay-editor-error'),
              style: const TextStyle(
                color: AmaterasuColors.accentErrorSoft,
                fontSize: AmaterasuTextSize.bodySmall,
              ),
            ),
          ),
        if (_saving) const AmaterasuLoader(),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.sm2,
            AmaterasuSpacing.sm,
            AmaterasuSpacing.sm2,
            AmaterasuSpacing.sm2,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AmaterasuButton.tertiary(
                label: l10n.staysCancel,
                onPressed: _saving ? null : () => Navigator.pop(context, false),
              ),
              const SizedBox(width: AmaterasuSpacing.sm),
              AmaterasuButton.primary(
                key: const Key('stay-save'),
                label: l10n.staysSave,
                onPressed: _saving ? null : _save,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
