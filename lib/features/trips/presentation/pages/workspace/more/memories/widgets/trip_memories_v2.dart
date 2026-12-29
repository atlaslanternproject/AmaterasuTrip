// Ricordi come la tavola (blocco D, decisione 12): al posto di Card /
// Elenco il selettore Diario / Foto (pagine di diario o album), e nella
// vista Foto "Apri la cartella Drive" del viaggio quando c'è; nel Diario
// "Ricordo di oggi" nei giorni del viaggio.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_segments.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_evening_memory_sheet.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_upload_missing.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_can_gate.dart';

/// Diario (false) o Foto (true).
class TripMemoriesViews extends StatelessWidget {
  const TripMemoriesViews({
    super.key,
    required this.photos,
    required this.onChanged,
  });

  final bool photos;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TripSectionSegments<bool>(
      keyPrefix: 'memory-views',
      values: const [false, true],
      codeOf: (v) => v ? 'photos' : 'diary',
      labelOf: (v) => v ? l10n.memoryViewPhotos : l10n.memoryViewDiary,
      iconOf: (v) =>
          v ? Icons.photo_library_rounded : Icons.auto_stories_rounded,
      selected: photos,
      onChanged: onChanged,
    );
  }
}

/// Le pagine della vista scelta.
List<TripMemory> tripMemoriesOfView(List<TripMemory> items, bool photos) => [
  for (final m in items)
    if (m.isAlbum == photos) m,
];

/// "Collega un album" (giro 20, punto 54): opens a new memory on Album.
class TripMemoriesLinkAlbumButton extends StatelessWidget {
  const TripMemoriesLinkAlbumButton({
    super.key,
    required this.tripId,
    required this.onPressed,
  });

  final String tripId;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => TripCanGate(
    tripId: tripId,
    action: TripAction.addEdit,
    child: Align(
      alignment: Alignment.centerLeft,
      child: AmaterasuButton.secondary(
        key: const Key('memory-link-album'),
        icon: Icons.add_link_rounded,
        label: AppLocalizations.of(context)!.memoryLinkAlbum,
        onPressed: onPressed,
      ),
    ),
  );
}

/// "Apri la cartella Drive" (solo se il viaggio ne ha una).
class TripMemoriesDriveButton extends ConsumerWidget {
  const TripMemoriesDriveButton({
    super.key,
    required this.tripId,
    this.launch,
    this.label,
  });

  /// Testo del pulsante (di serie "Apri la cartella Drive").
  final String? label;

  final String tripId;
  final AmaterasuLaunch? launch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final url = ref
        .watch(tripProvider(tripId))
        .asData
        ?.value
        ?.cloudArchive
        ?.folderUrl;
    final l10n = AppLocalizations.of(context)!;
    if (url == null || url.isEmpty) {
      // Giro 20 (punto 25): the button stays and says what is missing.
      return TripDriveUploadMissing(
        tripId: tripId,
        keyPrefix: 'memory',
        label: label ?? l10n.memoryOpenDrive,
        icon: Icons.folder_open_rounded,
      );
    }
    return Align(
      alignment: Alignment.centerLeft,
      child: AmaterasuButton.secondary(
        key: const Key('memory-drive'),
        icon: Icons.folder_open_rounded,
        label: label ?? l10n.memoryOpenDrive,
        onPressed: () => AmaterasuLinkOpener.openWebLink(
          context,
          url,
          invalidMessage: l10n.commonLinkInvalid,
          failedMessage: l10n.commonLinkOpenFailed,
          copyLabel: l10n.commonLinkCopy,
          launch: launch ?? AmaterasuLinkOpener.defaultLaunch,
        ),
      ),
    );
  }
}

/// "Ricordo di oggi" nei Ricordi, solo nei giorni del viaggio.
class TripEveningMemoryButton extends ConsumerWidget {
  const TripEveningMemoryButton({super.key, required this.tripId, this.today});

  final String tripId;
  final DateTime? today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripProvider(tripId)).asData?.value;
    final n = today ?? DateTime.now();
    final day = DateTime(n.year, n.month, n.day);
    if (trip == null ||
        day.isBefore(_day(trip.startDate)) ||
        day.isAfter(_day(trip.endDate))) {
      return const SizedBox.shrink();
    }
    return Align(
      alignment: Alignment.centerLeft,
      child: AmaterasuButton.secondary(
        key: const Key('memory-evening'),
        icon: Icons.nights_stay_rounded,
        label: AppLocalizations.of(context)!.memoryEveningTitle,
        onPressed: () => showTripEveningMemory(context, tripId, today: today),
      ),
    );
  }

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
}
