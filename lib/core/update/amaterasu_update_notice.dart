// Avviso "Nuova versione disponibile" (solo sito): tornando sulla scheda
// l'app legge version.json al massimo ogni [amaterasuUpdateInterval] e, se
// il sito ha una build più nuova, propone di ricaricare. "Più tardi" non
// ripropone la stessa build fino al prossimo avvio. Regola in decideUpdate.

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../l10n/app_localizations.dart';
import '../config/amaterasu_flags.dart';
import '../widgets/dialogs/amaterasu_confirm.dart';
import '../widgets/dialogs/amaterasu_popup_queue.dart';
import 'amaterasu_remote_version.dart';

/// At most one small request to our site every 30 minutes.
const Duration amaterasuUpdateInterval = Duration(minutes: 30);

DateTime? _lastCheck;
int? _dismissedBuild;

/// True when the published build is newer than the open one, it was not
/// postponed with "Più tardi" and the last check is old enough.
bool decideUpdate({
  required int? current,
  required int? deployed,
  int? dismissed,
}) =>
    current != null &&
    deployed != null &&
    deployed > current &&
    deployed != dismissed;

/// True when enough time passed since [last] to check again.
bool shouldCheckNow(DateTime? last, DateTime now) =>
    last == null || now.difference(last) >= amaterasuUpdateInterval;

/// Checks the site version and, if newer, asks to reload. Never throws.
Future<void> checkAmaterasuUpdate(BuildContext context) async {
  if (!kIsWeb || !amaterasuUpdateNoticeEnabled) return;
  try {
    final now = DateTime.now();
    if (!shouldCheckNow(_lastCheck, now)) return;
    _lastCheck = now;
    final current = int.tryParse(
      (await PackageInfo.fromPlatform()).buildNumber,
    );
    final deployed = await fetchDeployedBuild();
    if (!decideUpdate(
      current: current,
      deployed: deployed,
      dismissed: _dismissedBuild,
    )) {
      return;
    }
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context)!;
    Future<bool> ask() => confirmAmaterasuAction(
      context,
      title: l10n.updateNoticeTitle,
      body: l10n.updateNoticeBody,
      confirmLabel: l10n.updateNoticeReload,
      icon: (amaterasuRoundedIconsEnabled
          ? Icons.system_update_alt_rounded
          : Icons.system_update_alt),
      keyPrefix: 'update-notice',
      cancelLabel: l10n.updateNoticeLater,
    );
    // Giro 11 (B1): in the queue of the popups that open by themselves.
    final reload = amaterasuPopupBarraEnabled
        ? await AmaterasuPopupQueue.run(
                () async => context.mounted ? await ask() : false,
              ) ??
              false
        : await ask();
    reload ? reloadPage() : _dismissedBuild = deployed;
  } catch (_) {
    // A bonus: never an error for the user.
  }
}

/// Lets tests start again.
@visibleForTesting
void resetAmaterasuUpdateNotice() {
  _lastCheck = null;
  _dismissedBuild = null;
}
