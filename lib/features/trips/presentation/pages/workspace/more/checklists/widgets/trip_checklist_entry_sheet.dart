// Modifica di una voce della checklist nel pannello condiviso: testo,
// categoria, quantità, assegnatario (username) ed eliminazione con doppia
// conferma. Restituisce la voce cambiata, "elimina" oppure niente.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_use_folder_button.dart';

import 'package:amaterasutrip/core/links/amaterasu_links_field.dart';

import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_sheet.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist_codec.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_chips.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

/// Result of the sheet: the edited entry, or [delete] true.
typedef TripChecklistEntryEdit = ({TripChecklistEntry? entry, bool delete});

Future<TripChecklistEntryEdit?> showTripChecklistEntrySheet(
  BuildContext context, {
  required TripChecklistEntry entry,
  required List<String> categories,
  required Map<String, String> memberNames,
  String? tripId,
}) => showAmaterasuSheet<TripChecklistEntryEdit>(
  context,
  builder: (_) => _EntrySheet(
    tripId: tripId,
    entry: entry,
    categories: categories,
    memberNames: memberNames,
  ),
);

class _EntrySheet extends StatefulWidget {
  const _EntrySheet({
    required this.entry,
    required this.categories,
    required this.memberNames,
    this.tripId,
  });

  /// Giro 20 (punto 55): "Usa la cartella del Drive" (trip folder).
  final String? tripId;
  final TripChecklistEntry entry;
  final List<String> categories;
  final Map<String, String> memberNames;

  @override
  State<_EntrySheet> createState() => _EntrySheetState();
}

class _EntrySheetState extends State<_EntrySheet> {
  late final _text = TextEditingController(text: widget.entry.text);
  late final _quantity = TextEditingController(
    text: widget.entry.quantity?.toString() ?? '',
  );
  late String _category = widget.entry.category;
  // Not shown (decision 01/12/2026): kept as saved.
  late final String? _assignee = widget.entry.assigneeUid;
  late final _links = AmaterasuLinksDraft(
    widget.entry.usefulLinks,
    max: TripChecklistCodec.entryLinksMax,
  );

  @override
  void dispose() {
    _text.dispose();
    _quantity.dispose();
    _links.dispose();
    super.dispose();
  }

  void _save() {
    final quantity = int.tryParse(_quantity.text.trim());
    final entry = widget.entry.copyWith(
      text: _text.text.trim(),
      category: _category,
      quantity: quantity,
      clearQuantity: quantity == null,
      assigneeUid: _assignee,
      clearAssignee: _assignee == null,
      usefulLinks: _links.links,
    );
    if (TripChecklistCodec.entryProblems(entry).isNotEmpty) return;
    Navigator.pop<TripChecklistEntryEdit>(context, (
      entry: entry,
      delete: false,
    ));
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await confirmAmaterasuAction(
      context,
      title: l10n.checklistDeleteEntry,
      body: widget.entry.text,
      confirmLabel: l10n.sectionsDelete,
      destructive: true,
      keyPrefix: 'checklist-entry-delete',
    );
    if (ok && mounted) {
      Navigator.pop<TripChecklistEntryEdit>(context, (
        entry: null,
        delete: true,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.legacy20,
        AmaterasuSpacing.sm,
        AmaterasuSpacing.legacy20,
        AmaterasuSpacing.legacy20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            key: const Key('checklist-entry-text'),
            controller: _text,
            maxLength: TripChecklistCodec.textMax,
            decoration: InputDecoration(labelText: l10n.checklistEntry),
          ),
          TextField(
            key: const Key('checklist-entry-quantity'),
            controller: _quantity,
            keyboardType: TextInputType.number,
            maxLength: 3,
            decoration: InputDecoration(labelText: l10n.packingQuantity),
          ),
          Text(l10n.sectionsFilterCategory),
          const SizedBox(height: AmaterasuSpacing.legacy6),
          TripSectionChoices<String>(
            keyPrefix: 'checklist-entry-category',
            values: widget.categories,
            codeOf: (c) => c,
            labelOf: (c) => c,
            selected: _category,
            onChanged: (c) => setState(() => _category = c ?? _category),
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          Text(l10n.commonUsefulLinks),
          const SizedBox(height: AmaterasuSpacing.legacy6),
          AmaterasuLinksField(
            keyPrefix: 'checklist-entry',
            draft: _links,
            onChanged: () => setState(() {}),
          ),
          if (widget.tripId case final trip?)
            TripDriveUseFolderButton(
              tripId: trip,
              keyPrefix: 'checklist-entry',
              path: () => const [],
              links: () => _links.links,
              onLink: (link) {
                final ok = _links.put(link);
                if (ok) setState(() {});
                return ok;
              },
            ),
          const SizedBox(height: AmaterasuSpacing.legacy20),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: 8,
            runSpacing: 8,
            children: [
              AmaterasuButton.destructive(
                key: const Key('checklist-entry-remove'),
                label: l10n.sectionsDelete,
                onPressed: _delete,
              ),
              AmaterasuButton.primary(
                key: const Key('checklist-entry-save'),
                label: l10n.sectionsSave,
                onPressed: _save,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
