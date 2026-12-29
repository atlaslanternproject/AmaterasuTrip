// Impostazioni del viaggio - Informazioni: nome, destinazione, date,
// valuta e copertina.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/format/amaterasu_currency_shown.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_choice_sheet.dart';
import 'package:amaterasutrip/features/trips/presentation/utils/trip_date_formatter.dart';
import 'package:amaterasutrip/core/media/web_media_consent_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/providers/trip_cloud_archive_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_management_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/currency/trip_currency_picker_sheet.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/models/trip_destination.dart';
import 'trip_other_places_rows.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/services/destination_places_service.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/destination/trip_destination_page.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/trip_cover_source_sheet.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_veils.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_dialog_frame.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'trip_dates_outside_check.dart';
import 'trip_dates_shift.dart';

class TripInformationSettingsPage extends ConsumerStatefulWidget {
  const TripInformationSettingsPage({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<TripInformationSettingsPage> createState() =>
      _TripInformationSettingsPageState();
}

class _TripInformationSettingsPageState
    extends ConsumerState<TripInformationSettingsPage> {
  static const Color _backgroundColor = AmaterasuColors.page;
  static const Color _surfaceColor = AmaterasuColors.surfaceWarm;
  static const Color _borderColor = AmaterasuColors.borderAccent;
  static const Color _accentColor = AmaterasuColors.accentOrangeBright;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _secondaryTextColor = AmaterasuColors.textSecondary;

  final DestinationPlacesService _placesService =
      const DestinationPlacesService();

  bool _isUpdatingCover = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _recoverLostCover();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tripAsync = ref.watch(tripProvider(widget.tripId));

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: tripAsync.when(
          loading: () => const Center(child: AmaterasuLoader()),
          error: (error, stackTrace) => Center(
            child: Text(
              l10n.tripOverviewError,
              style: const TextStyle(color: _secondaryTextColor),
            ),
          ),
          data: (trip) {
            if (trip == null) {
              return Center(
                child: Text(
                  l10n.tripOverviewNotFound,
                  style: const TextStyle(color: _secondaryTextColor),
                ),
              );
            }

            return Column(
              children: [
                _buildHeader(context, l10n),
                Expanded(
                  child: ListView(
                    physics: const ClampingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      AmaterasuSpacing.legacy20,
                      AmaterasuSpacing.sm2,
                      AmaterasuSpacing.legacy20,
                      AmaterasuSpacing.xl,
                    ),
                    children: [
                      _buildInformationSection(context, l10n, trip),
                      const SizedBox(height: AmaterasuSpacing.legacy20),
                      _buildCoverSection(context, l10n, trip),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.sm2,
        AmaterasuSpacing.legacy20,
        AmaterasuSpacing.sm2,
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            onPressed: () => context.go('/trips/${widget.tripId}/settings'),
            icon: const Icon(Icons.arrow_back_rounded, color: _titleColor),
          ),
          const SizedBox(width: AmaterasuSpacing.xs),
          Expanded(
            child: Text(
              l10n.tripSettingsInformation,
              style: const TextStyle(
                color: _titleColor,
                fontSize: AmaterasuTextSize.display,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInformationSection(
    BuildContext context,
    AppLocalizations l10n,
    Trip trip,
  ) {
    final startDate = formatTripDateWithYear(
      trip.startDate,
      Localizations.localeOf(context),
    );

    final endDate = formatTripDateWithYear(
      trip.endDate,
      Localizations.localeOf(context),
    );

    final description = trip.description?.trim();

    return Container(
      decoration: BoxDecoration(
        color: _surfaceColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Giro 20 (D31): "Informazioni" once, the title of the page.
          if (!amaterasuPuntiMinoriEnabled)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AmaterasuSpacing.legacy18,
                AmaterasuSpacing.legacy18,
                AmaterasuSpacing.legacy18,
                AmaterasuSpacing.sm2,
              ),
              child: Text(
                l10n.tripInformationSectionTitle,
                style: const TextStyle(
                  color: _titleColor,
                  fontSize: AmaterasuTextSize.legacy18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          _InformationRow(
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.badge_rounded
                : Icons.badge_outlined),
            label: l10n.tripInformationName,
            value: trip.name,
            onTap: () => _editName(trip),
          ),
          _InformationRow(
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.location_on_rounded
                : Icons.location_on_outlined),
            label: l10n.tripInformationDestination,
            onTap: () => _editDestination(trip),
            value: trip.destination,
          ),
          // Giro 20 (punto 10): the other cities, added and removed here.
          if (amaterasuCittaViaggioEnabled) TripOtherPlacesRows(trip: trip),
          _InformationRow(
            icon: Icons.flight_takeoff_rounded,
            label: l10n.tripInformationStartDate,
            onTap: () => _editStartDate(trip),
            value: startDate,
          ),
          _InformationRow(
            icon: Icons.flight_land_rounded,
            label: l10n.tripInformationEndDate,
            onTap: () => _editEndDate(trip),
            value: endDate,
          ),
          _InformationRow(
            icon: Icons.notes_rounded,
            label: l10n.tripInformationDescription,
            onTap: () => _editDescription(trip),
            value: description == null || description.isEmpty
                ? l10n.tripInformationDescriptionEmpty
                : description,
          ),
          _InformationRow(
            icon: Icons.currency_exchange_rounded,
            label: l10n.tripInformationCurrency,
            onTap: () => _editCurrency(trip),
            value: amaterasuTestiLancioEnabled
                ? amaterasuCurrencyShown(trip.currency)
                : trip.currency.toUpperCase(),
            showDivider: false,
          ),
        ],
      ),
    );
  }

  Future<void> _editName(Trip trip) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: trip.name);

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AmaterasuDialogFrame(
          mood: HikariMoods.form,
          backgroundColor: _surfaceColor,
          title: Text(
            l10n.tripInformationName,
            style: const TextStyle(color: _titleColor),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            style: const TextStyle(color: _titleColor),
            decoration: InputDecoration(
              labelText: l10n.tripInformationName,
              labelStyle: const TextStyle(color: _secondaryTextColor),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: _borderColor),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: _accentColor),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.tripInformationCancel),
            ),
            FilledButton(
              onPressed: () {
                final value = controller.text.trim();

                if (value.isNotEmpty) {
                  Navigator.of(dialogContext).pop(value);
                }
              },
              child: Text(l10n.tripInformationSave),
            ),
          ],
        );
      },
    );
    if (!mounted || result == null || result == trip.name) {
      return;
    }

    await _saveTripInformation(trip: trip, name: result);
  }

  Future<void> _editDescription(Trip trip) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = TextEditingController(text: trip.description ?? '');

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AmaterasuDialogFrame(
          mood: HikariMoods.form,
          backgroundColor: _surfaceColor,
          title: Text(
            l10n.tripInformationDescription,
            style: const TextStyle(color: _titleColor),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            minLines: 4,
            maxLines: 8,
            textCapitalization: TextCapitalization.sentences,
            style: const TextStyle(color: _titleColor),
            decoration: InputDecoration(
              hintText: l10n.tripInformationDescriptionEmpty,
              hintStyle: const TextStyle(color: _secondaryTextColor),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: _borderColor),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: _accentColor),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.tripInformationCancel),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.of(dialogContext).pop(controller.text.trim()),
              child: Text(l10n.tripInformationSave),
            ),
          ],
        );
      },
    );
    if (!mounted || result == null) {
      return;
    }

    if (result == (trip.description ?? '').trim()) {
      return;
    }

    await _saveTripInformation(trip: trip, description: result);
  }

  /// Giro 20 (punto 37): the place saved with the trip, if it has one.
  TripDestination? _current(Trip trip) {
    final d = trip.destinationData;
    if (d == null || d.placeId.isEmpty) return null;
    return TripDestination(
      placeId: d.placeId,
      displayName: d.displayName,
      formattedAddress: d.formattedAddress,
      latitude: d.latitude,
      longitude: d.longitude,
      country: d.country,
      countryCode: d.countryCode,
      administrativeArea: d.administrativeArea,
      locality: d.locality,
    );
  }

  Future<void> _editDestination(Trip trip) async {
    final selectedDestination = await Navigator.of(context)
        .push<TripDestination>(
          MaterialPageRoute(
            builder: (context) => TripDestinationPage(
              initialDestination: trip.destination,
              initial: _current(trip),
            ),
          ),
        );

    if (!mounted || selectedDestination == null) {
      return;
    }

    var currency = trip.currency;

    final suggestedCurrency = selectedDestination.suggestedCurrencyLabel;

    if (suggestedCurrency != null) {
      currency = suggestedCurrency;
    }

    await _saveTripInformation(
      trip: trip,
      destination: selectedDestination,
      currency: currency,
    );
  }

  Future<void> _editStartDate(Trip trip) async {
    final now = DateTime.now();

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: trip.startDate,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
    );

    if (!mounted || selectedDate == null) {
      return;
    }

    var endDate = trip.endDate;

    if (endDate.isBefore(selectedDate)) {
      endDate = selectedDate;
      // Giro 20 (punto 38): keep the length of the trip, and say it.
      if (amaterasuModuliChiariEnabled) {
        endDate = tripShiftedEnd(trip.startDate, trip.endDate, selectedDate);
        final go = await tripDatesShiftConfirm(context, selectedDate, endDate);
        if (!go || !mounted) return;
      }
    }

    await _saveTripInformation(
      trip: trip,
      startDate: selectedDate,
      endDate: endDate,
    );
  }

  Future<void> _editEndDate(Trip trip) async {
    final now = DateTime.now();

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: trip.endDate.isBefore(trip.startDate)
          ? trip.startDate
          : trip.endDate,
      firstDate: trip.startDate,
      lastDate: DateTime(now.year + 10),
    );

    if (!mounted || selectedDate == null) {
      return;
    }

    await _saveTripInformation(trip: trip, endDate: selectedDate);
  }

  Future<void> _editCurrency(Trip trip) async {
    final l10n = AppLocalizations.of(context)!;
    final languageCode = Localizations.localeOf(context).languageCode;

    List<TripCurrency> currencies;

    try {
      currencies = await _placesService.getCurrencies(
        languageCode: languageCode,
      );
    } catch (_) {
      if (mounted) {
        _showMessage(l10n.tripInformationUpdateError);
      }
      return;
    }

    if (!mounted) {
      return;
    }

    final selected = await showAmaterasuChoiceSheet<TripCurrency>(
      context: context,
      backgroundColor: _surfaceColor,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return TripCurrencyPickerSheet(
          currencies: currencies,
          selectedCurrency: trip.currency,
          title: l10n.createTripCurrency,
          searchHint: l10n.createTripCurrencySearchHint,
          noResultsText: l10n.createTripCurrencyNoResults,
        );
      },
    );

    if (!mounted || selected == null) {
      return;
    }

    await _saveTripInformation(trip: trip, currency: selected.label);
  }

  Future<bool> _syncArchiveNameAfterSave({
    required Trip trip,
    required String newName,
    required String newDestination,
    required DateTime newStartDate,
    required DateTime newEndDate,
  }) async {
    final archive = trip.cloudArchive;

    if (archive == null ||
        archive.provider != TripCloudProvider.googleDrive ||
        archive.folderId.trim().isEmpty) {
      return true;
    }

    final naming = ref.read(tripArchiveNamingServiceProvider);

    final oldFolderName = naming.buildTripFolderName(
      tripName: trip.name,
      destination: trip.destinationData?.country ?? trip.destination,
      startDate: trip.startDate,
      endDate: trip.endDate,
    );

    // Non gestiamo automaticamente nomi personalizzati.
    if (archive.folderName != oldFolderName) {
      return true;
    }

    final newFolderName = naming.buildTripFolderName(
      tripName: newName,
      destination: newDestination,
      startDate: newStartDate,
      endDate: newEndDate,
    );

    if (newFolderName == archive.folderName) {
      return true;
    }

    // Il supporto alla rinomina automatica e' per ora Web.
    // Non aprire popup OAuth durante un salvataggio.
    if (!kIsWeb) {
      return false;
    }

    final driveService = ref.read(googleDriveArchiveServiceProvider);

    if (!driveService.isAuthorized) {
      return false;
    }

    try {
      // Controllare la situazione effettiva su Google Drive.
      final actual = await driveService.getFolder(archive.folderId);

      if (actual == null) {
        return false;
      }

      // Una rinomina manuale non deve essere sovrascritta.
      // Se il nome nuovo e' gia' presente, invece,
      // possiamo riconciliare una sincronizzazione incompleta.
      final alreadyRenamed = actual.name == newFolderName;

      if (!alreadyRenamed && actual.name != archive.folderName) {
        return false;
      }

      final renamed = alreadyRenamed
          ? actual
          : await driveService.renameFolder(
              folderId: archive.folderId,
              newName: newFolderName,
            );

      final updatedArchive = TripCloudArchive(
        provider: archive.provider,
        folderId: archive.folderId,
        folderName: renamed.name,
        folderUrl: renamed.webViewLink ?? archive.folderUrl,
        accountEmail: archive.accountEmail,
      );

      try {
        await ref
            .read(tripManagementRepositoryProvider)
            .updateCloudArchive(tripId: trip.id, archive: updatedArchive);

        return true;
      } catch (_) {
        // Se il nome e' stato cambiato da questa operazione
        // e Firestore fallisce, proviamo a tornare indietro.
        if (!alreadyRenamed) {
          try {
            await driveService.renameFolder(
              folderId: archive.folderId,
              newName: actual.name,
            );
          } catch (_) {
            // Non nascondiamo il problema: il chiamante
            // mostrera' che la sincronizzazione e' fallita.
          }
        }

        return false;
      }
    } catch (_) {
      return false;
    }
  }

  Future<void> _saveTripInformation({
    required Trip trip,
    String? name,
    TripDestination? destination,
    DateTime? startDate,
    DateTime? endDate,
    String? currency,
    String? description,
  }) async {
    final l10n = AppLocalizations.of(context)!;

    final destinationData = destination == null ? trip.destinationData : null;

    // Nono giro, blocco A (G18): Hikari says what stays outside the dates.
    if (amaterasuDatiGiustiEnabled && (startDate != null || endDate != null)) {
      final go = await tripDatesOutsideConfirm(
        context,
        ref,
        trip.id,
        startDate ?? trip.startDate,
        endDate ?? trip.endDate,
      );
      if (!go || !mounted) return;
    }

    if (destination == null && destinationData == null) {
      _showMessage(l10n.tripInformationUpdateError);
      return;
    }

    try {
      await ref
          .read(tripRepositoryProvider)
          .updateTripInformation(
            tripId: trip.id,
            name: name ?? trip.name,
            destination: destination?.label ?? trip.destination,
            destinationPlaceId:
                destination?.placeId ?? destinationData!.placeId,
            destinationDisplayName:
                destination?.displayName ?? destinationData!.displayName,
            destinationFormattedAddress:
                destination?.formattedAddress ??
                destinationData!.formattedAddress,
            destinationLatitude:
                destination?.latitude ?? destinationData!.latitude,
            destinationLongitude:
                destination?.longitude ?? destinationData!.longitude,
            destinationCountry:
                destination?.country ?? destinationData?.country,
            destinationCountryCode:
                destination?.countryCode ?? destinationData?.countryCode,
            destinationAdministrativeArea:
                destination?.administrativeArea ??
                destinationData?.administrativeArea,
            destinationLocality:
                destination?.locality ?? destinationData?.locality,
            startDate: startDate ?? trip.startDate,
            endDate: endDate ?? trip.endDate,
            currency: currency ?? trip.currency,
            description: description ?? trip.description,
          );

      final archiveSynced = await _syncArchiveNameAfterSave(
        trip: trip,
        newName: name ?? trip.name,
        newDestination:
            destination?.country ??
            destination?.displayName ??
            trip.destinationData?.country ??
            trip.destination,
        newStartDate: startDate ?? trip.startDate,
        newEndDate: endDate ?? trip.endDate,
      );

      if (!mounted) {
        return;
      }

      if (archiveSynced) {
        _showMessage(l10n.tripInformationUpdated);
      } else {
        _showMessage(
          Localizations.localeOf(context).languageCode == 'it'
              ? 'Viaggio salvato. Nome archivio Drive non sincronizzato: '
                    'ricollega Google Drive e riprova la modifica.'
              : 'Trip saved. Drive archive name was not synchronized: '
                    'reconnect Google Drive and retry the change.',
        );
      }
    } catch (_) {
      if (!mounted) {
        return;
      }

      _showMessage(l10n.tripInformationUpdateError);
    }
  }

  Widget _buildCoverSection(
    BuildContext context,
    AppLocalizations l10n,
    Trip trip,
  ) {
    final coverUrl = trip.coverUrl?.trim();
    final hasCover = coverUrl != null && coverUrl.isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: _surfaceColor,
        borderRadius: BorderRadius.circular(AmaterasuRadius.lg2),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(19)),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (hasCover)
                    Image.network(
                      coverUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const _CoverFallback(),
                    )
                  else
                    const _CoverFallback(),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AmaterasuLegacyVeils.c00000000,
                          AmaterasuLegacyVeils.c99000000,
                        ],
                      ),
                    ),
                  ),
                  if (_isUpdatingCover)
                    const ColoredBox(
                      color: AmaterasuLegacyVeils.c99000000,
                      child: Center(child: AmaterasuLoader()),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AmaterasuSpacing.legacy18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.tripCoverTitle,
                  style: const TextStyle(
                    color: _titleColor,
                    fontSize: AmaterasuTextSize.legacy18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.legacy5),
                Text(
                  l10n.tripCoverSubtitle,
                  style: const TextStyle(
                    color: _secondaryTextColor,
                    fontSize: AmaterasuTextSize.bodySmall,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: AmaterasuSpacing.md),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _isUpdatingCover
                        ? null
                        : () => _showCoverSourceSheet(context, trip),
                    style: FilledButton.styleFrom(
                      backgroundColor: _accentColor,
                      foregroundColor: AmaterasuLegacySurfaces.cFF160B07,
                      padding: const EdgeInsets.symmetric(
                        vertical: AmaterasuSpacing.legacy14,
                      ),
                    ),
                    icon: const Icon(
                      (amaterasuRoundedIconsEnabled
                          ? Icons.image_rounded
                          : Icons.image_outlined),
                    ),
                    label: Text(
                      hasCover ? l10n.tripCoverChange : l10n.tripCoverAdd,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showCoverSourceSheet(BuildContext context, Trip trip) async {
    final hasCover = trip.coverUrl != null && trip.coverUrl!.trim().isNotEmpty;

    final action = await showTripCoverSourceSheet(
      context: context,
      hasCover: hasCover,
    );

    if (!mounted || action == null) {
      return;
    }

    switch (action) {
      case TripCoverSourceAction.camera:
        await _pickAndUploadCover(trip, fromCamera: true);

      case TripCoverSourceAction.gallery:
        await _pickAndUploadCover(trip, fromCamera: false);

      case TripCoverSourceAction.remove:
        await _removeCover(trip);
    }
  }

  Future<void> _pickAndUploadCover(
    Trip trip, {
    required bool fromCamera,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final picker = ref.read(tripCoverPickerServiceProvider);

      final selectedCover = kIsWeb
          ? await showWebMediaConsentDialog(
              context: context,
              fromCamera: fromCamera,
              pickImage: fromCamera
                  ? picker.pickFromCamera
                  : picker.pickFromGallery,
              errorMessage: l10n.tripCoverPickerError,
            )
          : await (fromCamera
                ? picker.pickFromCamera()
                : picker.pickFromGallery());

      if (!mounted || selectedCover == null) {
        return;
      }

      await _uploadSelectedCover(trip, selectedCover);
    } catch (_) {
      if (mounted) {
        _showMessage(l10n.tripCoverPickerError);
      }
    }
  }

  Future<void> _uploadSelectedCover(Trip trip, XFile selectedCover) async {
    if (!mounted) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _isUpdatingCover = true;
    });

    String? newStoragePath;

    try {
      final storage = ref.read(tripCoverStorageServiceProvider);
      final repository = ref.read(tripRepositoryProvider);

      final uploaded = await storage.uploadTripCover(
        tripId: trip.id,
        cover: selectedCover,
      );

      newStoragePath = uploaded.storagePath;

      await repository.updateTripCover(
        tripId: trip.id,
        coverUrl: uploaded.downloadUrl,
        coverPath: uploaded.storagePath,
      );

      final oldPath = trip.coverPath;

      if (oldPath != null &&
          oldPath.trim().isNotEmpty &&
          oldPath != uploaded.storagePath) {
        try {
          await storage.deleteTripCover(oldPath);
        } catch (_) {
          // La nuova cover è già salvata correttamente.
          // La pulizia del vecchio file non deve annullare l'operazione.
        }
      }

      if (mounted) {
        _showMessage(l10n.tripCoverUpdated);
      }
    } catch (_) {
      if (newStoragePath != null) {
        try {
          await ref
              .read(tripCoverStorageServiceProvider)
              .deleteTripCover(newStoragePath);
        } catch (_) {
          // Evita di mascherare l'errore principale.
        }
      }

      if (mounted) {
        _showMessage(l10n.tripCoverUploadError);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUpdatingCover = false;
        });
      }
    }
  }

  Future<void> _recoverLostCover() async {
    if (_isUpdatingCover) {
      return;
    }

    final recovery = ref.read(tripCoverRecoveryServiceProvider);

    if (!await recovery.isPending()) {
      return;
    }

    final pendingTripId = await recovery.getPendingTripId();

    if (pendingTripId != widget.tripId) {
      return;
    }

    XFile? recoveredCover;

    try {
      recoveredCover = await ref
          .read(tripCoverPickerServiceProvider)
          .retrieveLostCover();
    } catch (_) {
      await recovery.clearRecovery();
      return;
    }

    if (recoveredCover == null) {
      await recovery.clearRecovery();
      return;
    }

    await recovery.saveRecoveredPath(recoveredCover.path);

    final recovered = await recovery.consumeRecoveredCover();

    if (recovered == null || recovered.tripId != widget.tripId || !mounted) {
      return;
    }

    final trip = await ref.read(tripProvider(widget.tripId).future);

    if (trip == null || !mounted) {
      return;
    }

    await _uploadSelectedCover(trip, XFile(recovered.path));
  }

  Future<void> _removeCover(Trip trip) async {
    final l10n = AppLocalizations.of(context)!;

    setState(() {
      _isUpdatingCover = true;
    });

    try {
      final repository = ref.read(tripRepositoryProvider);
      final storage = ref.read(tripCoverStorageServiceProvider);

      await repository.removeTripCover(tripId: trip.id);

      try {
        await storage.deleteTripCover(trip.coverPath);
      } catch (_) {
        // Il riferimento Firestore è già stato rimosso.
      }

      if (mounted) {
        _showMessage(l10n.tripCoverRemoved);
      }
    } catch (_) {
      if (mounted) {
        _showMessage(l10n.tripCoverRemoveError);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUpdatingCover = false;
        });
      }
    }
  }

  // TODO(audit): C9 _showMessage (SnackBar) ripetuto in 6 file: valutare una funzione condivisa.
  void _showMessage(String message) {
    showAmaterasuMessage(context, message, replace: true);
  }
}

class _InformationRow extends StatelessWidget {
  const _InformationRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.showDivider = true,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AmaterasuSpacing.legacy18,
              vertical: AmaterasuSpacing.legacy14,
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: _TripInformationSettingsPageState._secondaryTextColor,
                  size: 22,
                ),
                const SizedBox(width: AmaterasuSpacing.legacy14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          color: _TripInformationSettingsPageState
                              ._secondaryTextColor,
                          fontSize: AmaterasuTextSize.label,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: AmaterasuSpacing.xs),
                      Text(
                        value,
                        maxLines:
                            label ==
                                AppLocalizations.of(
                                  context,
                                )!.tripInformationDescription
                            ? 3
                            : 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _TripInformationSettingsPageState._titleColor,
                          fontSize: AmaterasuTextSize.legacy15,
                          fontWeight: FontWeight.w600,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AmaterasuSpacing.sm),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: _TripInformationSettingsPageState._secondaryTextColor,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
        if (showDivider)
          const Padding(
            padding: EdgeInsets.only(left: AmaterasuSpacing.legacy54),
            child: Divider(height: 1, color: AmaterasuColors.borderWarm),
          ),
      ],
    );
  }
}

class _CoverFallback extends StatelessWidget {
  const _CoverFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AmaterasuLegacySurfaces.cFF35160F,
            AmaterasuLegacySurfaces.cFF1C100D,
            AmaterasuLegacySurfaces.cFF0D0908,
          ],
        ),
      ),
      child: Center(
        child: Icon(
          (amaterasuRoundedIconsEnabled
              ? Icons.landscape_rounded
              : Icons.landscape_outlined),
          size: 64,
          color: AmaterasuLegacyVeils.c66FF8A4C,
        ),
      ),
    );
  }
}
