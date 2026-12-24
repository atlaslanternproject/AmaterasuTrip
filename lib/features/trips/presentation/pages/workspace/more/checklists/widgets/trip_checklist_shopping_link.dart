// Checklist -> Shopping (1.125.0): accanto a una voce "Aggiungi a Shopping"
// apre l'editor dello Shopping già compilato con il testo della voce (e la
// quantità) e salva l'articolo con la sua origine (lista + voce); se la voce
// è già in Shopping mostra "In Shopping" e il tocco apre l'articolo
// evidenziato. Niente creazione automatica. Da Shopping restano "Crea
// spesa" / "Collega spesa" come prima.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_entry_currency.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/checklists/models/trip_checklist.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_permission_table.dart';
import 'package:amaterasutrip/features/trips/providers/trip_can_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/workspace/more/shopping/editor/trip_shopping_editors.dart';
import 'package:amaterasutrip/features/trips/sections/editor/trip_section_editor_frame.dart';
import 'package:amaterasutrip/features/trips/sections/models/trip_section_origin.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:amaterasutrip/features/trips/shopping/models/trip_shopping_item.dart';
import 'package:amaterasutrip/features/trips/shopping/providers/trip_shopping_provider.dart';
import 'package:amaterasutrip/features/trips/stays/providers/trip_stays_context_provider.dart';
import 'package:amaterasutrip/features/trips/tools/search/trip_search_recent.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Checklist entry id -> shopping item id, read once per page.
final tripChecklistShoppingLinksProvider = FutureProvider.autoDispose
    .family<Map<String, String>, String>((ref, tripId) async {
      final items = await ref
          .read(tripShoppingStoreProvider)
          .watch(tripId)
          .first;
      return {
        for (final i in items)
          if (i.origin case final o? when o.section == 'checklists') o.id: i.id,
      };
    });

/// A new shopping item filled from the entry (not saved yet).
TripShoppingItem tripShoppingFromEntry(
  TripChecklist list,
  TripChecklistEntry entry,
  String uid,
) {
  final q = entry.quantity;
  return TripShoppingItem(
    tripId: list.tripId,
    createdByUid: uid,
    name: q != null && q > 1 ? '${entry.text} (x$q)' : entry.text,
    usefulLinks: entry.usefulLinks,
    origin: TripSectionOrigin(
      section: 'checklists',
      id: entry.id,
      parentId: list.id,
    ),
  );
}

class TripChecklistShoppingLink extends ConsumerWidget {
  const TripChecklistShoppingLink({
    super.key,
    required this.list,
    required this.entry,
  });

  final TripChecklist list;
  final TripChecklistEntry entry;

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final tripId = list.tripId;
    final uid = ref.read(tripSearchUidProvider) ?? '';
    final editor = TripShoppingEditor(
      tripId: tripId,
      authorUid: uid,
      memberNames: ref.read(tripStaysMemberNamesProvider(tripId)),
      defaultCurrency:
          amaterasuDefaultEntryCurrency(context) ??
          ref.read(tripStaysTripInfoProvider(tripId))?.currency ??
          'EUR',
      initial: tripShoppingFromEntry(list, entry, uid),
      onSave: (item) => ref.read(tripShoppingStoreProvider).create(item),
    );
    final saved = await showTripSectionEditor(context, editor);
    if (saved) ref.invalidate(tripChecklistShoppingLinksProvider(tripId));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!amaterasuSectionLinksEnabled) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final links = ref
        .watch(tripChecklistShoppingLinksProvider(list.tripId))
        .asData
        ?.value;
    if (links == null) return const SizedBox.shrink();
    final linked = links[entry.id];
    if (linked != null) {
      return TextButton.icon(
        key: Key('checklist-shopping-goto-${entry.id}'),
        onPressed: () => tripSectionGoTo(
          context,
          route: '/trips/${list.tripId}/more/shopping',
          id: linked,
        ),
        icon: const Icon(
          (amaterasuRoundedIconsEnabled
              ? Icons.shopping_bag_rounded
              : Icons.shopping_bag_outlined),
          size: 16,
        ),
        label: Text(l10n.checklistInShopping),
      );
    }
    // Read only (2.1.0): no new Shopping item.
    if (!ref.watch(tripCanProvider((list.tripId, TripAction.addEdit)))) {
      return const SizedBox.shrink();
    }
    return IconButton(
      key: Key('checklist-to-shopping-${entry.id}'),
      tooltip: l10n.checklistAddToShopping,
      iconSize: 20,
      icon: const Icon(
        Icons.add_shopping_cart_rounded,
        color: AmaterasuColors.textMuted,
      ),
      onPressed: () => _add(context, ref),
    );
  }
}
