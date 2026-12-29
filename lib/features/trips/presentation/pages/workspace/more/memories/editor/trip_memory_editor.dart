// Editor di un ricordo nella cornice comune delle sezioni: pagina di diario
// (giorno, valutazione, momento del giorno, testo) oppure album esterno
// (nome e link). Nessuna foto viene caricata.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/links/amaterasu_links_field.dart';
import 'package:amaterasutrip/core/links/amaterasu_web_link.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_upload_folders.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_upload_naming.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory_codec.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/services/destination_places_service.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_use_folder_button.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_block.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_drive_files.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_links_block.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_pickers.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_place_field.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_fields.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_place.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_labels.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_stars.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

part 'trip_memory_editor_blocks.dart';

class TripMemoryEditor extends StatefulWidget {
  const TripMemoryEditor({
    super.key,
    required this.tripId,
    required this.authorUid,
    required this.onSave,
    this.initial,
    this.today,
    this.places,
    this.album = false,
  });

  final String tripId;
  final String authorUid;
  final Future<void> Function(TripMemory item) onSave;
  final TripMemory? initial;
  final DateTime? today;

  /// Giro 20 (punto 54): a new memory starts on Album ("Collega un album").
  final bool album;

  /// Google place search (1.115.0); null: no place field.
  final DestinationPlacesService? places;

  @override
  State<TripMemoryEditor> createState() => _TripMemoryEditorState();
}

class _TripMemoryEditorState extends State<TripMemoryEditor>
    with TripSectionEditorSave {
  late final _i = widget.initial;
  late var _kind =
      _i?.kind ?? (widget.album ? TripMemoryKind.album : TripMemoryKind.day);
  late DateTime? _date =
      _i?.date ?? DateUtils.dateOnly(widget.today ?? DateTime.now());
  late int? _rating = _i?.rating;
  late final _moment = TextEditingController(text: _i?.moment);
  late final _text = TextEditingController(text: _i?.text);
  late final _title = TextEditingController(text: _i?.title);
  late final _url = TextEditingController(text: _i?.url);
  late final _place = TripSectionPlaceDraft(
    widget.initial?.place ?? const TripSectionPlace(),
  );

  late final _links = AmaterasuLinksDraft(
    widget.initial?.usefulLinks ?? const [],
  );

  // Giro 19: the files wait for Save; their names follow the item.
  late final TripSectionDriveFiles _drive;

  @override
  void initState() {
    super.initState();
    _drive = TripSectionDriveFiles(
      upload: TripSectionLinksUpload(
        tripId: widget.tripId,
        path: () => driveMemoriesPath(driveDayName(_memoryDay)),
        date: () => _memoryDay,
        title: () => _kind == TripMemoryKind.album ? _title.text : _moment.text,
      ),
      links: _links,
      initial: widget.initial,
      authorUid: widget.authorUid,
    );
  }

  @override
  void dispose() {
    _drive.dispose();
    _links.dispose();
    _place.dispose();
    for (final c in [_moment, _text, _title, _url]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() {
    final l10n = AppLocalizations.of(context)!;
    final album = _kind == TripMemoryKind.album;
    String? clean(TextEditingController c) => TripSectionFields.clean(c.text);
    TripMemory build() => TripMemory(
      id: _i?.id ?? '',
      tripId: widget.tripId,
      createdByUid: _i?.createdByUid ?? widget.authorUid,
      kind: _kind,
      date: album ? null : _date,
      rating: album ? null : _rating,
      moment: album ? null : clean(_moment),
      text: album ? null : clean(_text),
      title: album ? clean(_title) : null,
      url: album
          ? TripSectionFields.clean(AmaterasuWebLink.tidy(_url.text))
          : null,
      usefulLinks: _links.links,
      place: album ? const TripSectionPlace() : _place.toPlace(),
    );
    final item = build();
    return saveWith(
      problems: [
        for (final p in const TripMemoryCodec().problems(item))
          TripSectionLabels.problem(
            p,
            l10n,
            fieldLabel: (f) =>
                f == 'url' ? l10n.memoryAlbumLink : l10n.memoryAlbumName,
            other: (_) => l10n.memoryErrDate,
          ),
      ],
      // Giro 19: built again, with the links of the files just uploaded.
      save: () => widget.onSave(build()),
      drive: _drive,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final album = _kind == TripMemoryKind.album;
    return TripSectionEditorFrame(
      isNew: widget.initial == null,
      keyPrefix: 'memory',
      title: _i == null
          ? l10n.memoryEditorNewTitle
          : l10n.memoryEditorEditTitle,
      messages: messages,
      saving: saving,
      savingLabel: savingLabel,
      onSave: _save,
      children: [
        // Giro 20 (punto 54): "Collega un album" starts on the album.
        if (!widget.album || _i != null)
          TripSectionBlock(
            title: l10n.memoryBlockKind,
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.auto_stories_rounded
                : Icons.auto_stories_outlined),
            children: [
              TripSectionChoices<TripMemoryKind>(
                keyPrefix: 'memory-kind',
                values: TripMemoryKind.values,
                codeOf: (k) => k.name,
                labelOf: (k) => k == TripMemoryKind.album
                    ? l10n.memoryAlbum
                    : l10n.memoryDiary,
                selected: _kind,
                onChanged: (k) => setState(() => _kind = k ?? _kind),
              ),
            ],
          ),
        if (album) _albumBlock(l10n) else _diaryBlock(l10n),
        TripSectionLinksBlock(
          keyPrefix: 'memory',
          draft: _links,
          onChanged: () => setState(() {}),
          files: _drive,
          // Giro 20 (punto 55): Album in Ricordi, Diario in its day.
          folderPath: () => _kind == TripMemoryKind.album
              ? const ['Ricordi']
              : driveMemoriesPath(driveDayName(_memoryDay)),
        ),
      ],
    );
  }
}
