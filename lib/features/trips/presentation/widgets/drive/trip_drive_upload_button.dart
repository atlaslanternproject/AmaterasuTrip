// Blocco H (2.1.0): pulsante comune "Aggiungi un file (foto o PDF)" di
// Spese, Ricordi e Prenotazioni. Carica il file nella cartella Drive del
// viaggio e passa il link a chi lo usa; se non riesce, popup al centro con
// "Riprova" e "Incolla un link" (il resto si salva comunque).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/files/amaterasu_picked_file.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_confirm.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_mood.dart';
import 'package:amaterasutrip/features/trips/data/services/drive_upload_naming.dart';
import 'package:amaterasutrip/features/trips/providers/trip_drive_upload_provider.dart';
import 'package:amaterasutrip/features/trips/providers/trip_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

class TripDriveUploadButton extends StatelessWidget {
  const TripDriveUploadButton({
    super.key,
    required this.tripId,
    required this.keyPrefix,
    required this.path,
    required this.date,
    required this.title,
    required this.onUploaded,
  });

  final String tripId;
  final String keyPrefix;

  /// Subfolders inside the trip folder (read at the tap).
  final List<String> Function() path;
  final DateTime Function() date;
  final String Function() title;
  final ValueChanged<String> onUploaded;

  @override
  Widget build(BuildContext context) {
    // A form shown outside the app (some tests) has no trip to read.
    try {
      ProviderScope.containerOf(context, listen: false);
    } on StateError {
      return const SizedBox.shrink();
    }
    return _Button(this);
  }
}

class _Button extends ConsumerStatefulWidget {
  const _Button(this.widget);

  final TripDriveUploadButton widget;

  @override
  ConsumerState<_Button> createState() => _State();
}

class _State extends ConsumerState<_Button> {
  TripDriveUploadButton get _w => super.widget.widget;

  bool _busy = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return switch (ref.watch(tripDriveUploadModeProvider(_w.tripId))) {
      TripDriveUploadMode.none => const SizedBox.shrink(),
      TripDriveUploadMode.linkOnce => Padding(
        padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
        child: Text(
          l10n.driveUploadLinkOnce,
          key: Key('${_w.keyPrefix}-drive-link-once'),
          style: const TextStyle(color: AmaterasuColors.textMuted),
        ),
      ),
      TripDriveUploadMode.upload => Padding(
        padding: const EdgeInsets.only(top: AmaterasuSpacing.sm),
        child: Align(
          alignment: Alignment.centerLeft,
          child: AmaterasuButton.secondary(
            key: Key('${_w.keyPrefix}-drive-upload'),
            icon: Icons.upload_file_rounded,
            label: _busy ? l10n.driveUploadBusy : l10n.driveUploadAdd,
            onPressed: _busy ? null : _start,
          ),
        ),
      ),
    };
  }

  Future<void> _start() async {
    final file = await ref.read(tripDriveUploaderProvider).pick();
    if (file != null && mounted) await _send(file);
  }

  Future<void> _send(AmaterasuPickedFile file) async {
    final l10n = AppLocalizations.of(context)!;
    final folderId = ref
        .read(tripProvider(_w.tripId))
        .asData
        ?.value
        ?.cloudArchive
        ?.folderId;
    setState(() => _busy = true);
    String? link;
    try {
      if (folderId == null || folderId.isEmpty) throw StateError('no folder');
      link = await ref
          .read(tripDriveUploaderProvider)
          .upload(
            folderId: folderId,
            path: _w.path(),
            fileName: driveFileName(
              date: _w.date(),
              title: _w.title(),
              originalName: file.name,
              extension: file.extension,
            ),
            file: file,
          );
    } catch (_) {
      link = null;
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (link != null) {
      _w.onUploaded(link);
      showAmaterasuMessage(context, l10n.driveUploadDone);
      return;
    }
    final retry = await confirmAmaterasuAction(
      context,
      title: l10n.driveUploadFailedTitle,
      body: l10n.driveUploadFailedBody,
      confirmLabel: l10n.driveUploadRetry,
      cancelLabel: l10n.driveUploadPasteLink,
      icon: Icons.cloud_off_rounded,
      mascot: HikariMoods.networkError,
      keyPrefix: '${_w.keyPrefix}-drive-failed',
    );
    if (retry && mounted) await _send(file);
  }
}
