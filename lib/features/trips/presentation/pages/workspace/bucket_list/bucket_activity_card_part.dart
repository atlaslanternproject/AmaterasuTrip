// Parte di trip_bucket_list_page.dart: card di un'attività
// con voti, dettagli e azioni.

part of 'trip_bucket_list_page.dart';

extension _BucketActivityCard on _TripBucketListPageState {
  Widget _buildActivityCard(BucketListItem item) {
    final votes = _itemVotes[item.id] ?? const <String, BucketPriority>{};
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final myVote = votes[uid];

    var total = 0;
    var count = 0;

    for (final memberUid in _members) {
      final vote = votes[memberUid];
      if (vote != null) {
        total += vote.points;
        count++;
      }
    }

    final average = count == 0 ? null : total / count;
    final groupPriority = average == null
        ? '-'
        : average >= 8.5
        ? 'SS'
        : average >= 6
        ? 'S'
        : average >= 3
        ? 'A'
        : 'B';

    final allVoted = _members.isNotEmpty && count == _members.length;

    const background = AmaterasuColors.surfaceSheet;
    const border = AmaterasuLegacyTones.cFF503629;
    const cream = AmaterasuColors.textCream;
    const muted = AmaterasuColors.textPill;
    const amber = AmaterasuColors.accentAmber;
    const vermilion = AmaterasuLegacyTones.cFFD66A42;

    Widget infoPill(IconData icon, String label, {Color? foreground}) {
      return Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AmaterasuSpacing.legacy10,
          vertical: AmaterasuSpacing.legacy7,
        ),
        decoration: BoxDecoration(
          color: AmaterasuColors.surfacePill,
          borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: foreground ?? muted),
            const SizedBox(width: AmaterasuSpacing.legacy6),
            Text(
              label,
              style: TextStyle(
                color: foreground ?? cream,
                fontSize: AmaterasuTextSize.label,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    Widget photoArea({required bool compact}) {
      final placeId = item.googlePlaceId?.trim();
      return InkWell(
        borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
        onTap: placeId == null || placeId.isEmpty
            ? null
            // Shared links module (COERENZA E4): same link, same error.
            : () => AmaterasuLinkOpener.openMaps(
                context,
                AmaterasuWebLink.googleMaps(name: item.name, placeId: placeId)!,
                failedMessage: _l.bucketCouldNotOpenGoogle,
              ),
        child: BucketPlacePhoto(
          placeId: item.googlePlaceId,
          height: compact ? 154 : 224,
          languageCode: Localizations.localeOf(context).languageCode,
        ),
      );
    }

    Widget details() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  item.name,
                  style: const TextStyle(
                    color: cream,
                    fontSize: AmaterasuTextSize.legacy21,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
              ),
              // "Info" (1.86.0): the shared card of the sections, read only.
              IconButton(
                key: Key('bucket-info-button-${item.id}'),
                tooltip: AppLocalizations.of(context)!.sectionsInfo,
                onPressed: () => showTripSectionInfo(
                  context,
                  keyPrefix: 'bucket',
                  entry: TripSectionEntry(
                    id: item.id,
                    icon: Icons.favorite_rounded,
                    title: item.name,
                    subtitle: [
                      item.city,
                      item.country,
                    ].where((v) => v.trim().isNotEmpty).join(', '),
                    chips: [
                      TripSectionChip(
                        label: _typeLabel(item.type),
                        color: amber,
                      ),
                      if (item.customCategory case final c?)
                        TripSectionChip(label: c, color: amber),
                    ],
                    lines: [
                      if (item.address case final a?)
                        TripSectionLine(
                          (amaterasuRoundedIconsEnabled
                              ? Icons.place_rounded
                              : Icons.place_outlined),
                          a,
                        ),
                      if (item.notes.trim().isNotEmpty)
                        TripSectionLine(Icons.notes_rounded, item.notes),
                    ],
                    links: [
                      for (final url in item.usefulLinks)
                        (Uri.tryParse(url)?.host ?? url, url),
                    ],
                    photoPlaceId: item.googlePlaceId,
                  ),
                  actions: [
                    TripItineraryAddButton(
                      tripId: widget.tripId,
                      section: TripSearchSection.bucketList,
                      refId: item.id,
                      labeled: true,
                    ),
                  ],
                ),
                icon: Icon(tripSectionDetailIcon, color: muted),
              ),
              // Same action as the cards of the new sections (1.84.0).
              TripItineraryAddButton(
                tripId: widget.tripId,
                section: TripSearchSection.bucketList,
                refId: item.id,
                buttonKey: Key('bucket-add-itinerary-${item.id}'),
                color: amber,
                iconSize: 24,
              ),
              IconButton(
                tooltip: _l.bucketEditActivity,
                onPressed: () => _openEditor(item),
                icon: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.edit_rounded
                      : Icons.edit_outlined),
                  color: amber,
                ),
              ),
            ],
          ),
          const SizedBox(height: AmaterasuSpacing.legacy5),
          Row(
            children: [
              const Icon(
                (amaterasuRoundedIconsEnabled
                    ? Icons.location_on_rounded
                    : Icons.location_on_outlined),
                size: 16,
                color: muted,
              ),
              const SizedBox(width: AmaterasuSpacing.xs),
              Expanded(
                child: Text(
                  '${item.city} · ${item.country}',
                  style: const TextStyle(
                    color: muted,
                    fontSize: AmaterasuTextSize.bodySmall,
                  ),
                ),
              ),
            ],
          ),
          // 1.124.0: "Già in Ristoranti / Luoghi" or "Trasforma in ...".
          TripBucketStatus(item: item),
          const SizedBox(height: AmaterasuSpacing.sm2),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              infoPill(
                (amaterasuRoundedIconsEnabled
                    ? Icons.category_rounded
                    : Icons.category_outlined),
                item.customCategory ?? _typeLabel(item.type),
              ),
              if (item.durationMinutes != null)
                infoPill(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.schedule_rounded
                      : Icons.schedule_outlined),
                  '${item.durationMinutes} min',
                ),
              infoPill(
                (amaterasuRoundedIconsEnabled
                    ? Icons.workspace_premium_rounded
                    : Icons.workspace_premium_outlined),
                // Step 6n: the group priority with how many voted.
                amaterasuCardPillsEnabled
                    ? '${_l.bucketGroup} $groupPriority · ${_l.bucketVotedOf(count, _members.length)}'
                    : '${_l.bucketGroup} $groupPriority',
                foreground: amber,
              ),
              // Step 6f: status pill (everyone voted / votes missing).
              if (amaterasuCardPillsEnabled)
                AmaterasuStatusPill.tone(
                  key: Key('bucket-vote-status-${item.id}'),
                  icon: allVoted
                      ? Icons.check_circle_rounded
                      : Icons.schedule_rounded,
                  tone: allVoted
                      ? AmaterasuStatusTone.success
                      : AmaterasuStatusTone.warning,
                  label: allVoted
                      ? _l.bucketAllVoted
                      : _l.bucketMissingVotes(_members.length - count),
                )
              else
                infoPill(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.groups_rounded
                      : Icons.groups_outlined),
                  '$count/${_members.length} ${_l.bucketVotes}',
                ),
            ],
          ),
          if (item.usefulLinks.isNotEmpty) ...[
            const SizedBox(height: AmaterasuSpacing.legacy9),
            Wrap(
              spacing: 8,
              runSpacing: 5,
              children: [
                for (final link in item.usefulLinks)
                  ActionChip(
                    avatar: const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.open_in_new_rounded
                          : Icons.open_in_new),
                      size: 15,
                    ),
                    label: Text(
                      Uri.tryParse(link)?.host ?? _l.bucketOpenLink,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Shared links module (COERENZA E4): new tab, invalid
                    // link explained, "Copia link" when it does not open.
                    onPressed: () => AmaterasuLinkOpener.openWebLink(
                      context,
                      link,
                      invalidMessage: _l.bucketTheLinkIsInvalid,
                      failedMessage: _l.bucketLinkOpenFailed,
                      copyLabel: _l.bucketCopyLink,
                    ),
                  ),
              ],
            ),
          ],
          if (item.notes.trim().isNotEmpty) ...[
            const SizedBox(height: AmaterasuSpacing.sm2),
            Text(
              item.notes.trim(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: muted,
                fontSize: AmaterasuTextSize.bodySmall,
              ),
            ),
          ],
          const SizedBox(height: AmaterasuSpacing.legacy15),
          Row(
            children: [
              Expanded(
                child: Text(
                  _l.bucketYourPriority,
                  style: const TextStyle(
                    color: cream,
                    fontSize: AmaterasuTextSize.bodySmall,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                average == null
                    ? _l.bucketNoVotes
                    : '${_l.bucketAverage} ${average.toStringAsFixed(1)}/10',
                style: const TextStyle(
                  color: amber,
                  fontSize: AmaterasuTextSize.label,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AmaterasuSpacing.legacy9),
          Row(
            children: BucketPriority.values.map((priority) {
              final selected = priority == myVote;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    right: AmaterasuSpacing.legacy5,
                  ),
                  // Blocco D (tavola Bucket): voto non scelto a contorno,
                  // scelto pieno.
                  child: Material(
                    color: selected
                        ? vermilion
                        : amaterasuSpacesV2Enabled
                        ? Colors.transparent
                        : AmaterasuLegacySurfaces.cFF352820,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AmaterasuRadius.legacy11,
                      ),
                      side: selected || !amaterasuSpacesV2Enabled
                          ? BorderSide.none
                          : const BorderSide(
                              color: AmaterasuColors.borderAccent,
                            ),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(
                        AmaterasuRadius.legacy11,
                      ),
                      onTap: () => _vote(item, priority),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AmaterasuSpacing.legacy10,
                        ),
                        child: Text(
                          priority.name.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: selected ? AmaterasuColors.white : muted,
                            fontWeight: FontWeight.w700,
                            fontSize: AmaterasuTextSize.bodySmall,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          Row(
            children: [
              Icon(
                allVoted
                    ? (amaterasuRoundedIconsEnabled
                          ? Icons.check_circle_outline_rounded
                          : Icons.check_circle_outline)
                    : (amaterasuRoundedIconsEnabled
                          ? Icons.hourglass_empty_rounded
                          : Icons.hourglass_empty),
                size: 16,
                color: allVoted ? amber : muted,
              ),
              const SizedBox(width: AmaterasuSpacing.legacy6),
              Expanded(
                child: Text(
                  allVoted
                      ? _l.bucketEveryoneHasVoted
                      : _l.bucketWaitingForOtherTravelers,
                  style: TextStyle(
                    color: allVoted ? amber : muted,
                    fontSize: AmaterasuTextSize.label,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AmaterasuSpacing.legacy13),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: null,
              icon: const Icon(
                (amaterasuRoundedIconsEnabled
                    ? Icons.event_note_rounded
                    : Icons.event_note_outlined),
                size: 17,
              ),
              label: Text(_l.bucketAddToItinerary),
            ),
          ),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AmaterasuSpacing.legacy14),
      child: Container(
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
          border: Border.all(color: border, width: 1.6),
          boxShadow: const [
            BoxShadow(
              color: AmaterasuLegacyVeils.c26000000,
              blurRadius: 14,
              offset: Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.all(AmaterasuSpacing.sm2),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontal =
                constraints.maxWidth >= AmaterasuLayout.cardSideBySideFrom;

            if (horizontal) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: constraints.maxWidth * 0.35,
                    child: photoArea(compact: false),
                  ),
                  const SizedBox(width: AmaterasuSpacing.legacy18),
                  Expanded(child: details()),
                ],
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                photoArea(compact: true),
                const SizedBox(height: AmaterasuSpacing.legacy14),
                details(),
              ],
            );
          },
        ),
      ),
    );
  }
}
