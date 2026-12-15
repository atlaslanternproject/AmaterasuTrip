// Dialogo mostrato sul Web prima di usare fotocamera o galleria,
// per spiegare all'utente cosa sta per succedere. Con
// amaterasuImageCropEnabled la foto scelta passa dal ritaglio (passo 6u).

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_image_crop.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

Future<XFile?> showWebMediaConsentDialog({
  required BuildContext context,
  required bool fromCamera,
  required Future<XFile?> Function() pickImage,
  required String errorMessage,
}) async {
  final file = await _consent(
    context: context,
    fromCamera: fromCamera,
    pickImage: pickImage,
    errorMessage: errorMessage,
  );
  if (file == null || !amaterasuImageCropEnabled || !context.mounted) {
    return file;
  }
  return amaterasuCropImage(context, file);
}

Future<XFile?> _consent({
  required BuildContext context,
  required bool fromCamera,
  required Future<XFile?> Function() pickImage,
  required String errorMessage,
}) {
  final l10n = AppLocalizations.of(context)!;

  return showDialog<XFile?>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      bool isPicking = false;
      bool hasError = false;

      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(
              fromCamera ? l10n.webMediaCameraTitle : l10n.webMediaGalleryTitle,
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fromCamera
                      ? l10n.webMediaCameraBody
                      : l10n.webMediaGalleryBody,
                ),
                if (hasError) ...[
                  const SizedBox(height: AmaterasuSpacing.sm2),
                  Text(
                    errorMessage,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: isPicking
                    ? null
                    : () => Navigator.of(dialogContext).pop(),
                child: Text(
                  MaterialLocalizations.of(context).cancelButtonLabel,
                ),
              ),
              FilledButton(
                onPressed: isPicking
                    ? null
                    : () {
                        setDialogState(() {
                          isPicking = true;
                          hasError = false;
                        });

                        // Il picker parte direttamente dal clic dell'utente.
                        // Nessun await prima dell'apertura del browser picker.
                        Future<XFile?> selection;

                        try {
                          selection = pickImage();
                        } catch (_) {
                          if (dialogContext.mounted) {
                            setDialogState(() {
                              isPicking = false;
                              hasError = true;
                            });
                          }
                          return;
                        }

                        selection.then(
                          (file) {
                            if (dialogContext.mounted) {
                              Navigator.of(dialogContext).pop(file);
                            }
                          },
                          onError: (Object error, StackTrace stackTrace) {
                            if (dialogContext.mounted) {
                              setDialogState(() {
                                isPicking = false;
                                hasError = true;
                              });
                            }
                          },
                        );
                      },
                child: Text(l10n.webMediaContinue),
              ),
            ],
          );
        },
      );
    },
  );
}
