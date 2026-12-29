// Pagina Profilo: mostra e modifica nome, cognome, bio, username e foto.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/media/web_media_consent_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_unsaved_changes_dialog.dart';
import 'package:amaterasutrip/features/profile/models/user_profile.dart';
import 'package:amaterasutrip/features/profile/providers/user_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

import 'profile_photo_source_sheet.dart';
import 'profile_username_dialog.dart';
import 'widgets/profile_edit_card.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_view_card.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  static const Color _backgroundColor = AmaterasuColors.page;
  static const Color _accentColor = AmaterasuColors.accentSettings;
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _subtitleColor = AmaterasuColors.textMuted;

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();

  bool _isEditing = false;
  bool _isSaving = false;
  bool _allowPop = false;

  bool _recoveryChecked = false;

  String _originalFirstName = '';
  String _originalLastName = '';
  String _originalBio = '';

  String? _draftProfileUid;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _bioController.dispose();

    super.dispose();
  }

  void _prepareDraft(UserProfile profile, {bool force = false}) {
    if (!force && _draftProfileUid == profile.uid) {
      return;
    }

    _firstNameController.text = profile.firstName ?? '';
    _lastNameController.text = profile.lastName ?? '';
    _bioController.text = profile.bio ?? '';

    _originalFirstName = profile.firstName?.trim() ?? '';
    _originalLastName = profile.lastName?.trim() ?? '';
    _originalBio = profile.bio?.trim() ?? '';

    _draftProfileUid = profile.uid;
  }

  void _startEditing(UserProfile profile) {
    _prepareDraft(profile, force: true);

    setState(() {
      _isEditing = true;
    });
  }

  bool get _hasUnsavedChanges {
    if (!_isEditing) {
      return false;
    }

    return _firstNameController.text.trim() != _originalFirstName ||
        _lastNameController.text.trim() != _originalLastName ||
        _bioController.text.trim() != _originalBio;
  }

  Future<bool> _saveProfile({required bool exitAfterSave}) async {
    if (_isSaving) {
      return false;
    }

    final l10n = AppLocalizations.of(context)!;

    if (_bioController.text.trim().length > 200) {
      showAmaterasuMessage(context, l10n.profileBioTooLong);

      return false;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final repository = ref.read(userRepositoryProvider);

      await repository.updateProfile(
        firstName: _firstNameController.text,
        lastName: _lastNameController.text,
        bio: _bioController.text,
      );

      if (!mounted) {
        return false;
      }

      _originalFirstName = _firstNameController.text.trim();
      _originalLastName = _lastNameController.text.trim();
      _originalBio = _bioController.text.trim();

      if (exitAfterSave) {
        setState(() {
          _isSaving = false;
          _isEditing = false;
          _allowPop = true;
        });

        Navigator.of(context).pop();

        return true;
      }

      setState(() {
        _isSaving = false;
        _isEditing = false;
      });

      showAmaterasuMessage(context, l10n.profileSaveSuccess);

      return true;
    } catch (_) {
      if (!mounted) {
        return false;
      }

      setState(() {
        _isSaving = false;
      });

      showAmaterasuMessage(context, l10n.profileSaveError);

      return false;
    }
  }

  Future<void> _handleAttemptToLeave() async {
    if (_allowPop) {
      return;
    }

    if (!_hasUnsavedChanges) {
      setState(() {
        _allowPop = true;
      });

      Navigator.of(context).pop();
      return;
    }

    final action = await showAmaterasuUnsavedChangesDialog(context);

    if (!mounted) {
      return;
    }

    switch (action) {
      case AmaterasuUnsavedChangesAction.discard:
        setState(() {
          _allowPop = true;
        });

        Navigator.of(context).pop();
        return;

      case AmaterasuUnsavedChangesAction.saveAndExit:
        await _saveProfile(exitAfterSave: true);
        return;

      case AmaterasuUnsavedChangesAction.cancel:
        return;
    }
  }

  Future<void> _changeUsername(UserProfile profile) async {
    final changed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return ProfileUsernameDialog(currentUsername: profile.username);
      },
    );

    if (!mounted || changed != true) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;

    showAmaterasuMessage(context, l10n.profileUsernameChangeSuccess);
  }

  Future<void> _consumeRecoveredProfilePhoto() async {
    if (_recoveryChecked) {
      return;
    }

    _recoveryChecked = true;

    final recoveryService = ref.read(profilePhotoRecoveryServiceProvider);
    final recoveredPath = await recoveryService.consumeRecoveredPath();

    if (!mounted || recoveredPath == null) {
      return;
    }

    final profile = ref.read(currentUserProfileProvider).value;

    if (profile == null) {
      return;
    }

    final storageService = ref.read(profilePhotoStorageServiceProvider);
    final repository = ref.read(userRepositoryProvider);

    final previousPhotoPath = profile.photoPath;
    final recoveredPhoto = XFile(recoveredPath);

    try {
      final uploadResult = await storageService.uploadProfilePhoto(
        recoveredPhoto,
      );

      try {
        await repository.updateProfilePhoto(
          photoUrl: uploadResult.downloadUrl,
          photoPath: uploadResult.storagePath,
        );
      } catch (_) {
        await storageService.deleteProfilePhoto(uploadResult.storagePath);
        rethrow;
      }

      if (previousPhotoPath != null &&
          previousPhotoPath.trim().isNotEmpty &&
          previousPhotoPath != uploadResult.storagePath) {
        try {
          await storageService.deleteProfilePhoto(previousPhotoPath);
        } catch (error) {
          debugPrint(
            'Unable to delete previous recovered profile photo: $error',
          );
        }
      }

      debugPrint(
        'Recovered profile photo uploaded: ${uploadResult.storagePath}',
      );
    } catch (error, stackTrace) {
      debugPrint('Recovered profile photo update failed: $error');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) {
        return;
      }

      final l10n = AppLocalizations.of(context)!;

      showAmaterasuMessage(context, l10n.profilePhotoPickerError);
    }
  }

  Future<void> _changeProfilePhoto(UserProfile profile) async {
    final l10n = AppLocalizations.of(context)!;

    final action = await showProfilePhotoSourceSheet(
      context: context,
      hasCustomPhoto:
          profile.photoUrl != null && profile.photoUrl!.trim().isNotEmpty,
    );

    if (!mounted || action == null) {
      return;
    }

    if (action == ProfilePhotoSourceAction.remove) {
      final storageService = ref.read(profilePhotoStorageServiceProvider);
      final repository = ref.read(userRepositoryProvider);
      final currentPhotoPath = profile.photoPath;

      try {
        if (currentPhotoPath != null && currentPhotoPath.trim().isNotEmpty) {
          await storageService.deleteProfilePhoto(currentPhotoPath);
        }

        await repository.removeProfilePhoto();
      } catch (error) {
        debugPrint('Unable to remove profile photo: $error');

        if (!mounted) {
          return;
        }

        showAmaterasuMessage(context, l10n.profilePhotoRemoveError);
      }

      return;
    }

    final picker = ref.read(profilePhotoPickerServiceProvider);

    try {
      XFile? selectedPhoto;

      switch (action) {
        case ProfilePhotoSourceAction.camera:
          if (kIsWeb) {
            selectedPhoto = await showWebMediaConsentDialog(
              context: context,
              fromCamera: true,
              pickImage: picker.pickFromCamera,
              errorMessage: l10n.profilePhotoPickerError,
            );
            break;
          }

          final recoveryService = ref.read(profilePhotoRecoveryServiceProvider);

          await recoveryService.markPending();

          selectedPhoto = await picker.pickFromCamera();

          if (selectedPhoto != null) {
            await recoveryService.clearPending();
          }

          break;

        case ProfilePhotoSourceAction.gallery:
          if (kIsWeb) {
            selectedPhoto = await showWebMediaConsentDialog(
              context: context,
              fromCamera: false,
              pickImage: picker.pickFromGallery,
              errorMessage: l10n.profilePhotoPickerError,
            );
            break;
          }

          selectedPhoto = await picker.pickFromGallery();
          break;

        case ProfilePhotoSourceAction.remove:
          return;
      }

      if (!mounted || selectedPhoto == null) {
        return;
      }

      final storageService = ref.read(profilePhotoStorageServiceProvider);

      final repository = ref.read(userRepositoryProvider);

      final previousPhotoPath = profile.photoPath;

      final uploadResult = await storageService.uploadProfilePhoto(
        selectedPhoto,
      );

      try {
        await repository.updateProfilePhoto(
          photoUrl: uploadResult.downloadUrl,
          photoPath: uploadResult.storagePath,
        );
      } catch (_) {
        // Firestore non è stato aggiornato:
        // eliminiamo il nuovo file per non lasciare un file orfano.
        await storageService.deleteProfilePhoto(uploadResult.storagePath);

        rethrow;
      }

      // Firestore punta ormai alla nuova foto.
      // Possiamo eliminare in sicurezza quella precedente.
      if (previousPhotoPath != null &&
          previousPhotoPath.trim().isNotEmpty &&
          previousPhotoPath != uploadResult.storagePath) {
        try {
          await storageService.deleteProfilePhoto(previousPhotoPath);
        } catch (error) {
          debugPrint('Unable to delete previous profile photo: $error');
        }
      }

      debugPrint('Profile photo uploaded: ${uploadResult.storagePath}');
    } catch (error, stackTrace) {
      debugPrint('Profile photo update failed: $error');

      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) {
        return;
      }

      showAmaterasuMessage(context, l10n.profilePhotoPickerError);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_recoveryChecked) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _consumeRecoveredProfilePhoto();
      });
    }

    final l10n = AppLocalizations.of(context)!;

    final profileAsync = ref.watch(currentUserProfileProvider);

    return PopScope(
      canPop: _allowPop,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }

        await _handleAttemptToLeave();
      },
      child: Scaffold(
        backgroundColor: _backgroundColor,
        appBar: AppBar(
          backgroundColor: _backgroundColor,
          foregroundColor: _titleColor,
          surfaceTintColor: Colors.transparent,
          title: Text(l10n.settingsProfile),
          actions: [
            profileAsync.maybeWhen(
              data: (profile) {
                if (profile == null) {
                  return const SizedBox.shrink();
                }

                if (_isEditing) {
                  return IconButton(
                    tooltip: l10n.profileSave,
                    onPressed: _isSaving
                        ? null
                        : () {
                            _saveProfile(exitAfterSave: false);
                          },
                    icon: _isSaving
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: AmaterasuLoader(),
                          )
                        : const Icon(
                            (amaterasuRoundedIconsEnabled
                                ? Icons.check_rounded
                                : Icons.check),
                            color: _accentColor,
                          ),
                  );
                }

                // Giro 20 (S112): the word "Modifica", not a lone pencil.
                if (amaterasuPuntiMinoriEnabled) {
                  return TextButton.icon(
                    key: const Key('profile-edit'),
                    onPressed: () => _startEditing(profile),
                    icon: const Icon(Icons.edit_rounded, color: _accentColor),
                    label: Text(
                      l10n.uiEdit,
                      style: const TextStyle(color: _accentColor),
                    ),
                  );
                }
                return IconButton(
                  tooltip: l10n.profileEditTitle,
                  onPressed: () {
                    _startEditing(profile);
                  },
                  icon: const Icon(
                    (amaterasuRoundedIconsEnabled
                        ? Icons.edit_rounded
                        : Icons.edit_outlined),
                    color: _accentColor,
                  ),
                );
              },
              orElse: () => const SizedBox.shrink(),
            ),
          ],
        ),
        body: profileAsync.when(
          loading: () => const Center(child: AmaterasuLoader()),
          error: (_, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(AmaterasuSpacing.lg),
              child: Text(
                l10n.profileSaveError,
                textAlign: TextAlign.center,
                style: const TextStyle(color: _subtitleColor),
              ),
            ),
          ),
          data: (profile) {
            if (profile == null) {
              return Center(
                child: Text(
                  l10n.profileSaveError,
                  style: const TextStyle(color: _subtitleColor),
                ),
              );
            }

            if (!_isEditing) {
              _prepareDraft(profile);
            }

            return _ProfileContent(
              profile: profile,
              isEditing: _isEditing,
              isSaving: _isSaving,
              firstNameController: _firstNameController,
              lastNameController: _lastNameController,
              bioController: _bioController,
              onChangeUsername: () {
                _changeUsername(profile);
              },
              onChangePhoto: () {
                _changeProfilePhoto(profile);
              },
            );
          },
        ),
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({
    required this.profile,
    required this.isEditing,
    required this.isSaving,
    required this.firstNameController,
    required this.lastNameController,
    required this.bioController,
    required this.onChangeUsername,
    required this.onChangePhoto,
  });

  final UserProfile profile;
  final bool isEditing;
  final bool isSaving;

  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController bioController;

  final VoidCallback onChangeUsername;
  final VoidCallback onChangePhoto;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AmaterasuSpacing.md,
        AmaterasuSpacing.legacy20,
        AmaterasuSpacing.md,
        AmaterasuSpacing.xl,
      ),
      children: [
        ProfileHeader(profile: profile, onChangePhoto: onChangePhoto),
        const SizedBox(height: AmaterasuSpacing.lg),
        if (isEditing)
          ProfileEditCard(
            profile: profile,
            isSaving: isSaving,
            firstNameController: firstNameController,
            lastNameController: lastNameController,
            bioController: bioController,
            onChangeUsername: onChangeUsername,
          )
        else
          ProfileViewCard(profile: profile),
      ],
    );
  }
}
