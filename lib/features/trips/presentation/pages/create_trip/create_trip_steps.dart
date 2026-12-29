// Nuovo viaggio a 4 passi (decisione 3, amaterasuNewTripStepsEnabled):
// la pagina con AmaterasuStepper, centrata e larga al massimo 520, in una
// card comune da tablet in su; passi 1 (nome e date) e 2 (destinazione).
// I passi 3 e 4 stanno in create_trip_steps_more.dart.

part of 'create_trip_page.dart';

extension _CreateTripSteps on _CreateTripPageState {
  Widget _stepsPage(AppLocalizations l10n) {
    final wide = MediaQuery.sizeOf(context).width >= AmaterasuLayout.tabletFrom;
    final hasName = _nameController.text.trim().isNotEmpty;
    final hasDates = _departureDate != null && _returnDate != null;
    final stepper = AmaterasuStepper(
      keyPrefix: 'create-trip',
      title: l10n.createTripTitle,
      titleStyle: const TextStyle(
        color: AmaterasuColors.textPrimary,
        fontFamily: AmaterasuFonts.title,
        fontSize: AmaterasuTextSize.title,
        fontWeight: FontWeight.w700,
      ),
      stepLabels: [
        l10n.createTripStepNameDates,
        l10n.createTripStepDestination,
        l10n.createTripStepCover,
        l10n.createTripStepFolder,
      ],
      saveLabel: l10n.createTripCreateSteps,
      steps: [
        amaterasuNuovoViaggioEnabled
            ? _stepNameDatesV2(l10n)
            : _stepNameDates(l10n),
        amaterasuNuovoViaggioEnabled ? _stepPlacesV2(l10n) : _stepPlaces(l10n),
        _stepCover(l10n),
        _stepFolder(l10n),
      ],
      messages: const [],
      missingOf: amaterasuNuovoViaggioEnabled
          ? (step) => _missingOf(l10n, step)
          : null,
      saving: _creating,
      canAdvance: (step) => switch (step) {
        0 => hasName && hasDates,
        1 => _selectedDestination != null && _currency != null,
        _ => _canCreateTrip,
      },
      onSave: _createFromSteps,
      onCancel: () => context.canPop() ? context.pop() : context.go('/trips'),
    );
    return Scaffold(
      backgroundColor: AmaterasuColors.background,
      body: SafeArea(
        child: amaterasuNuovoViaggioEnabled
            ? _popupFrame(stepper)
            : Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.all(wide ? AmaterasuSpacing.xl : 0),
                  child: wide
                      ? AmaterasuCardSurface(
                          common: true,
                          today: AmaterasuCardLook.common(),
                          child: stepper,
                        )
                      : stepper,
                ),
              ),
      ),
    );
  }

  Future<void> _createFromSteps() async {
    _set(() => _creating = true);
    try {
      await _createTrip();
    } finally {
      if (mounted) _set(() => _creating = false);
    }
  }

  Widget _stepNameDates(AppLocalizations l10n) {
    final start = _departureDate;
    final end = _returnDate;
    final days = start == null || end == null
        ? 0
        : DateTime.utc(end.year, end.month, end.day)
                  .difference(DateTime.utc(start.year, start.month, start.day))
                  .inDays +
              1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TripNameField(
          controller: _nameController,
          label: l10n.createTripName,
          hint: l10n.createTripNameHint,
        ),
        const SizedBox(height: AmaterasuSpacing.md),
        TripDateSelector(
          departureLabel: l10n.createTripDepartureDate,
          returnLabel: l10n.createTripReturnDate,
          departureDate: start,
          returnDate: end,
          onDepartureTap: _selectDepartureDate,
          onReturnTap: _selectReturnDate,
        ),
        if (days > 0) ...[
          const SizedBox(height: AmaterasuSpacing.sm2),
          Text(
            l10n.createTripStepsDuration(days, days - 1),
            key: const Key('create-trip-duration'),
            style: _stepHintStyle,
          ),
        ],
      ],
    );
  }

  Widget _stepPlaces(AppLocalizations l10n) {
    final currency = _currency;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TripDestinationField(
          label: l10n.createTripStepsWhere,
          hint: l10n.createTripDestinationHint,
          destination: _selectedDestination?.label,
          onTap: _selectDestination,
        ),
        for (final place in _otherPlaces)
          Row(
            children: [
              const Icon(
                Icons.place_rounded,
                color: AmaterasuColors.accentBudget,
              ),
              const SizedBox(width: AmaterasuSpacing.sm),
              Expanded(child: Text(place.label, style: _stepTextStyle)),
              IconButton(
                tooltip: l10n.createTripRemoveCity,
                icon: const Icon(Icons.close_rounded),
                color: AmaterasuColors.textSecondary,
                onPressed: () => _set(() => _otherPlaces.remove(place)),
              ),
            ],
          ),
        TextButton.icon(
          key: const Key('create-trip-add-city'),
          onPressed: _selectedDestination == null ? null : _addCity,
          icon: const Icon(Icons.add_rounded),
          label: Text(l10n.createTripAddCity),
        ),
        Text(
          currency == null
              ? l10n.createTripCitiesHint
              : '${l10n.createTripCitiesHint} '
                    '${l10n.createTripLocalCurrency(currency)}',
          style: _stepHintStyle,
        ),
        const SizedBox(height: AmaterasuSpacing.md),
        TripCurrencySelector(
          label: l10n.createTripCurrency,
          hint: l10n.createTripCurrencyHint,
          currency: currency,
          symbol: _currencySymbol,
          onTap: _selectCurrency,
        ),
      ],
    );
  }

  Future<void> _addCity() async {
    final place = await Navigator.of(context).push<TripDestination>(
      MaterialPageRoute(
        builder: (context) =>
            TripDestinationPage(citiesOnly: amaterasuModuliChiariEnabled),
      ),
    );
    if (!mounted || place == null) return;
    _set(() => _otherPlaces.add(place));
  }
}

const TextStyle _stepHintStyle = TextStyle(
  color: AmaterasuColors.textSecondary,
  fontSize: AmaterasuTextSize.bodySmall,
);

const TextStyle _stepTextStyle = TextStyle(
  color: AmaterasuColors.textPrimary,
  fontSize: AmaterasuTextSize.body,
);
