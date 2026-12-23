// Pagina "Supporto" (prima "Assistenza") delle Impostazioni globali: segnala un problema,
// suggerisci un'idea e contatti, tutti per email (stesso flusso,
// AmaterasuSupportEmail). Stato dell'app in
// Informazioni; informativa e conformità in Privacy e legale.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:flutter/material.dart';

import 'package:amaterasutrip/core/theme/amaterasu_colors.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_settings_card.dart';
import 'package:amaterasutrip/core/widgets/settings/amaterasu_group_label.dart';
import 'package:amaterasutrip/features/support/data/amaterasu_support_email.dart';
import 'package:amaterasutrip/features/support/presentation/support_faq.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AmaterasuColors.page,
      appBar: AppBar(
        backgroundColor: AmaterasuColors.page,
        elevation: 0,
        title: Text(
          amaterasuImpostazioniTavoleEnabled
              ? l10n.settingsSupportV2
              : l10n.supportTitle,
          style: const TextStyle(
            color: AmaterasuColors.textPrimary,
            fontSize: AmaterasuTextSize.display,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        key: const Key('support-page'),
        padding: const EdgeInsets.fromLTRB(
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.sm2,
          AmaterasuSpacing.legacy20,
          AmaterasuSpacing.xl,
        ),
        children: [
          // Terzo giro, blocco D (tavola Supporto): questions first, then
          // "Scrivici" with the same cards. Off until the draft is approved.
          if (amaterasuSupportoFaqEnabled) ...[
            const SupportFaqSection(),
            AmaterasuGroupLabel(l10n.supportWriteUs),
          ],
          AmaterasuSettingsCard(
            key: const Key('support-bug'),
            icon: (amaterasuRoundedIconsEnabled
                ? Icons.bug_report_rounded
                : Icons.bug_report_outlined),
            title: l10n.supportReportProblem,
            subtitle: l10n.supportReportProblemSubtitle,
            onTap: () =>
                AmaterasuSupportEmail.report(context, AmaterasuSupportKind.bug),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy10),
          AmaterasuSettingsCard(
            key: const Key('support-idea'),
            icon: Icons.lightbulb_outline_rounded,
            title: l10n.supportSuggestIdea,
            subtitle: l10n.supportSuggestIdeaSubtitle,
            onTap: () => AmaterasuSupportEmail.report(
              context,
              AmaterasuSupportKind.idea,
            ),
          ),
          const SizedBox(height: AmaterasuSpacing.legacy10),
          AmaterasuSettingsCard(
            key: const Key('support-contacts'),
            icon: Icons.mail_outline_rounded,
            title: l10n.supportContacts,
            subtitle: l10n.supportContactsSubtitle,
            onTap: AmaterasuSupportEmail.contact,
          ),
          const SizedBox(height: AmaterasuSpacing.sm2),
          Text(
            l10n.supportNoTracking,
            style: const TextStyle(
              color: AmaterasuColors.textMuted,
              fontSize: AmaterasuTextSize.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
