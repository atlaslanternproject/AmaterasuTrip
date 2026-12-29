// Pagina Ricordi del viaggio: diario per giorno (valutazione, momento del
// giorno, testo, autore) e link agli album esterni; filtro diario/album,
// ordine per giorno, tre viste ricordate, editor ed eliminazione.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_view.dart';
import 'widgets/trip_memories_v2.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/memories/providers/trip_memories_provider.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_filter.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_delete.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_filter_groups.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_list.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_scaffold.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_summaries.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_toolbar.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'editor/trip_memory_editor_open.dart';
import 'widgets/trip_memory_entry.dart';
import 'widgets/trip_memories_map.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';

class TripMemoriesPage extends ConsumerStatefulWidget {
  const TripMemoriesPage({
    super.key,
    required this.tripId,
    this.launch,
    this.today,
  });

  final String tripId;
  final AmaterasuLaunch? launch;
  final DateTime? today;

  @override
  ConsumerState<TripMemoriesPage> createState() => _TripMemoriesPageState();
}

class _TripMemoriesPageState extends ConsumerState<TripMemoriesPage>
    with TripSectionViewMemory {
  var _filter = const TripSectionFilter();

  /// Vista Foto (true) o Diario (blocco D).
  var _photos = false;

  @override
  String get viewSection => 'memories';
  @override
  String get viewTripId => widget.tripId;
  @override
  String? get viewUid => ref.read(tripMemoriesStoreProvider).currentUid;

  // Giro 20 (punto 54): "+" from Foto starts on Album; after saving, the
  // page shows the view of the saved memory (an album lives in Foto).
  Future<void> _edit([TripMemory? initial, bool album = false]) async {
    final saved = await showTripMemoryEditor(
      context,
      ref,
      tripId: widget.tripId,
      initial: initial,
      today: widget.today,
      album:
          initial == null && (album || _photos && amaterasuSectionsV2Enabled),
    );
    if (saved != null && mounted && amaterasuSectionsV2Enabled) {
      setState(() => _photos = saved.isAlbum);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tripId = widget.tripId;
    final store = ref.watch(tripMemoriesStoreProvider);
    final uid = store.currentUid;
    final ownerUid = ref.watch(tripStaysOwnerUidProvider(tripId));
    final names = ref.watch(tripStaysMemberNamesProvider(tripId));
    String nameOf(String id) => names[id] ?? l10n.sectionsFormerMember;

    return TripSectionScaffold<TripMemory>(
      tripId: tripId,
      keyPrefix: 'memory',
      title: l10n.tripMemoriesTitle,
      addLabel: l10n.memoryAdd,
      onAdd: _edit,
      items: ref.watch(tripMemoriesProvider(tripId)),
      summary: (l) => TripSectionSummaries.memories(l10n, l),
      emptyIcon: Icons.auto_stories_rounded,
      emptyText: l10n.memoryEmpty,
      // Giro 20 (punto 54): with no memories yet the album link is here.
      lead: amaterasuSectionsV2Enabled
          ? TripMemoriesLinkAlbumButton(
              tripId: tripId,
              onPressed: () => _edit(null, true),
            )
          : null,
      body: (items) {
        final v2 = amaterasuSectionsV2Enabled;
        final shown = _filter.apply(
          v2 ? tripMemoriesOfView(items, _photos) : items,
          today: widget.today ?? DateTime.now(),
          dayOf: (m) => m.date,
          kindOf: (m) => m.kind.name,
        );
        return Column(
          children: [
            TripSectionToolbar(
              keyPrefix: 'memory',
              onClear: () => setState(() => _filter = _filter.cleared()),
              shown: shown.length,
              total: items.length,
              groups: tripSectionFilterGroups(
                l10n,
                _filter,
                (f) => setState(() => _filter = f),
                kindTitle: l10n.memoryBlockKind,
                // 2.0.0: Diario / Foto are the views; the same choice as a
                // filter could only empty the list.
                kinds: v2
                    ? null
                    : [('day', l10n.memoryDiary), ('album', l10n.memoryAlbum)],
              ),
              view: view,
              onView: changeView,
              views: v2
                  ? TripMemoriesViews(
                      photos: _photos,
                      onChanged: (p) => setState(() => _photos = p),
                    )
                  : null,
            ),
            Expanded(
              child: TripSectionList<TripMemory>(
                keyPrefix: 'memory',
                items: shown,
                view: v2 ? TripSectionView.cards : view,
                header: [
                  if (v2 && !_photos)
                    TripEveningMemoryButton(
                      tripId: tripId,
                      today: widget.today,
                    ),
                  if (v2 && _photos) ...[
                    TripMemoriesLinkAlbumButton(
                      tripId: tripId,
                      onPressed: () => _edit(null, true),
                    ),
                    TripMemoriesDriveButton(
                      tripId: tripId,
                      launch: widget.launch,
                    ),
                  ],
                  if (!v2 && tripMemoryPoints(items).isNotEmpty)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: AmaterasuButton.secondary(
                        key: const Key('memory-map'),
                        icon: (amaterasuRoundedIconsEnabled
                            ? Icons.map_rounded
                            : Icons.map_outlined),
                        label: l10n.memoryMap,
                        onPressed: () => showTripMemoriesMap(
                          context,
                          tripId: tripId,
                          items: items,
                        ),
                      ),
                    ),
                  if (shown.isEmpty)
                    Text(
                      v2 && _photos && !items.any((m) => m.isAlbum)
                          ? l10n.memoryPhotosEmpty
                          : l10n.sectionsNoMatch,
                    ),
                ],
                entryOf: (m) => tripMemoryEntry(context, m, nameOf),
                onEdit: _edit,
                canDelete: (m) =>
                    uid != null && (uid == m.createdByUid || uid == ownerUid),
                onDelete: (m) => confirmTripSectionDelete(
                  context,
                  keyPrefix: 'memory',
                  name: tripMemoryEntry(context, m, nameOf).title,
                  delete: () => store.delete(m),
                ),
                launch: widget.launch,
              ),
            ),
          ],
        );
      },
    );
  }
}
