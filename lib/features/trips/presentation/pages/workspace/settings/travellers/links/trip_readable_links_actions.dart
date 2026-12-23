// Azioni comuni della pagina "Link leggibili" (giro 11, J, 2.1.0): esegue
// una chiamata al server, rilegge lo stato dei link e, se non riesce,
// mostra l'avviso comune. Copia un link negli appunti.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/widgets/dialogs/amaterasu_message.dart';
import 'package:amaterasutrip/features/trips/providers/trip_readable_links_provider.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';

/// Runs [action] on the server, then reloads the links of [tripId].
Future<void> runReadableLinkAction(
  BuildContext context,
  WidgetRef ref,
  String tripId,
  Future<void> Function() action,
) async {
  final l10n = AppLocalizations.of(context)!;
  try {
    await action();
  } catch (_) {
    if (context.mounted) showAmaterasuMessage(context, l10n.readableLinksError);
  }
  ref.invalidate(tripReadableLinksProvider(tripId));
}

/// Copies [url] and says so.
Future<void> copyReadableLink(BuildContext context, String url) async {
  final l10n = AppLocalizations.of(context)!;
  await Clipboard.setData(ClipboardData(text: url));
  if (context.mounted) showAmaterasuMessage(context, l10n.readableLinksCopied);
}
