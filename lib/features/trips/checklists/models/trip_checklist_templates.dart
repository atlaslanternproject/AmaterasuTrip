// Modelli pronti delle checklist: Valigia, Documenti, Prima di partire,
// Prima di uscire di casa, Farmaci e igiene, Elettronica, Vuota; con
// amaterasuSectionsV2Enabled anche Dopo il viaggio e Valigia del ritorno
// (liste "Dopo"). Testi in lib/l10n (voci separate da "|").

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_checklist.dart';

class TripChecklistTemplate {
  const TripChecklistTemplate(this.code, this.title, this.groups);

  final String code;
  final String title;

  /// (category, items) in order.
  final List<(String, List<String>)> groups;

  /// A new list from this template; entry ids are short and readable.
  TripChecklist build({
    required String tripId,
    required String authorUid,
    required String title,
    required bool isPrivate,
  }) {
    final entries = <String, TripChecklistEntry>{};
    for (final (category, items) in groups) {
      for (final (index, text) in items.indexed) {
        final id = 'e${entries.length + 1}';
        entries[id] = TripChecklistEntry(
          id: id,
          text: text,
          category: category,
          order: index,
        );
      }
    }
    return TripChecklist(
      tripId: tripId,
      createdByUid: authorUid,
      title: title,
      isPrivate: isPrivate,
      template: code,
      categories: [for (final (category, _) in groups) category],
      entries: entries,
    );
  }
}

abstract final class TripChecklistTemplates {
  /// Modelli delle liste "Dopo" (blocco D, tavola Checklist).
  static const afterCodes = {'afterTrip', 'returnPacking'};

  static bool isAfter(TripChecklist list) => afterCodes.contains(list.template);

  /// "Valigia del ritorno": copia di [packing] (stesse voci e stessi id,
  /// da spuntare di nuovo); la Valigia resta com'è.
  static TripChecklist returnFrom(
    TripChecklist packing, {
    required String tripId,
    required String authorUid,
    required String title,
    required bool isPrivate,
  }) => TripChecklist(
    tripId: tripId,
    createdByUid: authorUid,
    title: title,
    isPrivate: isPrivate,
    template: 'returnPacking',
    categories: packing.categories,
    entries: {
      for (final e in packing.entries.entries)
        e.key: e.value.copyWith(done: false),
    },
  );

  /// La Valigia del viaggio da cui copiare (la prima con modello packing).
  static TripChecklist? packingOf(List<TripChecklist> lists) =>
      lists.where((l) => l.template == 'packing').firstOrNull;

  static List<String> _split(String items) => [
    for (final item in items.split('|'))
      if (item.trim().isNotEmpty) item.trim(),
  ];

  static List<TripChecklistTemplate> all(AppLocalizations l10n) => [
    TripChecklistTemplate('packing', l10n.checklistTplPacking, [
      (l10n.checklistCatClothes, _split(l10n.checklistItemsClothes)),
      (l10n.checklistCatBathroom, _split(l10n.checklistItemsBathroom)),
      (l10n.checklistCatAccessories, _split(l10n.checklistItemsAccessories)),
    ]),
    TripChecklistTemplate('documents', l10n.checklistTplDocuments, [
      (l10n.checklistCatDocuments, _split(l10n.checklistItemsDocuments)),
    ]),
    TripChecklistTemplate('beforeTrip', l10n.checklistTplBeforeTrip, [
      (l10n.checklistCatTodo, _split(l10n.checklistItemsBeforeTrip)),
    ]),
    TripChecklistTemplate('leavingHome', l10n.checklistTplLeavingHome, [
      (l10n.checklistCatHome, _split(l10n.checklistItemsLeavingHome)),
    ]),
    TripChecklistTemplate('health', l10n.checklistTplHealth, [
      (l10n.checklistCatMedicines, _split(l10n.checklistItemsMedicines)),
      (l10n.checklistCatHygiene, _split(l10n.checklistItemsHygiene)),
    ]),
    TripChecklistTemplate('electronics', l10n.checklistTplElectronics, [
      (l10n.checklistCatElectronics, _split(l10n.checklistItemsElectronics)),
    ]),
    if (amaterasuSectionsV2Enabled) ...[
      TripChecklistTemplate('afterTrip', l10n.checklistTplAfterTrip, [
        (l10n.checklistCatTodo, _split(l10n.checklistItemsAfterTrip)),
      ]),
      TripChecklistTemplate(
        'returnPacking',
        l10n.checklistTplReturnPacking,
        const [],
      ),
    ],
    TripChecklistTemplate('empty', l10n.checklistTplEmpty, const []),
  ];
}
