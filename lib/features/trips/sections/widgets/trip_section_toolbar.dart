// Barra sopra l'elenco di una sezione: la barra dei filtri condivisa degli
// alloggi (pulsante "Filtri" con conteggio, pannello, "Azzera filtri") e il
// selettore della vista, ricordata sul dispositivo.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_bar.dart';
import 'package:amaterasutrip/core/widgets/filters/amaterasu_filter_sheet.dart';
import '../models/trip_section_view.dart';
import 'trip_section_view_selector.dart';

export 'trip_section_view_memory.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_fit_row.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

/// One group of choices; [selected] is the code of the chosen option and
/// the first option is the default ("all" or the default order).
class TripSectionFilterGroup {
  const TripSectionFilterGroup({
    required this.id,
    required this.title,
    required this.options,
    required this.selected,
    required this.onSelected,
    this.isSort = false,
  });

  final String id;
  final String title;
  final List<(String, String)> options;
  final String selected;
  final ValueChanged<String> onSelected;

  /// Order groups are not counted as filters and show next to the button.
  final bool isSort;

  bool get isActive => !isSort && selected != options.first.$1;
}

class TripSectionToolbar extends StatefulWidget {
  const TripSectionToolbar({
    super.key,
    required this.keyPrefix,
    required this.groups,
    required this.view,
    required this.onView,
    required this.onClear,
    this.shown,
    this.total,
    this.listLabel,
    this.views,
  });

  /// Al posto di Card / Elenco (blocco D: Ricordi Diario / Foto, Checklist
  /// Prima / Dopo).
  final Widget? views;

  /// Nome della vista Elenco (vedi TripSectionViewSelector.listLabel).
  final String? listLabel;

  final String keyPrefix;
  final List<TripSectionFilterGroup> groups;
  final TripSectionView view;
  final ValueChanged<TripSectionView> onView;

  /// Removes every filter and keeps the order.
  final VoidCallback onClear;
  final int? shown;
  final int? total;

  @override
  State<TripSectionToolbar> createState() => _TripSectionToolbarState();
}

class _TripSectionToolbarState extends State<TripSectionToolbar> {
  /// Latest groups, so the open sheet shows the current choices.
  late final _groups = ValueNotifier(widget.groups);

  @override
  void didUpdateWidget(TripSectionToolbar oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _groups.value = widget.groups;
    });
  }

  @override
  void dispose() {
    _groups.dispose();
    super.dispose();
  }

  List<AmaterasuFilterGroup> _sheetGroups(
    List<TripSectionFilterGroup> groups,
  ) => [
    for (final group in groups)
      AmaterasuFilterGroup(group.title, [
        for (final (code, label) in group.options)
          AmaterasuFilterOption(
            key: '${widget.keyPrefix}-filter-${group.id}-$code',
            label: label,
            selected: group.selected == code,
            onTap: () => group.onSelected(code),
          ),
      ]),
  ];

  void _open() => showAmaterasuFilterSheet<List<TripSectionFilterGroup>>(
    context,
    keyPrefix: widget.keyPrefix,
    initial: _groups.value,
    listenable: _groups,
    onChanged: (_) {},
    isActive: (groups) => groups.any((g) => g.isActive),
    cleared: (groups) {
      widget.onClear();
      return groups;
    },
    groupsOf: (groups, _) => _sheetGroups(groups),
  );

  @override
  Widget build(BuildContext context) {
    final groups = widget.groups;
    final sort = groups.where((g) => g.isSort).firstOrNull;
    String? sortLabel;
    if (sort != null) {
      sortLabel = sort.options
          .where((o) => o.$1 == sort.selected)
          .map((o) => o.$2)
          .firstOrNull;
    }
    return Align(
      alignment: AmaterasuLayout.listAlignment,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.listMaxWidth,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            0,
            AmaterasuSpacing.md,
            AmaterasuSpacing.legacy10,
          ),
          child: amaterasuHeaderViewSwitchEnabled
              ? _oneRow(sortLabel)
              : Flex(
                  // Step 6g: "Filtri" on the left and Card / Elenco on the right,
                  // in one row (amaterasuHeaderViewSwitchEnabled).
                  direction: amaterasuHeaderViewSwitchEnabled
                      ? Axis.horizontal
                      : Axis.vertical,
                  crossAxisAlignment: amaterasuHeaderViewSwitchEnabled
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  children: [
                    if (groups.isNotEmpty)
                      amaterasuHeaderViewSwitchEnabled
                          ? Expanded(child: _filterBar(sortLabel))
                          : _filterBar(sortLabel)
                    else if (amaterasuHeaderViewSwitchEnabled)
                      const Spacer(),
                    _views,
                  ],
                ),
        ),
      ),
    );
  }

  Widget get _views =>
      widget.views ??
      TripSectionViewSelector(
        keyPrefix: widget.keyPrefix,
        view: widget.view,
        onChanged: widget.onView,
        listLabel: widget.listLabel,
        compact: amaterasuFiltriRigaEnabled,
      );

  /// Step 6g: "Filtri" on the left and Card / Elenco on the right, in one
  /// row; lancio 2.0.0: Card / Elenco go below when "Filtri" would not fit.
  Widget _oneRow(String? sortLabel) => AmaterasuFitRow(
    // Giro 11 (D1): Card / Elenco become icons before going below.
    squeezeEnd: amaterasuFiltriRigaEnabled,
    start: widget.groups.isNotEmpty
        ? _filterBar(sortLabel)
        : const SizedBox.shrink(),
    end: _views,
  );

  Widget _filterBar(String? sortLabel) {
    final groups = widget.groups;
    return AmaterasuFilterBar(
      keyPrefix: widget.keyPrefix,
      activeCount: groups.where((g) => g.isActive).length,
      shown: widget.shown,
      total: widget.total,
      sortLabel: sortLabel,
      onOpen: _open,
      onClear: widget.onClear,
      padding: amaterasuHeaderViewSwitchEnabled
          ? EdgeInsets.zero
          : const EdgeInsets.only(bottom: AmaterasuSpacing.sm),
    );
  }
}
