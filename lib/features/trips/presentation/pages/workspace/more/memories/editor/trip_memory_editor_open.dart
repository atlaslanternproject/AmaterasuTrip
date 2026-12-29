// Apre l'editor di un ricordo (dalla pagina Ricordi e da "Ricordo di oggi"):
// salva con il modulo dei ricordi, dice "Salvato" e restituisce il ricordo
// salvato, così la pagina passa alla sua vista (giro 20, punto 54).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/places/amaterasu_place_providers.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/memories/models/trip_memory.dart';
import 'package:amaterasutrip/features/trips/memories/providers/trip_memories_provider.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_memory_editor.dart';

Future<TripMemory?> showTripMemoryEditor(
  BuildContext context,
  WidgetRef ref, {
  required String tripId,
  TripMemory? initial,
  DateTime? today,
  bool album = false,
}) async {
  final store = ref.read(tripMemoriesStoreProvider);
  final uid = store.currentUid;
  if (uid == null) return null;
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  TripMemory? done;
  final saved = await showTripSectionEditor(
    context,
    TripMemoryEditor(
      tripId: tripId,
      authorUid: uid,
      initial: initial,
      today: today,
      album: album,
      places: ref.read(amaterasuPlaceSearchProvider),
      onSave: (item) async {
        initial == null ? await store.create(item) : await store.update(item);
        done = item;
      },
    ),
  );
  if (!saved) return null;
  showAmaterasuMessageOn(messenger, l10n.sectionsSaved);
  return done;
}
