// "Ricordo della giornata" (blocco D, tavola RicordoSerale, decisione 12):
// pannello della sera con "Giorno N · data", "Com'è andata oggi?" fino a
// 500 caratteri, voto a stelle e "Salva il ricordo". Aggiorna la pagina di
// diario di oggi dell'utente se c'è ed è corta, altrimenti ne crea una.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/memories/providers/trip_memories_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_stars.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_memories_v2.dart';
import '../editor/trip_memory_editor_open.dart';

/// Caratteri del ricordo della sera.
const tripEveningMemoryMax = 500;

/// La pagina di oggi di [uid] da aggiornare (solo se corta), oppure null.
TripMemory? tripEveningMemoryOf(
  List<TripMemory> items,
  String uid,
  DateTime today,
) {
  for (final m in items) {
    final d = m.date;
    if (m.kind != TripMemoryKind.day || m.createdByUid != uid || d == null) {
      continue;
    }
    if (d.year != today.year || d.month != today.month || d.day != today.day) {
      continue;
    }
    if ((m.text ?? '').length <= tripEveningMemoryMax) return m;
  }
  return null;
}

Future<void> showTripEveningMemory(
  BuildContext context,
  String tripId, {
  DateTime? today,
}) => showAmaterasuSheet<void>(
  context,
  builder: (_) => _Evening(tripId: tripId, today: today ?? DateTime.now()),
);

class _Evening extends ConsumerStatefulWidget {
  const _Evening({required this.tripId, required this.today});

  final String tripId;
  final DateTime today;

  @override
  ConsumerState<_Evening> createState() => _EveningState();
}

class _EveningState extends ConsumerState<_Evening> {
  late final _store = ref.read(tripMemoriesStoreProvider);
  // Giro 20 (punto 5): today's page is looked for only once the memories
  // are loaded (from Al volo or Oggi they were not yet), so the text of
  // today comes back and no second page of the same day is made.
  TripMemory? _existing;
  bool _ready = false;
  final _text = TextEditingController();
  int? _rating;

  void _load(List<TripMemory> items) {
    _ready = true;
    final uid = _store.currentUid;
    _existing = uid == null
        ? null
        : tripEveningMemoryOf(items, uid, widget.today);
    _text.text = _existing?.text ?? '';
    _rating = _existing?.rating;
  }

  var _saving = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final uid = _store.currentUid;
    if (uid == null || _saving || !_ready) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final text = _text.text.trim();
    final t = widget.today;
    final old = _existing;
    final item = TripMemory(
      id: old?.id ?? '',
      tripId: widget.tripId,
      createdByUid: old?.createdByUid ?? uid,
      kind: TripMemoryKind.day,
      date: DateTime(t.year, t.month, t.day),
      text: text.isEmpty ? null : text,
      rating: _rating,
      moment: old?.moment,
      usefulLinks: old?.usefulLinks ?? const [],
      place: old?.place ?? const TripSectionPlace(),
    );
    setState(() => _saving = true);
    try {
      old == null ? await _store.create(item) : await _store.update(item);
      if (mounted) Navigator.pop(context);
      showAmaterasuMessageOn(messenger, l10n.sectionsSaved);
    } catch (_) {
      if (mounted) setState(() => _saving = false);
      showAmaterasuMessageOn(messenger, l10n.sectionsSaveError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final memories = ref.watch(tripMemoriesProvider(widget.tripId));
    if (!_ready) {
      if (memories.hasValue) {
        _load(memories.requireValue);
      } else if (memories.hasError) {
        _load(const []);
      } else {
        return const Padding(
          padding: EdgeInsets.all(AmaterasuSpacing.lg),
          child: AmaterasuLoader(),
        );
      }
    }
    final start = ref
        .watch(tripProvider(widget.tripId))
        .asData
        ?.value
        ?.startDate;
    final t = widget.today;
    final day = start == null
        ? 1
        : DateTime(t.year, t.month, t.day)
                  .difference(DateTime(start.year, start.month, start.day))
                  .inDays +
              1;
    final date = MaterialLocalizations.of(context).formatFullDate(t);
    const secondary = TextStyle(color: AmaterasuColors.textSecondary);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.memoryEveningKicker, style: secondary),
          Text(
            l10n.memoryEveningTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.title,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            l10n.memoryEveningDay(day < 1 ? 1 : day, date),
            style: secondary,
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          TextField(
            key: const Key('evening-text'),
            controller: _text,
            minLines: 4,
            maxLines: 8,
            maxLength: tripEveningMemoryMax,
            decoration: InputDecoration(labelText: l10n.memoryEveningQuestion),
            buildCounter:
                (_, {required currentLength, required isFocused, maxLength}) =>
                    Text(
                      l10n.memoryEveningCount(
                        currentLength,
                        tripEveningMemoryMax,
                      ),
                      style: secondary,
                    ),
          ),
          Text(l10n.memoryEveningRating, style: secondary),
          TripSectionChoices<int>(
            keyPrefix: 'evening-rating',
            values: const [1, 2, 3, 4, 5],
            codeOf: (r) => '$r',
            labelOf: tripSectionStars,
            selected: _rating,
            onChanged: (r) => setState(() => _rating = r),
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          TripMemoriesDriveButton(
            tripId: widget.tripId,
            label: l10n.memoryEveningPhotos,
          ),
          // Giro 20 (punto 54): the album opens over this panel, so the
          // text already written stays.
          const SizedBox(height: AmaterasuSpacing.sm),
          TripMemoriesLinkAlbumButton(
            tripId: widget.tripId,
            onPressed: () => showTripMemoryEditor(
              context,
              ref,
              tripId: widget.tripId,
              today: widget.today,
              album: true,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          AmaterasuButton.primary(
            key: const Key('evening-save'),
            label: l10n.memoryEveningSave,
            onPressed: _saving ? null : _save,
          ),
          const SizedBox(height: AmaterasuSpacing.sm),
          AmaterasuButton.tertiary(
            key: const Key('evening-cancel'),
            label: l10n.sectionsCancel,
            onPressed: _saving ? null : () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
