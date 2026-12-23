// Elenco dei soggiorni (già filtrati e ordinati), centrato, con gli avvisi
// delle notti e delle sovrapposizioni in cima; card grande, compatta o riga
// secondo la vista. Aperta da Cerca o dalla Mappa evidenzia l'alloggio
// segnato per 3 secondi (segno comune delle sezioni, COERENZA D1).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';

import 'package:amaterasutrip/core/links/amaterasu_link_opener.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stay_overlaps.dart';
import 'package:amaterasutrip/features/trips/stays/models/trip_stays_view.dart';
import 'trip_stay_card.dart';
import 'trip_stay_card_v2.dart';
import 'trip_stay_sheet_v2.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_menu.dart';
import 'trip_stay_compact_card.dart';
import 'trip_stay_details_row.dart';
import 'trip_stay_list_row.dart';
import 'trip_stay_quick_actions.dart';
import 'trip_stays_gaps_banner.dart';
import 'trip_stays_overlap_banner.dart';
import 'trip_stays_info_panel.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

part 'trip_stays_list_entry.dart';

class TripStaysList extends ConsumerStatefulWidget {
  const TripStaysList({
    super.key,
    required this.stays,
    required this.guestNameOf,
    required this.canDelete,
    this.onEdit,
    this.onDelete,
    this.footerOf,
    this.expenseOf,
    this.launch,
    this.view = TripStaysView.cards,
    this.today,
    this.uncoveredNights = const [],
    this.totalNights = 0,
  });

  final List<TripStay> stays;
  final String Function(String uid) guestNameOf;
  final bool Function(TripStay stay) canDelete;
  final void Function(TripStay stay)? onEdit;
  final void Function(TripStay stay)? onDelete;
  final Widget? Function(TripStay stay)? footerOf;

  /// Expense as an icon, for the Elenco and Dettagli views.
  final Widget? Function(TripStay stay)? expenseOf;
  final AmaterasuLaunch? launch;
  final TripStaysView view;

  /// "Today" for the free cancellation countdown; tests set it.
  final DateTime? today;

  /// Trip nights without an active stay (all stays, not only the shown).
  final List<DateTime> uncoveredNights;
  final int totalNights;

  @override
  ConsumerState<TripStaysList> createState() => _TripStaysListState();
}

class _TripStaysListState extends ConsumerState<TripStaysList> {
  final _scroll = ScrollController();
  final _focusKey = GlobalKey();
  String? _lit;

  /// Stay in the info panel (giro 2); null: the first one.
  String? _picked;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Highlights the stay marked by Cerca or the Map, if it is shown.
  Future<void> _reveal(String id) async {
    ref.read(tripSectionFocusProvider.notifier).set(null);
    if (!widget.stays.any((s) => s.id == id)) return;
    setState(() => _lit = id);
    await WidgetsBinding.instance.endOfFrame;
    await tripSectionReveal(_scroll, _focusKey);
    await Future<void>.delayed(const Duration(seconds: 3));
    if (mounted && _lit == id) setState(() => _lit = null);
  }

  /// The stay shown in the panel: the chosen one or the first.
  TripStay? get _shown =>
      widget.stays.where((s) => s.id == _picked).firstOrNull ??
      widget.stays.firstOrNull;

  bool get _panel =>
      amaterasuInfoPanelV2Enabled && AmaterasuInfoLayout.shows(context);

  Widget _marked(TripStay? stay, Widget child) {
    if (_panel && stay != null) {
      child = GestureDetector(
        key: Key('stays-pick-${stay.id}'),
        onTap: () => setState(() => _picked = stay.id),
        child: child,
      );
    }
    final on =
        stay != null && (stay.id == _lit || (_panel && stay.id == _shown?.id));
    return !on
        ? child
        : DecoratedBox(
            key: _focusKey,
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AmaterasuRadius.legacy18),
              border: Border.all(color: AmaterasuColors.primary, width: 2),
            ),
            child: child,
          );
  }

  @override
  Widget build(BuildContext context) {
    final focus = ref.watch(tripSectionFocusProvider);
    if (focus != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && ref.read(tripSectionFocusProvider) == focus) {
          _reveal(focus);
        }
      });
    }
    final w = widget;
    final stays = w.stays;
    final view = w.view;
    final overlaps = TripStayOverlaps.pairs(stays);

    final list = Align(
      alignment: AmaterasuLayout.listAlignment,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AmaterasuLayout.listMaxWidth,
        ),
        child: ListView.separated(
          key: const Key('stays-list'),
          controller: _scroll,
          padding: const EdgeInsets.fromLTRB(
            AmaterasuSpacing.md,
            AmaterasuSpacing.xs,
            AmaterasuSpacing.md,
            AmaterasuSpacing.xl,
          ),
          itemCount: stays.length + 1,
          separatorBuilder: (_, index) => SizedBox(
            height: index == 0 ? 0 : (view == TripStaysView.details ? 8 : 12),
          ),
          itemBuilder: (context, index) => _marked(
            index == 0 ? null : stays[index - 1],
            Builder(
              builder: (context) {
                if (index == 0) {
                  return Column(
                    children: [
                      TripStaysGapsBanner(
                        nights: w.uncoveredNights,
                        totalNights: w.totalNights,
                      ),
                      TripStaysOverlapBanner(pairs: overlaps),
                    ],
                  );
                }
                return _entry(stays[index - 1]);
              },
            ),
          ),
        ),
      ),
    );
    if (!_panel) return list;
    return TripStaysInfoPanel(
      list: list,
      shown: _shown,
      canDelete: w.canDelete,
      guestNameOf: w.guestNameOf,
      onEdit: w.onEdit,
      onDelete: w.onDelete,
      footerOf: w.footerOf,
      launch: w.launch,
    );
  }
}
