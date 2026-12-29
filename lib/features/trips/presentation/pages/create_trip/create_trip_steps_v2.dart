// Nuovo viaggio dell'ottavo giro (blocco A, amaterasuNuovoViaggioEnabled):
// i passi dentro il popup comune al centro con Hikari che esce dal bordo,
// un solo calendario per partenza e ritorno, la destinazione cercata dentro
// il passo (o scritta a mano) e la riga che dice cosa manca.

part of 'create_trip_page.dart';

extension _CreateTripStepsV2 on _CreateTripPageState {
  /// The stepper in the common popup card, centred, with Hikari on top.
  Widget _popupFrame(Widget stepper) {
    final height = MediaQuery.sizeOf(context).height;
    final body = (height - amaterasuPopupHikariSize - 2 * AmaterasuSpacing.xl)
        .clamp(360.0, 640.0);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AmaterasuSpacing.md),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AmaterasuLayout.popupMaxWidth,
          ),
          child: AmaterasuPopupCard(
            keyPrefix: 'create-trip-popup',
            // Nono giro, blocco D: one background only.
            shadow: !amaterasuBordiLancioEnabled,
            mood: HikariMoods.form,
            padding: EdgeInsets.zero,
            // As tall as the step, at most the screen allows.
            content: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: body),
              child: stepper,
            ),
          ),
        ),
      ),
    );
  }

  /// What is missing on [step], under a grey "Avanti".
  String? _missingOf(AppLocalizations l10n, int step) => switch (step) {
    0 when _nameController.text.trim().isEmpty => l10n.createTripMissingName,
    0 when _departureDate == null || _returnDate == null =>
      l10n.createTripMissingDates,
    1 when _selectedDestination == null => l10n.createTripMissingDestination,
    1 when _currency == null => l10n.createTripMissingCurrency,
    _ => null,
  };

  Widget _stepNameDatesV2(AppLocalizations l10n) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // One plain field (no box inside a box).
      TextField(
        key: const Key('create-trip-name'),
        controller: _nameController,
        onChanged: (_) => _set(() {}),
        decoration: InputDecoration(
          labelText: l10n.createTripName,
          hintText: l10n.createTripNameHint,
        ),
      ),
      const SizedBox(height: AmaterasuSpacing.md),
      TripDateRangeField(
        start: _departureDate,
        end: _returnDate,
        onPicked: (start, end) => _set(() {
          _departureDate = start;
          _returnDate = end;
        }),
      ),
    ],
  );

  Widget _placeRow(TripDestination place, String label, VoidCallback onTap) =>
      Row(
        children: [
          const Icon(Icons.place_rounded, color: AmaterasuColors.accentBudget),
          const SizedBox(width: AmaterasuSpacing.sm),
          Expanded(child: Text(place.label, style: _stepTextStyle)),
          TextButton(onPressed: onTap, child: Text(label)),
        ],
      );

  Widget _stepPlacesV2(AppLocalizations l10n) {
    final first = _selectedDestination;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (first == null)
          TripDestinationInline(
            keyPrefix: 'create-trip-place',
            onPicked: _useDestination,
          )
        else ...[
          _placeRow(
            first,
            l10n.createTripChangePlace,
            () => _set(() => _selectedDestination = null),
          ),
          for (final place in _otherPlaces)
            _placeRow(
              place,
              l10n.createTripRemoveCity,
              () => _set(() => _otherPlaces.remove(place)),
            ),
          if (_addingCity)
            TripDestinationInline(
              keyPrefix: 'create-trip-city',
              citiesOnly: amaterasuModuliChiariEnabled,
              onPicked: (place) => _set(() {
                _otherPlaces.add(place);
                _addingCity = false;
              }),
            )
          else
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const Key('create-trip-add-city'),
                onPressed: () => _set(() => _addingCity = true),
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.createTripAddCity),
              ),
            ),
        ],
        const SizedBox(height: AmaterasuSpacing.md),
        TripCurrencySelector(
          label: l10n.createTripCurrency,
          hint: l10n.createTripCurrencyHint,
          currency: _currency,
          symbol: _currencySymbol,
          onTap: _selectCurrency,
        ),
      ],
    );
  }
}
