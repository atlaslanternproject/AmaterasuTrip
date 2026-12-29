// Card del profilo in sola lettura.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';

import 'package:amaterasutrip/features/profile/models/user_profile.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import 'profile_divider.dart';
import 'profile_email_mask.dart';
import 'profile_info_row.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';

class ProfileViewCard extends StatelessWidget {
  const ProfileViewCard({super.key, required this.profile});

  static const Color _cardColor = AmaterasuColors.surface;
  static const Color _borderColor = AmaterasuColors.borderWarm;

  final UserProfile profile;

  String _valueOrDash(String? value) {
    final trimmed = value?.trim() ?? '';

    if (trimmed.isEmpty) {
      return '—';
    }

    return trimmed;
  }

  String get _fullName {
    final parts = <String>[
      if (profile.firstName?.trim().isNotEmpty ?? false)
        profile.firstName!.trim(),
      if (profile.lastName?.trim().isNotEmpty ?? false)
        profile.lastName!.trim(),
    ];

    if (parts.isEmpty) {
      return '—';
    }

    return parts.join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AmaterasuCardSurface(
      today: const AmaterasuCardLook(
        color: _cardColor,
        radius: AmaterasuRadius.legacy18,
        border: _borderColor,
      ),
      child: Column(
        children: [
          // Giro 20 (S111): the name is already in the header above.
          if (!amaterasuPuntiMinoriEnabled)
            ProfileInfoRow(
              icon: (amaterasuRoundedIconsEnabled
                  ? Icons.alternate_email_rounded
                  : Icons.alternate_email),
              label: l10n.profileUsername,
              value: _valueOrDash(profile.username),
            ),
          // Quinto giro (blocco B, tavola Profilo): no first and last name
          // in view, the email hidden; the saved data does not change.
          if (!amaterasuBugPrivacyEnabled) ...[
            const ProfileDivider(),
            ProfileInfoRow(
              icon: (amaterasuRoundedIconsEnabled
                  ? Icons.badge_rounded
                  : Icons.badge_outlined),
              label: l10n.profileFullName,
              value: _fullName,
            ),
          ],
          if (!amaterasuPuntiMinoriEnabled || !amaterasuBugPrivacyEnabled)
            const ProfileDivider(),
          ProfileInfoRow(
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.email_rounded
                : Icons.email_outlined),
            label: l10n.profileEmail,
            value: amaterasuBugPrivacyEnabled
                ? profileMaskedEmail(profile.email)
                : _valueOrDash(profile.email),
          ),
          const ProfileDivider(),
          ProfileInfoRow(
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.notes_rounded
                : Icons.notes_outlined),
            label: l10n.profileBio,
            value: _valueOrDash(profile.bio),
            alignTop: true,
          ),
        ],
      ),
    );
  }
}
