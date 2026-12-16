// Sezione per l'esportazione dei propri dati (1.114.0): "Scarica i miei
// dati" crea nel browser un solo file JSON con profilo e viaggi
// (PersonalDataExport), che vale anche come backup. Nessun server.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/files/amaterasu_files.dart';
import 'package:amaterasutrip/core/widgets/buttons/amaterasu_button.dart';
import 'package:amaterasutrip/features/settings/data/services/personal_data_export.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/settings/presentation/pages/privacy/privacy_expenses_report_link.dart';

class PrivacyExportPage extends StatefulWidget {
  const PrivacyExportPage({
    super.key,
    this.reader,
    this.uid,
    this.download = amaterasuDownloadText,
  });

  /// For the tests; by default Firestore and the signed-in user.
  final PersonalDataReader? reader;
  final String? uid;
  final bool Function(String name, String mime, String text) download;

  @override
  State<PrivacyExportPage> createState() => _PrivacyExportPageState();
}

class _PrivacyExportPageState extends State<PrivacyExportPage> {
  static const Color _titleColor = AmaterasuColors.textPrimary;
  static const Color _textColor = AmaterasuColors.textSecondary;
  static const Color _accentColor = AmaterasuColors.accentGoldDark;

  bool _busy = false;

  Future<void> _export() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final uid = widget.uid ?? FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    setState(() => _busy = true);
    try {
      final reader =
          widget.reader ??
          FirestorePersonalDataReader(FirebaseFirestore.instance);
      final now = DateTime.now();
      final data = await PersonalDataExport.collect(reader, uid, now: now);
      final ok = widget.download(
        PersonalDataExport.fileName(now),
        'application/json;charset=utf-8',
        PersonalDataExport.text(data),
      );
      if (!ok) throw StateError('download');
      showAmaterasuMessageOn(messenger, l10n.privacyExportDone);
    } catch (_) {
      showAmaterasuMessageOn(messenger, l10n.privacyExportError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          (amaterasuRoundedIconsEnabled
              ? Icons.download_for_offline_rounded
              : Icons.download_for_offline_outlined),
          color: _accentColor,
          size: 40,
        ),
        const SizedBox(height: AmaterasuSpacing.legacy20),
        Text(
          l10n.privacyExportHeading,
          style: const TextStyle(
            color: _titleColor,
            fontSize: AmaterasuTextSize.title,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.sm2),
        Text(
          l10n.privacyExportBody,
          style: const TextStyle(
            color: _textColor,
            fontSize: AmaterasuTextSize.body,
            height: 1.55,
          ),
        ),
        const SizedBox(height: AmaterasuSpacing.md),
        AmaterasuButton.primary(
          key: const Key('privacy-export-download'),
          icon: Icons.download_rounded,
          label: _busy ? l10n.privacyExportBusy : l10n.privacyExportButton,
          onPressed: _busy ? null : _export,
        ),
        // Terzo giro, blocco D: the expenses report of each trip.
        if (amaterasuEsportaReportEnabled) const PrivacyExpensesReportLink(),
      ],
    );
  }
}
