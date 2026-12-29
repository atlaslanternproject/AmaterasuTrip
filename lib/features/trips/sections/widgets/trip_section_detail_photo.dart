// Scheda di un elemento: la foto in alto (carosello Google al tocco) o il
// segnaposto con l'icona della sezione. Spostata da trip_section_detail.dart
// (giro 20, S49): senza foto il pannello può fare a meno del riquadro.

import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/places/widgets/amaterasu_place_photo_carousel.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/layout/amaterasu_info_panel.dart';
import 'trip_section_entry.dart';

/// Height of the picture at the top of the sheet.
const double tripSectionDetailImageHeight = 200;

/// The picture of [entry] with [corner] in its top corner.
Widget tripSectionDetailPhoto(
  TripSectionEntry entry,
  String keyPrefix,
  Widget? corner,
) => Stack(
  children: [
    ClipRRect(
      borderRadius: BorderRadius.circular(AmaterasuRadius.md2),
      child: entry.photoPlaceId != null
          ? AmaterasuPlacePhotoCarousel(
              placeId: entry.photoPlaceId,
              placeholderIcon: entry.icon,
              keyPrefix: '$keyPrefix-detail',
              height: tripSectionDetailImageHeight,
            )
          : amaterasuInfoPanelV2Enabled
          ? AmaterasuInfoPlaceholder(
              icon: entry.icon,
              height: tripSectionDetailImageHeight,
            )
          : Container(
              height: tripSectionDetailImageHeight,
              color: AmaterasuColors.surfaceRaised,
              alignment: Alignment.center,
              child: Icon(
                entry.icon,
                size: AmaterasuSpacing.xxl,
                color: AmaterasuColors.accentBudget,
              ),
            ),
    ),
    if (corner != null && !amaterasuInfoPanelV2Enabled)
      Positioned(
        top: AmaterasuSpacing.sm,
        right: AmaterasuSpacing.sm,
        child: corner,
      ),
  ],
);
