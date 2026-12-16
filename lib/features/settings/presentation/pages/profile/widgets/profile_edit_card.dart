// Card del profilo in modalità modifica (campi di testo).

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/cards/amaterasu_card_surface.dart';

import 'package:amaterasutrip/features/profile/models/user_profile.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_radius.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_legacy_surfaces.dart';
import 'profile_email_mask.dart';

class ProfileEditCard extends StatelessWidget {
  const ProfileEditCard({
    super.key,
    required this.profile,
    required this.isSaving,
    required this.firstNameController,
    required this.lastNameController,
    required this.bioController,
    required this.onChangeUsername,
  });

  static const Color _cardColor = AmaterasuColors.surface;
  static const Color _fieldColor = AmaterasuLegacySurfaces.cFF14100E;
  static const Color _borderColor = AmaterasuColors.borderWarm;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;

  final UserProfile profile;
  final bool isSaving;

  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController bioController;

  final VoidCallback onChangeUsername;

  InputDecoration _decoration({required String label, Widget? suffixIcon}) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: _subtitleColor),
      filled: true,
      fillColor: _fieldColor,
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        borderSide: const BorderSide(color: _borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        borderSide: const BorderSide(color: _accentColor, width: 1.4),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AmaterasuRadius.md),
        borderSide: const BorderSide(color: _borderColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AmaterasuCardSurface(
      padding: const EdgeInsets.all(AmaterasuSpacing.md),
      today: const AmaterasuCardLook(
        color: _cardColor,
        radius: AmaterasuRadius.legacy18,
        border: _borderColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.profileUsername,
            style: const TextStyle(
              color: _subtitleColor,
              fontSize: AmaterasuTextSize.label,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy6),
          Row(
            children: [
              Expanded(
                child: Text(
                  profile.username,
                  style: const TextStyle(
                    color: _titleColor,
                    fontSize: AmaterasuTextSize.legacy16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: isSaving ? null : onChangeUsername,
                icon: const Icon(
                  (amaterasuRoundedIconsEnabled
                      ? Icons.edit_rounded
                      : Icons.edit_outlined),
                  size: 18,
                ),
                label: Text(l10n.profileChangeUsername),
                style: TextButton.styleFrom(foregroundColor: _accentColor),
              ),
            ],
          ),
          const SizedBox(height: AmaterasuSpacing.md),
          // Quinto giro (blocco B): only username and bio are shown.
          if (!amaterasuBugPrivacyEnabled) ...[
            TextField(
              controller: firstNameController,
              enabled: !isSaving,
              textCapitalization: TextCapitalization.words,
              cursorColor: _accentColor,
              style: const TextStyle(color: _titleColor),
              decoration: _decoration(label: l10n.profileFirstName),
            ),
            const SizedBox(height: AmaterasuSpacing.legacy14),
            TextField(
              controller: lastNameController,
              enabled: !isSaving,
              textCapitalization: TextCapitalization.words,
              cursorColor: _accentColor,
              style: const TextStyle(color: _titleColor),
              decoration: _decoration(label: l10n.profileLastName),
            ),
            const SizedBox(height: AmaterasuSpacing.legacy14),
          ],
          TextField(
            controller: TextEditingController(
              text: amaterasuBugPrivacyEnabled
                  ? profileMaskedEmail(profile.email)
                  : profile.email ?? '',
            ),
            enabled: false,
            style: const TextStyle(color: _subtitleColor),
            decoration: _decoration(
              label: l10n.profileEmail,
              suffixIcon: const Icon(
                (amaterasuRoundedIconsEnabled
                    ? Icons.lock_rounded
                    : Icons.lock_outline),
                color: _subtitleColor,
                size: 20,
              ),
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy6),
          Text(
            l10n.profileEmailReadOnly,
            style: const TextStyle(
              color: _subtitleColor,
              fontSize: AmaterasuTextSize.label,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy14),
          TextField(
            controller: bioController,
            enabled: !isSaving,
            maxLength: 200,
            minLines: 3,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            cursorColor: _accentColor,
            style: const TextStyle(color: _titleColor),
            decoration: _decoration(label: l10n.profileBioHint),
          ),
        ],
      ),
    );
  }
}
