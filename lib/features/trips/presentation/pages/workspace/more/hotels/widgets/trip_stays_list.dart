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
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_menu.dart';
import 'trip_stay_compact_card.dart';
import 'trip_stay_details_row.dart';
import 'trip_stay_quick_actions.dart';
import 'trip_stays_gaps_banner.dart';
import 'trip_stays_overlap_banner.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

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

  Widget _marked(TripStay? stay, Widget child) => stay?.id != _lit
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
    final onEdit = w.onEdit;
    final onDelete = w.onDelete;
    final view = w.view;
    final launch = w.launch;
    final today = w.today;
    final canDelete = w.canDelete;
    final guestNameOf = w.guestNameOf;
    final footerOf = w.footerOf;
    final expenseOf = w.expenseOf;
    final uncoveredNights = w.uncoveredNights;
    final overlaps = TripStayOverlaps.pairs(stays);

    return Align(
      alignment: Alignment.topCenter,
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
                        nights: uncoveredNights,
                        totalNights: w.totalNights,
                      ),
                      TripStaysOverlapBanner(pairs: overlaps),
                    ],
                  );
                }
                final stay = stays[index - 1];
                final edit = onEdit == null ? null : () => onEdit(stay);
                final remove = onDelete == null ? null : () => onDelete(stay);
                final actions = TripStayQuickActions(
                  stay: stay,
                  expense: expenseOf?.call(stay),
                  onEdit: edit,
                  launch: launch,
                  menu: TripSectionMenu(
                    keyPrefix: 'stay',
                    id: stay.id,
                    onDelete: canDelete(stay) ? remove : null,
                    dense: true,
                  ),
                );
                if (view == TripStaysView.list) {
                  return TripStayCompactCard(
                    stay: stay,
                    actions: actions,
                    today: today,
                  );
                }
                if (view == TripStaysView.details) {
                  return TripStayDetailsRow(
                    stay: stay,
                    actions: actions,
                    today: today,
                  );
                }
                return TripStayCard(
                  stay: stay,
                  guestNames: stay.guestUids.map(guestNameOf).toList(),
                  canDelete: canDelete(stay),
                  onEdit: onEdit == null ? null : () => onEdit(stay),
                  onDelete: onDelete == null ? null : () => onDelete(stay),
                  footer: footerOf?.call(stay),
                  launch: launch,
                  today: today,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
