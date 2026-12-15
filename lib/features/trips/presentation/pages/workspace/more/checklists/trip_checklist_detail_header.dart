// Parte di trip_checklist_detail_page.dart: intestazione con indietro,
// titolo della lista e menu delle azioni; con amaterasuSectionsV2Enabled
// la Valigia del ritorno (tavola ChecklistDopo) ha le sue righe in più.

part of 'trip_checklist_detail_page.dart';

extension _TripChecklistDetailHeader on _TripChecklistDetailPageState {
  bool _return(TripChecklist list) =>
      amaterasuSectionsV2Enabled && tripChecklistIsReturn(list);

  Widget _header(
    TripChecklist? list,
    AppLocalizations l10n,
    String? Function(String?) nameOf,
  ) => Padding(
    padding: const EdgeInsets.fromLTRB(
      AmaterasuSpacing.sm2,
      AmaterasuSpacing.sm2,
      AmaterasuSpacing.sm,
      AmaterasuSpacing.sm,
    ),
    child: Row(
      children: [
        IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: () =>
              context.go('/trips/${widget.tripId}/more/checklists'),
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AmaterasuColors.textPrimary,
          ),
        ),
        Expanded(
          child: Text(
            list?.title ?? l10n.checklistTitle,
            style: const TextStyle(
              color: AmaterasuColors.textPrimary,
              fontSize: AmaterasuTextSize.number,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (list != null) _menu(list, l10n, nameOf),
      ],
    ),
  );
}
