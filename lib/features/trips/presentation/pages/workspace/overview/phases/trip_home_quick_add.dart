// Home del viaggio, fase "Durante": la spesa e la nota aperte dai pulsanti
// rapidi (stesso aspetto della pagina Spese e lo stesso modulo delle Note).
// Spostate qui da trip_home_during_tiles.dart per tenerlo corto.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/budget/v2/spese_v2_create.dart';
import 'package:amaterasutrip/features/trips/notes/providers/trip_notes_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/notes/editor/trip_note_editor.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

Future<void> tripHomeAddExpense(
  BuildContext context,
  WidgetRef ref,
  String tripId,
) async {
  final api = ref.read(tripStaysBudgetApiProvider(tripId));
  final currency =
      amaterasuDefaultEntryCurrency(context) ?? await api.tripCurrency();
  if (!context.mounted) return;
  await showDialog<bool>(
    context: context,
    // Same look as on the expenses page.
    builder: (dialogContext) => Theme(
      data: Theme.of(dialogContext).copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AmaterasuColors.accentBudget,
          brightness: Brightness.dark,
        ),
      ),
      child: speseV2CreateDialog(api: api, currency: currency),
    ),
  );
}

Future<void> tripHomeAddNote(
  BuildContext context,
  WidgetRef ref,
  String tripId,
) async {
  final store = ref.read(tripNotesStoreProvider);
  final uid = store.currentUid;
  if (uid == null) return;
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final saved = await showTripSectionEditor(
    context,
    TripNoteEditor(tripId: tripId, authorUid: uid, onSave: store.create),
  );
  if (saved) {
    showAmaterasuMessageOn(messenger, l10n.sectionsSaved);
  }
}
