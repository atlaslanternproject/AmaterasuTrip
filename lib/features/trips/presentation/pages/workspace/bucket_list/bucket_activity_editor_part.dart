// Parte di trip_bucket_list_page.dart: editor per creare
// o modificare un'attività (con ricerca luoghi e controllo doppioni).

part of 'trip_bucket_list_page.dart';

extension _BucketActivityEditor on _TripBucketListPageState {
  // AMATERASU_L10N_ERROR_MAPPING_V3

  bool _bucketIsDuplicateError(Object error) {
    if (error is! StateError) return false;

    // Lower case (quinto giro): "Bucket list" and "Bucket List" both match.
    final message = error.message.toString().toLowerCase();

    return message == 'activity id already exists' ||
        message.contains('already exists in this bucket list') ||
        message.contains('same name and city') ||
        message.contains('stesso nome e città') ||
        message.contains('stesso luogo') ||
        message.contains('same google place') ||
        message.contains('già nella bucket list') ||
        message.contains('already in the bucket list') ||
        message.contains('google place id already') ||
        message.contains('già presente nella bucket list');
  }

  String _bucketErrorText(Object error) {
    if (error is! StateError) {
      return _l.bucketUnableToSaveThe;
    }

    final message = error.message.toString();

    if (_bucketIsDuplicateError(error)) {
      return amaterasuFormattatoriEnabled
          ? _l.glossBucketExists
          : _l.bucketThisActivityAlreadyExists;
    }

    switch (message) {
      case 'Authentication required':
        return _l.bucketSignInToSave;
      case 'Creator must be current user':
        return _l.bucketYouDoNotHave;
      case 'Activity not found':
        return amaterasuFormattatoriEnabled
            ? _l.glossBucketGone
            : _l.bucketThisActivityNoLonger;
      case 'Outdated activity update':
        return amaterasuFormattatoriEnabled
            ? _l.glossBucketChanged
            : _l.bucketTheActivityWasChanged;
    }

    if (message.startsWith('Immutable activity field changed:')) {
      return _l.bucketSomeProtectedActivityInformation;
    }

    return _l.bucketUnableToSaveThe;
  }

  Future<void> _openEditor([BucketListItem? existing]) async {
    // AMATERASU_DUPLICATE_OPEN_EXISTING_V2
    BucketListItem? openExistingAfterDialog;
    final name = TextEditingController(text: existing?.name ?? '');
    final city = TextEditingController(text: existing?.city ?? '');
    final country = TextEditingController(text: existing?.country ?? '');
    final duration = TextEditingController(
      text: existing?.durationMinutes?.toString() ?? '',
    );
    final notes = TextEditingController(text: existing?.notes ?? '');
    final customCategory = TextEditingController(
      text: existing?.customCategory ?? '',
    );
    final linkControllers = <TextEditingController>[
      for (final link in existing?.usefulLinks ?? const <String>[])
        TextEditingController(text: link),
    ];
    if (linkControllers.isEmpty) {
      linkControllers.add(TextEditingController());
    }
    final search = TextEditingController();

    var type = (existing?.customCategory?.trim().isNotEmpty ?? false)
        ? BucketItemType.other
        : (existing?.type ?? BucketItemType.attraction);
    var saving = false;
    var searching = false;
    var selecting = false;
    var predictions = <DestinationPrediction>[];
    String? searchError;

    String? placeId = existing?.googlePlaceId;
    String? address = existing?.address;
    double? latitude = existing?.latitude;
    double? longitude = existing?.longitude;

    final language = Localizations.localeOf(context).languageCode;

    try {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, setDialogState) {
            Future<void> findPlaces() async {
              final query = search.text.trim();
              if (query.length < 3 || searching || selecting) return;

              setDialogState(() {
                searching = true;
                searchError = null;
                predictions = [];
              });

              try {
                final result = await _places.search(
                  query,
                  languageCode: language,
                );
                if (!dialogContext.mounted) return;
                setDialogState(() => predictions = result);
              } catch (_) {
                if (!dialogContext.mounted) return;
                setDialogState(() {
                  searchError = _l.bucketSearchUnavailablePleaseRetry;
                });
              } finally {
                if (dialogContext.mounted) {
                  setDialogState(() => searching = false);
                }
              }
            }

            Future<void> selectPlace(DestinationPrediction prediction) async {
              if (selecting || saving) return;
              setDialogState(() {
                selecting = true;
                searchError = null;
              });
              try {
                final result = await _places.getDetails(
                  prediction.placeId,
                  languageCode: language,
                );
                if (!dialogContext.mounted) return;
                setDialogState(() {
                  placeId = result.placeId;
                  address = result.formattedAddress;
                  latitude = result.latitude;
                  longitude = result.longitude;
                  name.text = result.displayName;
                  city.text =
                      result.locality ??
                      result.administrativeArea ??
                      result.displayName;
                  country.text = result.country ?? '';
                  predictions = [];
                  search.text = '';
                });
              } catch (_) {
                if (!dialogContext.mounted) return;
                setDialogState(() {
                  searchError = _l.bucketUnableToLoadThis;
                });
              } finally {
                if (dialogContext.mounted) {
                  setDialogState(() => selecting = false);
                }
              }
            }

            InputDecoration decoration(String label, IconData icon) {
              return InputDecoration(
                labelText: label,
                prefixIcon: Icon(icon),
                border: const OutlineInputBorder(),
              );
            }

            return AmaterasuDialogFrame(
              mood: HikariMoods.form,
              backgroundColor: AmaterasuColors.surfaceSheet,
              elevation: 16,
              insetPadding: const EdgeInsets.symmetric(
                horizontal: AmaterasuSpacing.sm2,
                vertical: AmaterasuSpacing.legacy20,
              ),
              shape: RoundedRectangleBorder(
                side: const BorderSide(
                  color: AmaterasuColors.borderOrange,
                  width: 1.4,
                ),
                borderRadius: BorderRadius.circular(AmaterasuRadius.legacy22),
              ),
              titlePadding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.legacy22,
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.sm,
              ),
              contentPadding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.xs,
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.sm2,
              ),
              actionsPadding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.legacy10,
                0,
                AmaterasuSpacing.legacy10,
                AmaterasuSpacing.legacy10,
              ),
              scrollable: false,
              title: Row(
                children: [
                  const Icon(
                    (amaterasuRoundedIconsEnabled
                        ? Icons.auto_awesome_rounded
                        : Icons.auto_awesome_outlined),
                    color: AmaterasuColors.accentAmber,
                  ),
                  const SizedBox(width: AmaterasuSpacing.sm2),
                  Expanded(
                    child: Text(
                      existing == null
                          ? _l.bucketNewActivity
                          : _l.bucketEditActivity,
                      style: const TextStyle(
                        color: AmaterasuColors.textCream,
                        fontSize: AmaterasuTextSize.legacy21,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              content: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight:
                      (MediaQuery.sizeOf(dialogContext).height -
                              MediaQuery.viewInsetsOf(dialogContext).bottom -
                              180)
                          .clamp(160.0, 620.0),
                ),
                child: SizedBox(
                  width: 560,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _l.bucketFindPlaceHint,
                          style: const TextStyle(
                            color: AmaterasuColors.textPill,
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.md),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: AmaterasuSpacing.sm,
                            bottom: AmaterasuSpacing.sm2,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                (amaterasuRoundedIconsEnabled
                                    ? Icons.travel_explore_rounded
                                    : Icons.travel_explore_outlined),
                                color: AmaterasuColors.accentAmber,
                                size: 19,
                              ),
                              const SizedBox(width: AmaterasuSpacing.legacy9),
                              Text(
                                _l.bucketFindAPlace,
                                style: const TextStyle(
                                  color: AmaterasuColors.textCream,
                                  fontSize: AmaterasuTextSize.legacy15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: search,
                                onSubmitted: (_) => findPlaces(),
                                decoration: decoration(
                                  _l.bucketSearchPlaces,
                                  (amaterasuRoundedIconsEnabled
                                      ? Icons.travel_explore_rounded
                                      : Icons.travel_explore_outlined),
                                ),
                              ),
                            ),
                            const SizedBox(width: AmaterasuSpacing.sm),
                            IconButton.filled(
                              tooltip: _l.bucketSearch,
                              onPressed: searching || selecting || saving
                                  ? null
                                  : findPlaces,
                              icon: searching
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: AmaterasuLoader(),
                                    )
                                  : const Icon(
                                      (amaterasuRoundedIconsEnabled
                                          ? Icons.search_rounded
                                          : Icons.search),
                                    ),
                            ),
                          ],
                        ),
                        if (searchError != null) ...[
                          const SizedBox(height: AmaterasuSpacing.sm),
                          Text(
                            searchError!,
                            style: const TextStyle(
                              color: AmaterasuColors.accentSalmon,
                            ),
                          ),
                        ],
                        if (predictions.isNotEmpty)
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 235),
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: predictions.length,
                              itemBuilder: (context, index) {
                                final prediction = predictions[index];
                                return ListTile(
                                  leading: const Icon(
                                    (amaterasuRoundedIconsEnabled
                                        ? Icons.place_rounded
                                        : Icons.place_outlined),
                                  ),
                                  title: Text(prediction.primaryText),
                                  subtitle: Text(prediction.secondaryText),
                                  enabled: !selecting && !saving,
                                  onTap: () => selectPlace(prediction),
                                );
                              },
                            ),
                          ),
                        if (selecting) const AmaterasuLoader(),
                        if (placeId != null) ...[
                          const SizedBox(height: AmaterasuSpacing.legacy10),
                          BucketPlacePhoto(
                            key: ValueKey<String>(placeId!),
                            placeId: placeId,
                            height: 136,
                            languageCode: language,
                          ),
                          const SizedBox(height: AmaterasuSpacing.sm2),
                          Row(
                            children: [
                              const Icon(
                                (amaterasuRoundedIconsEnabled
                                    ? Icons.check_circle_rounded
                                    : Icons.check_circle_outline),
                                color: AmaterasuColors.accentAmber,
                              ),
                              const SizedBox(width: AmaterasuSpacing.sm),
                              Expanded(
                                child: Text(
                                  _l.bucketGoogleMapsPlaceLinked,
                                  style: const TextStyle(
                                    color: AmaterasuColors.accentAmber,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: _l.bucketRemovePlace,
                                onPressed: saving
                                    ? null
                                    : () {
                                        setDialogState(() {
                                          placeId = null;
                                          address = null;
                                          latitude = null;
                                          longitude = null;
                                        });
                                      },
                                icon: const Icon(
                                  (amaterasuRoundedIconsEnabled
                                      ? Icons.link_off_rounded
                                      : Icons.link_off),
                                ),
                              ),
                            ],
                          ),
                          if (address != null && address!.isNotEmpty)
                            Text(address!),
                          if (placeId != null)
                            TextButton.icon(
                              // Shared links module (COERENZA E4).
                              onPressed: () => AmaterasuLinkOpener.openMaps(
                                context,
                                AmaterasuWebLink.googleMaps(
                                  name: name.text.isNotEmpty
                                      ? name.text
                                      : 'Place',
                                  placeId: placeId,
                                )!,
                                failedMessage: _l.bucketCouldNotOpenGoogle,
                              ),
                              icon: const Icon(
                                (amaterasuRoundedIconsEnabled
                                    ? Icons.open_in_new_rounded
                                    : Icons.open_in_new),
                              ),
                              label: Text(_l.bucketOpenMap),
                            ),
                        ],
                        const SizedBox(height: AmaterasuSpacing.legacy14),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: AmaterasuSpacing.sm,
                            bottom: AmaterasuSpacing.sm2,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                (amaterasuRoundedIconsEnabled
                                    ? Icons.edit_note_rounded
                                    : Icons.edit_note_outlined),
                                color: AmaterasuColors.accentAmber,
                                size: 19,
                              ),
                              const SizedBox(width: AmaterasuSpacing.legacy9),
                              Text(
                                _l.bucketActivityDetails,
                                style: const TextStyle(
                                  color: AmaterasuColors.textCream,
                                  fontSize: AmaterasuTextSize.legacy15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextField(
                          controller: name,
                          maxLength: 200,
                          decoration: decoration(
                            _l.bucketActivityName,
                            (amaterasuRoundedIconsEnabled
                                ? Icons.edit_rounded
                                : Icons.edit_outlined),
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.sm),
                        TextField(
                          controller: city,
                          maxLength: 150,
                          decoration: decoration(
                            _l.bucketCityArea,
                            (amaterasuRoundedIconsEnabled
                                ? Icons.location_city_rounded
                                : Icons.location_city_outlined),
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.sm),
                        TextField(
                          controller: country,
                          maxLength: 150,
                          decoration: decoration(
                            _l.bucketCountry,
                            (amaterasuRoundedIconsEnabled
                                ? Icons.public_rounded
                                : Icons.public_outlined),
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.sm),
                        DropdownButtonFormField<BucketItemType>(
                          initialValue: type,
                          isExpanded: true,
                          decoration: decoration(
                            _l.bucketCategory,
                            (amaterasuRoundedIconsEnabled
                                ? Icons.category_rounded
                                : Icons.category_outlined),
                          ),
                          items: BucketItemType.values.map((value) {
                            return DropdownMenuItem(
                              value: value,
                              child: Text(_typeLabel(value)),
                            );
                          }).toList(),
                          onChanged: saving
                              ? null
                              : (value) {
                                  if (value != null) {
                                    setDialogState(() => type = value);
                                  }
                                },
                        ),
                        const SizedBox(height: AmaterasuSpacing.legacy14),
                        if (type == BucketItemType.other)
                          TextField(
                            controller: customCategory,
                            maxLength: 60,
                            decoration: decoration(
                              _l.bucketCustomCategoryOptional,
                              (amaterasuRoundedIconsEnabled
                                  ? Icons.label_rounded
                                  : Icons.label_outline),
                            ),
                          ),
                        if (type == BucketItemType.other &&
                            _categories.isNotEmpty)
                          Wrap(
                            spacing: 6,
                            children: [
                              for (final label in _categories.take(12))
                                ActionChip(
                                  label: Text(label),
                                  onPressed: () => setDialogState(
                                    () => customCategory.text = label,
                                  ),
                                ),
                            ],
                          ),
                        const SizedBox(height: AmaterasuSpacing.legacy14),
                        TextField(
                          controller: duration,
                          keyboardType: TextInputType.number,
                          decoration: decoration(
                            _l.bucketDurationInMinutesOptional,
                            (amaterasuRoundedIconsEnabled
                                ? Icons.schedule_rounded
                                : Icons.schedule_outlined),
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.legacy14),
                        Text(
                          _l.bucketUsefulLinks,
                          style: const TextStyle(
                            color: AmaterasuColors.textCream,
                          ),
                        ),
                        const SizedBox(height: AmaterasuSpacing.sm),
                        for (var i = 0; i < linkControllers.length; i++) ...[
                          Row(
                            key: ObjectKey(linkControllers[i]),
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: linkControllers[i],
                                  keyboardType: TextInputType.url,
                                  decoration: decoration(
                                    [
                                      _l.bucketLink,
                                      (i + 1).toString(),
                                    ].join(' '),
                                    (amaterasuRoundedIconsEnabled
                                        ? Icons.link_rounded
                                        : Icons.link_outlined),
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: _l.bucketRemoveLink,
                                onPressed: saving
                                    ? null
                                    : () {
                                        setDialogState(() {
                                          final removed = linkControllers
                                              .removeAt(i);
                                          // Dispose after the dialog frame.
                                          WidgetsBinding.instance
                                              .addPostFrameCallback(
                                                (_) => removed.dispose(),
                                              );
                                          if (linkControllers.isEmpty) {
                                            linkControllers.add(
                                              TextEditingController(),
                                            );
                                          }
                                        });
                                      },
                                icon: const Icon(
                                  (amaterasuRoundedIconsEnabled
                                      ? Icons.remove_circle_rounded
                                      : Icons.remove_circle_outline),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AmaterasuSpacing.sm),
                        ],
                        OutlinedButton.icon(
                          onPressed: saving || linkControllers.length >= 20
                              ? null
                              : () => setDialogState(
                                  () => linkControllers.add(
                                    TextEditingController(),
                                  ),
                                ),
                          icon: const Icon(
                            (amaterasuRoundedIconsEnabled
                                ? Icons.add_link_rounded
                                : Icons.add_link),
                          ),
                          label: Text(_l.bucketAddALink),
                        ),
                        const SizedBox(height: AmaterasuSpacing.legacy14),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: AmaterasuSpacing.sm,
                            bottom: AmaterasuSpacing.sm2,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                (amaterasuRoundedIconsEnabled
                                    ? Icons.notes_rounded
                                    : Icons.notes_outlined),
                                color: AmaterasuColors.accentAmber,
                                size: 19,
                              ),
                              const SizedBox(width: AmaterasuSpacing.legacy9),
                              Text(
                                _l.bucketNotesAndInformation,
                                style: const TextStyle(
                                  color: AmaterasuColors.textCream,
                                  fontSize: AmaterasuTextSize.legacy15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextField(
                          controller: notes,
                          maxLines: 4,
                          maxLength: 10000,
                          decoration: decoration(
                            _l.bucketNotes,
                            (amaterasuRoundedIconsEnabled
                                ? Icons.notes_rounded
                                : Icons.notes_outlined),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                SizedBox(
                  width: double.infinity,
                  child: Row(
                    children: [
                      if (existing != null)
                        Expanded(
                          child: TextButton.icon(
                            onPressed: saving || selecting
                                ? null
                                : () async {
                                    final requested =
                                        await _confirmDeletionRequest(
                                          dialogContext,
                                          existing,
                                        );
                                    if (requested && dialogContext.mounted) {
                                      Navigator.pop(dialogContext);
                                    }
                                  },
                            icon: const Icon(
                              (amaterasuRoundedIconsEnabled
                                  ? Icons.delete_rounded
                                  : Icons.delete_outline),
                              color: AmaterasuColors.accentSalmon,
                            ),
                            label: Text(
                              _l.bucketDelete2,
                              style: const TextStyle(
                                color: AmaterasuColors.accentSalmon,
                              ),
                            ),
                          ),
                        ),
                      Expanded(
                        child: TextButton(
                          onPressed: saving
                              ? null
                              : () => Navigator.pop(dialogContext),
                          child: Text(_l.bucketCancel),
                        ),
                      ),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: saving || selecting
                              ? null
                              : () async {
                                  final durationText = duration.text.trim();
                                  final minutes = durationText.isEmpty
                                      ? null
                                      : int.tryParse(durationText);

                                  final usefulLinks = linkControllers
                                      .map(
                                        (controller) => controller.text.trim(),
                                      )
                                      .where((link) => link.isNotEmpty)
                                      .toList();

                                  final validLinks =
                                      usefulLinks.length <= 20 &&
                                      usefulLinks.every((link) {
                                        final url = Uri.tryParse(link);
                                        return link.length <= 2048 &&
                                            url != null &&
                                            (url.scheme == 'https' ||
                                                url.scheme == 'http') &&
                                            url.host.isNotEmpty;
                                      });

                                  if (name.text.trim().isEmpty ||
                                      city.text.trim().isEmpty ||
                                      country.text.trim().isEmpty ||
                                      (durationText.isNotEmpty &&
                                          (minutes == null ||
                                              minutes <= 0 ||
                                              minutes > 10080)) ||
                                      !validLinks) {
                                    showAmaterasuMessage(
                                      dialogContext,
                                      _l.bucketCheckFields,
                                    );
                                    return;
                                  }

                                  setDialogState(() => saving = true);
                                  try {
                                    await _saveActivity(
                                      existing: existing,
                                      name: name.text,
                                      city: city.text,
                                      country: country.text,
                                      type: type,
                                      duration: minutes,
                                      notes: notes.text,
                                      customCategory:
                                          type == BucketItemType.other
                                          ? customCategory.text
                                          : '',
                                      usefulLinks: usefulLinks,
                                      placeId: placeId,
                                      address: address,
                                      latitude: latitude,
                                      longitude: longitude,
                                    );
                                    if (dialogContext.mounted) {
                                      Navigator.pop(dialogContext);
                                    }
                                    await _refresh();
                                  } catch (error) {
                                    if (dialogContext.mounted) {
                                      setDialogState(() => saving = false);
                                      // AMATERASU_DUPLICATE_DIALOG_V1

                                      final isDuplicate =
                                          _bucketIsDuplicateError(error);

                                      if (isDuplicate) {
                                        String normalizeDuplicateText(
                                          String value,
                                        ) => value
                                            .toLowerCase()
                                            .trim()
                                            .replaceAll(
                                              RegExp(
                                                r'[^\\p{L}\\p{N}]',
                                                unicode: true,
                                              ),
                                              '',
                                            );

                                        final matchingActivities = _items.where(
                                          (candidate) {
                                            if (candidate.id == existing?.id) {
                                              return false;
                                            }

                                            final samePlace =
                                                placeId != null &&
                                                placeId!.trim().isNotEmpty &&
                                                candidate.googlePlaceId ==
                                                    placeId;

                                            final sameNameAndCity =
                                                normalizeDuplicateText(
                                                      candidate.name,
                                                    ) ==
                                                    normalizeDuplicateText(
                                                      name.text,
                                                    ) &&
                                                normalizeDuplicateText(
                                                      candidate.city,
                                                    ) ==
                                                    normalizeDuplicateText(
                                                      city.text,
                                                    );

                                            return samePlace || sameNameAndCity;
                                          },
                                        ).toList();

                                        final BucketListItem? duplicateTarget =
                                            matchingActivities.length == 1
                                            ? matchingActivities.single
                                            : null;

                                        await showDialog<void>(
                                          context: dialogContext,
                                          builder: (duplicateContext) => AmaterasuDialogFrame(
                                            mood: HikariMoods.choice,
                                            backgroundColor: const Color(
                                              0xFF261C17,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    AmaterasuRadius.legacy22,
                                                  ),
                                            ),
                                            title: Row(
                                              children: [
                                                const Icon(
                                                  Icons.warning_amber_rounded,
                                                  color: AmaterasuLegacyTones
                                                      .cFFEAB676,
                                                ),
                                                const SizedBox(
                                                  width:
                                                      AmaterasuSpacing.legacy10,
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    _l.bucketActivityAlreadyExists,
                                                    style: const TextStyle(
                                                      color:
                                                          AmaterasuLegacyTones
                                                              .cFFF9EDE4,
                                                      fontSize:
                                                          AmaterasuTextSize
                                                              .legacy19,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  _bucketErrorText(error),
                                                  style: const TextStyle(
                                                    color: AmaterasuLegacyTones
                                                        .cFFEAB676,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: AmaterasuSpacing.sm2,
                                                ),
                                                Text(
                                                  _l.bucketNoDuplicateCreated,
                                                  style: const TextStyle(
                                                    color: AmaterasuLegacyTones
                                                        .cFFDECBC0,
                                                    height: 1.4,
                                                  ),
                                                ),
                                              ],
                                            ),
                                            actions: [
                                              FilledButton(
                                                onPressed: () {
                                                  Navigator.pop(
                                                    duplicateContext,
                                                  );

                                                  if (duplicateTarget != null) {
                                                    openExistingAfterDialog =
                                                        duplicateTarget;
                                                    Navigator.pop(
                                                      dialogContext,
                                                    );
                                                  }
                                                },
                                                style: FilledButton.styleFrom(
                                                  backgroundColor: const Color(
                                                    0xFFF0B6A6,
                                                  ),
                                                  foregroundColor: const Color(
                                                    0xFF33211C,
                                                  ),
                                                ),
                                                child: Text(
                                                  duplicateTarget == null
                                                      ? _l.bucketContinueEditing
                                                      : _l.bucketOpenExistingActivity,
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                        return;
                                      }
                                      showAmaterasuMessage(
                                        dialogContext,
                                        _bucketErrorText(error),
                                      );
                                    }
                                  }
                                },
                          icon: const Icon(
                            (amaterasuRoundedIconsEnabled
                                ? Icons.check_rounded
                                : Icons.check),
                          ),
                          label: Text(saving ? _l.bucketSaving : _l.bucketSave),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      );
    } finally {
      name.dispose();
      city.dispose();
      country.dispose();
      duration.dispose();
      notes.dispose();
      customCategory.dispose();
      for (final controller in linkControllers) {
        controller.dispose();
      }
      search.dispose();
    }

    if (openExistingAfterDialog != null && mounted) {
      await _openEditor(openExistingAfterDialog);
    }
  }
}
