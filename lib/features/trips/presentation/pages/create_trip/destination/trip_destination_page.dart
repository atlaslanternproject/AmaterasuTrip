// Pagina di scelta della destinazione: ricerca e mappa del mondo.

import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'dart:async';

import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'models/trip_destination.dart';
import 'services/destination_places_service.dart';
import 'widgets/destination_result_card.dart';
import 'widgets/destination_search_field.dart';
import 'widgets/destination_world_map.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';

class TripDestinationPage extends StatefulWidget {
  const TripDestinationPage({
    super.key,
    this.initialDestination,
    this.initial,
    this.citiesOnly = false,
  });

  final String? initialDestination;

  /// Giro 20 (punto 37): the place already chosen; the page opens on it.
  final TripDestination? initial;

  /// Giro 20 (punto 36): another city: cursor in the field, only cities.
  final bool citiesOnly;

  @override
  State<TripDestinationPage> createState() => _TripDestinationPageState();
}

class _TripDestinationPageState extends State<TripDestinationPage> {
  static const Color _backgroundColor = AmaterasuColors.page;
  static const Color _creamColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;
  static const Color _accentColor = AmaterasuColors.accentFlame;
  static const Color _surfaceColor = AmaterasuColors.surfaceNeutral;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _disabledColor = AmaterasuLegacySurfaces.cFF3A302B;

  final TextEditingController _searchController = TextEditingController();

  final DestinationPlacesService _placesService =
      const DestinationPlacesService();

  Timer? _debounce;

  List<DestinationPrediction> _predictions = const [];

  TripDestination? _selectedDestination;

  bool _searching = false;
  bool _loadingDetails = false;
  bool _resolvingMapTap = false;

  bool _hasError = false;
  bool _noPlaceAtMapPoint = false;

  String get _languageCode => Localizations.localeOf(context).languageCode;

  @override
  void initState() {
    super.initState();

    final initialDestination = widget.initialDestination?.trim();

    if (initialDestination != null && initialDestination.isNotEmpty) {
      _searchController.text = initialDestination;
    }
    final initial = widget.initial;
    if (amaterasuModuliChiariEnabled && initial != null) {
      _selectedDestination = initial;
      _searchController.text = initial.displayName;
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();

    final query = value.trim();

    // Cost rules: at least 3 characters and a pause while typing.
    if (query.length < 3) {
      setState(() {
        _predictions = const [];
        _searching = false;
        _hasError = false;
        _noPlaceAtMapPoint = false;
      });

      return;
    }

    _debounce = Timer(const Duration(milliseconds: 600), () => _search(query));
  }

  Future<void> _search(String query) async {
    setState(() {
      _searching = true;
      _hasError = false;
      _noPlaceAtMapPoint = false;
    });

    try {
      final results = await _placesService.search(
        query,
        languageCode: _languageCode,
        citiesOnly: widget.citiesOnly,
      );

      if (!mounted || query != _searchController.text.trim()) {
        return;
      }

      setState(() {
        _predictions = results;
        _searching = false;
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _predictions = const [];
        _searching = false;
        _hasError = true;
      });
    }
  }

  Future<void> _selectPrediction(DestinationPrediction prediction) async {
    setState(() {
      _loadingDetails = true;
      _hasError = false;
      _noPlaceAtMapPoint = false;
    });

    try {
      final destination = await _placesService.getDetails(
        prediction.placeId,
        languageCode: _languageCode,
      );

      if (!mounted) {
        return;
      }

      _applyDestination(destination);
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _loadingDetails = false;
        _hasError = true;
      });
    }
  }

  Future<void> _selectMapPoint(LatLng point) async {
    FocusScope.of(context).unfocus();

    setState(() {
      _resolvingMapTap = true;
      _predictions = const [];
      _hasError = false;
      _noPlaceAtMapPoint = false;
    });

    try {
      final destination = await _placesService.reverseGeocode(
        latitude: point.latitude,
        longitude: point.longitude,
        languageCode: _languageCode,
      );

      if (!mounted) {
        return;
      }

      _applyDestination(destination);
    } on PlatformException catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _resolvingMapTap = false;

        if (error.code == 'NO_DESTINATION_AT_POINT') {
          _noPlaceAtMapPoint = true;
        } else {
          _hasError = true;
        }
      });
    } catch (_) {
      if (!mounted) {
        return;
      }

      setState(() {
        _resolvingMapTap = false;
        _hasError = true;
      });
    }
  }

  void _applyDestination(TripDestination destination) {
    setState(() {
      _selectedDestination = destination;
      _loadingDetails = false;
      _resolvingMapTap = false;
      _predictions = const [];
      _hasError = false;
      _noPlaceAtMapPoint = false;

      _searchController.text = destination.displayName;

      _searchController.selection = TextSelection.collapsed(
        offset: _searchController.text.length,
      );
    });

    FocusScope.of(context).unfocus();
  }

  void _confirmDestination() {
    final destination = _selectedDestination;

    if (destination == null) {
      return;
    }

    Navigator.of(context).pop(destination);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final destination = _selectedDestination;

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        backgroundColor: _backgroundColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded, color: _creamColor),
        ),
        title: Text(
          l10n.destinationPickerTitle,
          style: const TextStyle(
            color: _creamColor,
            fontSize: AmaterasuTextSize.number,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AmaterasuSpacing.legacy20,
                  AmaterasuSpacing.legacy10,
                  AmaterasuSpacing.legacy20,
                  AmaterasuSpacing.lg,
                ),
                children: [
                  DestinationSearchField(
                    controller: _searchController,
                    hint: l10n.destinationPickerSearchHint,
                    onChanged: _onSearchChanged,
                    autofocus:
                        amaterasuModuliChiariEnabled && widget.citiesOnly,
                  ),
                  const SizedBox(height: AmaterasuSpacing.legacy18),

                  DestinationWorldMap(
                    // Giro 20 (S107): words, not capitals.
                    label: amaterasuPuntiMinoriEnabled
                        ? l10n.destinationPickerMapLabelK
                        : l10n.destinationPickerMapLabel,
                    latitude: destination?.latitude,
                    longitude: destination?.longitude,
                    isResolvingLocation: _resolvingMapTap,
                    onMapTap: _selectMapPoint,
                  ),

                  const SizedBox(height: AmaterasuSpacing.legacy18),

                  if (_searching || _loadingDetails)
                    const Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: AmaterasuSpacing.legacy18,
                      ),
                      child: Center(child: AmaterasuLoader()),
                    ),

                  if (_hasError || _noPlaceAtMapPoint)
                    Container(
                      padding: const EdgeInsets.all(AmaterasuSpacing.legacy14),
                      decoration: BoxDecoration(
                        color: _surfaceColor,
                        borderRadius: BorderRadius.circular(
                          AmaterasuRadius.md2,
                        ),
                        border: Border.all(
                          color: _accentColor.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.error_outline_rounded,
                            color: _accentColor,
                          ),
                          const SizedBox(width: AmaterasuSpacing.legacy10),
                          Expanded(
                            child: Text(
                              _noPlaceAtMapPoint
                                  ? l10n.destinationMapNoPlace
                                  : l10n.destinationGenericError,
                              style: const TextStyle(
                                color: _secondaryTextColor,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  if (!_searching &&
                      !_loadingDetails &&
                      !_resolvingMapTap &&
                      !_hasError &&
                      !_noPlaceAtMapPoint &&
                      _searchController.text.trim().length >= 2 &&
                      _predictions.isEmpty &&
                      destination == null)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AmaterasuSpacing.legacy18,
                      ),
                      child: Text(
                        l10n.destinationPickerNoResults,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: _secondaryTextColor),
                      ),
                    ),

                  if (_predictions.isNotEmpty)
                    ..._predictions.map(
                      (prediction) => Padding(
                        padding: const EdgeInsets.only(
                          bottom: AmaterasuSpacing.legacy10,
                        ),
                        child: DestinationResultCard(
                          flag: '',
                          title: prediction.primaryText,
                          subtitle: prediction.secondaryText,
                          isSelected: false,
                          onTap: () => _selectPrediction(prediction),
                        ),
                      ),
                    ),

                  if (destination != null) ...[
                    Container(
                      padding: const EdgeInsets.all(AmaterasuSpacing.md),
                      decoration: BoxDecoration(
                        color: _surfaceColor,
                        borderRadius: BorderRadius.circular(
                          AmaterasuRadius.legacy18,
                        ),
                        border: Border.all(
                          color: _accentColor.withValues(alpha: 0.65),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: _accentColor.withValues(alpha: 0.08),
                            blurRadius: 22,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: _accentColor.withValues(alpha: 0.10),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: _accentColor.withValues(alpha: 0.45),
                              ),
                            ),
                            // Giro 20 (D2): flags are not drawn on
                            // Windows; a neutral icon, never a black box.
                            child:
                                destination.flagEmoji.isNotEmpty &&
                                    !amaterasuPuntiMinoriEnabled
                                ? Text(
                                    destination.flagEmoji,
                                    style: const TextStyle(
                                      fontSize: AmaterasuTextSize.legacy25,
                                    ),
                                  )
                                : const Icon(
                                    Icons.location_on_rounded,
                                    color: _accentColor,
                                  ),
                          ),
                          const SizedBox(width: AmaterasuSpacing.legacy14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  destination.displayName,
                                  style: const TextStyle(
                                    color: _creamColor,
                                    fontSize: AmaterasuTextSize.section,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                // Giro 20 (D3): the country written once.
                                if (destination.formattedAddress.isNotEmpty &&
                                    !(amaterasuPuntiMinoriEnabled &&
                                        destination.formattedAddress.trim() ==
                                            destination.displayName
                                                .trim())) ...[
                                  const SizedBox(height: AmaterasuSpacing.xs),
                                  Text(
                                    destination.formattedAddress,
                                    style: const TextStyle(
                                      color: _secondaryTextColor,
                                      fontSize: AmaterasuTextSize.bodySmall,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                                if (destination.country != null &&
                                    destination.country!.isNotEmpty &&
                                    !(amaterasuPuntiMinoriEnabled &&
                                        tripDestinationCountryShown(
                                          destination,
                                        ))) ...[
                                  const SizedBox(
                                    height: AmaterasuSpacing.legacy7,
                                  ),
                                  Text(
                                    destination.country!,
                                    style: const TextStyle(
                                      color: _accentColor,
                                      fontSize: AmaterasuTextSize.label,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.check_circle_rounded,
                            color: _accentColor,
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.sm2,
                AmaterasuSpacing.legacy20,
                AmaterasuSpacing.legacy18,
              ),
              decoration: const BoxDecoration(
                color: _backgroundColor,
                border: Border(top: BorderSide(color: _borderColor)),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton(
                  onPressed: destination == null ? null : _confirmDestination,
                  style: FilledButton.styleFrom(
                    backgroundColor: _accentColor,
                    disabledBackgroundColor: _disabledColor,
                    foregroundColor: _creamColor,
                    disabledForegroundColor: _secondaryTextColor.withValues(
                      alpha: 0.45,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
                    ),
                  ),
                  child: Text(
                    amaterasuPuntiMinoriEnabled
                        ? l10n.destinationPickerConfirmK
                        : l10n.destinationPickerConfirm,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      letterSpacing: amaterasuPuntiMinoriEnabled ? null : 0.7,
                    ),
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
