// Impostazioni viaggio > Cartella Drive (giro 18): la cartella del viaggio
// in una pagina sua. Una card con nome e stato, UN pulsante principale
// secondo lo stato e le altre azioni in righe. Chi non ha manageArchive
// vede lo stato ma non cambia la cartella.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_block_stack.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_page_header.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive.dart';
import 'package:amaterasutrip/features/trips/data/models/trip_cloud_archive_selection.dart';
import 'package:amaterasutrip/features/trips/data/services/trip_archive_management_service.dart';
import 'package:amaterasutrip/features/trips/data/services/trip_archive_naming_service.dart';
import 'package:amaterasutrip/features/trips/domain/access/trip_access.dart';
import 'package:amaterasutrip/features/trips/models/trip.dart';
import 'package:amaterasutrip/features/trips/presentation/pages/create_trip/cloud_archive/trip_cloud_archive_page.dart';
import 'package:amaterasutrip/features/trips/presentation/widgets/drive/trip_drive_share_card.dart';
import 'package:amaterasutrip/features/trips/providers/trip_cloud_archive_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_management_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'trip_drive_folder_card.dart';
import 'trip_drive_folder_plan.dart';

part 'trip_drive_folder_actions.dart';
part 'trip_drive_folder_body.dart';

class TripDriveFolderPage extends ConsumerStatefulWidget {
  const TripDriveFolderPage({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<TripDriveFolderPage> createState() =>
      _TripDriveFolderPageState();
}

class _TripDriveFolderPageState extends ConsumerState<TripDriveFolderPage> {
  TripArchiveStatus _status = TripArchiveStatus.unchecked;
  String? _folderName;
  bool _checkStarted = false;
  bool _working = false;

  void _set(VoidCallback change) => setState(change);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tripAsync = ref.watch(tripProvider(widget.tripId));
    final access = ref.watch(tripAccessProvider(widget.tripId));
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      body: SafeArea(
        child: Column(
          children: [
            AmaterasuPageHeader(
              title: l10n.tripSettingsDrive,
              subtitle: Text(
                l10n.tripDriveFolderSubtitle,
                style: const TextStyle(color: AmaterasuColors.textSecondary),
              ),
              onBack: () => context.go('/trips/${widget.tripId}/settings'),
            ),
            Expanded(
              child: tripAsync.when(
                loading: () => const Center(child: AmaterasuLoader()),
                error: (_, _) => _message(l10n.tripManagementLoadError),
                data: (trip) {
                  if (trip == null) {
                    return _message(l10n.tripManagementLoadError);
                  }
                  if (!(access?.can(TripPermission.viewManagement) ?? false)) {
                    return _message(l10n.tripManagementFinalAccessDenied);
                  }
                  return _body(
                    trip,
                    access?.can(TripPermission.manageArchive) ?? false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _message(String text) => Center(
    child: Padding(
      padding: const EdgeInsets.all(AmaterasuSpacing.lg),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AmaterasuColors.textSecondary),
      ),
    ),
  );
}
