// Pagina "Cerca" di Altro (tappa 2): campo, ricerche recenti, filtro per
// sezione e risultati a pagine da 20; dati letti alla prima ricerca e
// tenuti per la sessione ("Aggiorna" li rilegge). Il tocco apre la sezione
// e mette in risalto l'elemento (2b).

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_focus.dart';
import 'package:amaterasutrip/features/trips/sections/widgets/trip_section_header.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_search_parts.dart';
import 'trip_search_recent.dart';
import 'trip_search_results.dart';
import 'trip_search_sources.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_layout.dart';

class TripSearchPage extends ConsumerStatefulWidget {
  const TripSearchPage({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<TripSearchPage> createState() => _TripSearchPageState();
}

class _TripSearchPageState extends ConsumerState<TripSearchPage> {
  final _field = TextEditingController();
  List<String> _recent = const [];
  String? _uid;

  @override
  void initState() {
    super.initState();
    _uid = ref.read(tripSearchUidProvider);
    // Giro 20 (S94): fresh data each time the page opens, no Aggiorna.
    if (amaterasuPuntiMinoriEnabled) {
      ref.invalidate(tripSearchDocsProvider(widget.tripId));
    }
    TripSearchRecent.load(_uid, widget.tripId).then((list) {
      if (mounted) setState(() => _recent = list);
    });
  }

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  void _remember(String query) {
    final list = TripSearchRecent.add(_recent, query);
    setState(() => _recent = list);
    TripSearchRecent.save(_uid, widget.tripId, list);
  }

  void _clearRecent() {
    setState(() => _recent = const []);
    TripSearchRecent.save(_uid, widget.tripId, const []);
  }

  void _open(TripSearchDoc doc) {
    _remember(_field.text);
    // The shared "Vai a": scroll and highlight (a checklist opens).
    if (doc.section.highlights) {
      tripSectionGoTo(
        context,
        route: doc.section.route(widget.tripId, doc.id),
        id: doc.id,
      );
    } else {
      context.go(doc.section.route(widget.tripId, doc.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final query = _field.text.trim();
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      body: SafeArea(
        child: Column(
          children: [
            TripSectionHeader(
              tripId: widget.tripId,
              title: l10n.searchTitle,
              subtitle: amaterasuToolsV2Enabled
                  ? Text(
                      l10n.searchSubtitle,
                      style: const TextStyle(
                        color: AmaterasuColors.textSecondary,
                      ),
                    )
                  : null,
              action: amaterasuPuntiMinoriEnabled
                  ? null
                  : IconButton(
                      key: const Key('search-refresh'),
                      tooltip: l10n.searchRefresh,
                      onPressed: () =>
                          ref.invalidate(tripSearchDocsProvider(widget.tripId)),
                      icon: const Icon(
                        Icons.refresh_rounded,
                        color: AmaterasuColors.textPrimary,
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.md,
                0,
                AmaterasuSpacing.md,
                AmaterasuSpacing.sm,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AmaterasuLayout.listMaxWidth,
                ),
                child: TextField(
                  key: const Key('search-field'),
                  controller: _field,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  onChanged: (_) => setState(() {}),
                  onSubmitted: _remember,
                  decoration: InputDecoration(
                    hintText: l10n.searchHint,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: AppLocalizations.of(context)!.uiClear,
                            key: const Key('search-clear'),
                            onPressed: () => setState(_field.clear),
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AmaterasuLayout.listMaxWidth,
                  ),
                  child: query.isEmpty
                      ? TripSearchStart(
                          recent: _recent,
                          onPick: (q) {
                            _field.text = q;
                            setState(() {});
                          },
                          onClear: _clearRecent,
                        )
                      : TripSearchResults(
                          tripId: widget.tripId,
                          query: query,
                          onOpen: _open,
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
