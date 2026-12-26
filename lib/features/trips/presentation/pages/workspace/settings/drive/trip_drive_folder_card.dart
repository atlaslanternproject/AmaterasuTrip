// Cartella Drive (giro 18): una sola card con il nome della cartella e il
// suo stato insieme. L'icona dice lo stato: spunta solo se controllata e
// raggiungibile, avviso ambra se serve il permesso o non è controllata,
// cartella barrata rossa se non si apre o non c'è più.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';
import 'trip_drive_folder_plan.dart';

class TripDriveFolderCard extends StatelessWidget {
  const TripDriveFolderCard({
    super.key,
    required this.look,
    required this.name,
    required this.status,
  });

  final TripDriveFolderLook look;
  final String name;
  final String status;

  static IconData iconOf(TripDriveFolderLook look) => switch (look) {
    TripDriveFolderLook.ok => Icons.check_circle_rounded,
    TripDriveFolderLook.warning => Icons.warning_amber_rounded,
    TripDriveFolderLook.broken => Icons.folder_off_rounded,
    TripDriveFolderLook.none => Icons.folder_open_rounded,
  };

  static Color colorOf(TripDriveFolderLook look) => switch (look) {
    TripDriveFolderLook.ok => AmaterasuColors.success,
    TripDriveFolderLook.warning => AmaterasuColors.accentAmber,
    TripDriveFolderLook.broken => AmaterasuColors.error,
    TripDriveFolderLook.none => AmaterasuColors.textSecondary,
  };

  @override
  Widget build(BuildContext context) => AmaterasuCardSurface(
    key: const Key('drive-folder-card'),
    today: AmaterasuCardLook.common(),
    padding: const EdgeInsets.all(AmaterasuSpacing.md),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AmaterasuIconBadge(
          key: Key('drive-folder-look-${look.name}'),
          icon: iconOf(look),
          color: colorOf(look),
        ),
        const SizedBox(width: AmaterasuSpacing.sm2),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                key: const Key('drive-folder-name'),
                style: const TextStyle(
                  color: AmaterasuColors.textPrimary,
                  fontSize: AmaterasuTextSize.body,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AmaterasuSpacing.xs),
              Text(
                status,
                key: const Key('drive-folder-status'),
                style: TextStyle(
                  color: look == TripDriveFolderLook.ok
                      ? AmaterasuColors.textSecondary
                      : colorOf(look),
                  fontSize: AmaterasuTextSize.bodySmall,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
