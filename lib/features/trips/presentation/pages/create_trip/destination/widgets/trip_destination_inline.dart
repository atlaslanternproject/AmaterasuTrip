// Destinazione dentro i passi del Nuovo viaggio (ottavo giro, blocco A,
// amaterasuNuovoViaggioEnabled): campo di ricerca e risultati senza uscire
// dal popup. Se Google non risponde, Hikari lo dice e si scrive la
// destinazione a mano: il viaggio si crea lo stesso, senza coordinate.

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/mascot/amaterasu_hikari_note.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import '../models/trip_destination.dart';
import '../services/destination_places_service.dart';
import 'destination_search_field.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';

class TripDestinationInline extends StatefulWidget {
  const TripDestinationInline({
    super.key,
    required this.keyPrefix,
    required this.onPicked,
    this.service = const DestinationPlacesService(),
  });

  final String keyPrefix;
  final ValueChanged<TripDestination> onPicked;
  final DestinationPlacesService service;

  @override
  State<TripDestinationInline> createState() => _TripDestinationInlineState();
}

class _TripDestinationInlineState extends State<TripDestinationInline> {
  final _search = TextEditingController();
  final _manual = TextEditingController();
  Timer? _debounce;
  List<DestinationPrediction> _results = const [];
  bool _busy = false, _failed = false, _writeByHand = false;

  String get _lang => Localizations.localeOf(context).languageCode;

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    _manual.dispose();
    super.dispose();
  }

  void _changed(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () => _find(text));
  }

  Future<void> _find(String text) async {
    setState(() => _busy = true);
    try {
      final found = await widget.service.search(text, languageCode: _lang);
      if (!mounted || text != _search.text) return;
      setState(() {
        _results = found;
        _busy = false;
        _failed = false;
      });
    } catch (_) {
      if (mounted) setState(() => _fail());
    }
  }

  void _fail() {
    _busy = false;
    _failed = true;
    _results = const [];
    if (_manual.text.isEmpty) _manual.text = _search.text.trim();
  }

  Future<void> _pick(DestinationPrediction p) async {
    setState(() => _busy = true);
    try {
      final place = await widget.service.getDetails(
        p.placeId,
        languageCode: _lang,
      );
      if (mounted) widget.onPicked(place);
    } catch (_) {
      if (mounted) setState(() => _fail());
    }
  }

  Widget _result(String p, DestinationPrediction r) => ListTile(
    key: Key('$p-result-${r.placeId}'),
    contentPadding: EdgeInsets.zero,
    leading: const Icon(
      Icons.place_rounded,
      color: AmaterasuColors.accentBudget,
    ),
    title: Text(r.primaryText, maxLines: 1),
    subtitle: r.secondaryText.isEmpty
        ? null
        : Text(r.secondaryText, maxLines: 1, overflow: TextOverflow.ellipsis),
    onTap: () => _pick(r),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final p = widget.keyPrefix;
    final byHand = _failed || _writeByHand;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!byHand) ...[
          DestinationSearchField(
            controller: _search,
            hint: l10n.createTripSearchPlace,
            onChanged: _changed,
          ),
          if (_busy) const LinearProgressIndicator(minHeight: 2),
          // Nono giro, blocco D: at most about four rows, the rest scrolls.
          if (amaterasuBordiLancioEnabled && _results.isNotEmpty)
            ConstrainedBox(
              key: Key('$p-results'),
              constraints: const BoxConstraints(maxHeight: 4 * 60),
              child: ListView(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                children: [for (final r in _results.take(6)) _result(p, r)],
              ),
            )
          else
            for (final r in _results.take(6))
              ListTile(
                key: Key('$p-result-${r.placeId}'),
                contentPadding: EdgeInsets.zero,
                leading: const Icon(
                  Icons.place_rounded,
                  color: AmaterasuColors.accentBudget,
                ),
                title: Text(r.primaryText, maxLines: 1),
                subtitle: r.secondaryText.isEmpty
                    ? null
                    : Text(
                        r.secondaryText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                onTap: () => _pick(r),
              ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              key: Key('$p-by-hand'),
              onPressed: () => setState(() {
                _writeByHand = true;
                _manual.text = _search.text.trim();
              }),
              child: Text(l10n.createTripManualOpen),
            ),
          ),
        ] else ...[
          if (_failed) ...[
            AmaterasuHikariNote(
              text: l10n.createTripManualHikari,
              mood: HikariMoods.networkError,
            ),
            const SizedBox(height: AmaterasuSpacing.md),
          ],
          TextField(
            key: Key('$p-manual'),
            controller: _manual,
            autofocus: true,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(labelText: l10n.createTripManualField),
            style: const TextStyle(fontSize: AmaterasuTextSize.body),
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          Align(
            alignment: Alignment.centerRight,
            child: AmaterasuButton.secondary(
              key: Key('$p-manual-use'),
              label: l10n.createTripManualUse,
              onPressed: _manual.text.trim().isEmpty
                  ? null
                  : () => widget.onPicked(
                      TripDestination.manual(_manual.text.trim()),
                    ),
            ),
          ),
        ],
      ],
    );
  }
}
