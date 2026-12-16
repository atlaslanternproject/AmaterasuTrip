// Widget radice dell'app: MaterialApp con tema, lingua scelta e router.
// Gestisce anche il ritorno all'invito dopo l'accesso.

import 'package:flutter/material.dart';
import 'package:amaterasutrip/core/widgets/feedback/amaterasu_offline_card.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_tip_overlay.dart';
import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/accessibility/amaterasu_accessibility.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:amaterasutrip/core/appearance/amaterasu_appearance_provider.dart';

import '../core/theme/app_theme.dart';
import '../features/profile/providers/user_provider.dart';
import '../features/settings/providers/language_provider.dart';
import '../l10n/app_localizations.dart';
import 'router.dart';
import 'package:amaterasutrip/core/theme/amaterasu_page_transitions.dart';
import 'package:amaterasutrip/core/widgets/mascot/hikari_welcome_tour.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AmaterasuTripApp extends ConsumerStatefulWidget {
  const AmaterasuTripApp({super.key});

  @override
  ConsumerState<AmaterasuTripApp> createState() => _AmaterasuTripAppState();
}

class _AmaterasuTripAppState extends ConsumerState<AmaterasuTripApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    _restoreImmersiveMode();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _restoreImmersiveMode();
      _recoverPendingProfilePhoto();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      _restoreImmersiveMode();
    }
  }

  Future<void> _restoreImmersiveMode() async {
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  Future<void> _recoverPendingProfilePhoto() async {
    final recoveryService = ref.read(profilePhotoRecoveryServiceProvider);

    final isPending = await recoveryService.isPending();

    if (!isPending) {
      return;
    }

    final picker = ref.read(profilePhotoPickerServiceProvider);

    try {
      final recoveredPhoto = await picker.retrieveLostPhoto();

      if (recoveredPhoto == null) {
        await recoveryService.clearRecovery();
        return;
      }

      await recoveryService.saveRecoveredPath(recoveredPhoto.path);

      await recoveryService.clearPending();

      debugPrint('Recovered profile photo: ${recoveredPhoto.path}');

      amaterasuRouter.go('/settings/profile');
    } catch (error, stackTrace) {
      debugPrint('Profile photo recovery failed: $error');

      debugPrintStack(stackTrace: stackTrace);

      await recoveryService.clearRecovery();
    }
  }

  /// Signed in or not, for the welcome tour (opened once).
  late final Stream<bool> _signedIn = FirebaseAuth.instance
      .authStateChanges()
      .map((user) => user != null);

  @override
  Widget build(BuildContext context) {
    final locale = ref.watch(languageProvider);
    final textScale = ref.watch(
      amaterasuAppearanceProvider.select((a) => a.textScale),
    );

    // Blocco G: Accessibilità (font, spazio, grassetto, animazioni).
    final access = amaterasuSettingsV2Enabled
        ? ref.watch(amaterasuAccessibilityProvider)
        : const AmaterasuAccessibility();

    return MaterialApp.router(
      title: 'Amaterasu Trip',
      theme: amaterasuPopupUnicoEnabled
          // Quinto giro (blocco D): never two pages on top of each other.
          ? access
                .themeOf(appTheme)
                .copyWith(pageTransitionsTheme: amaterasuPageTransitionsTheme)
          : access.themeOf(appTheme),
      routerConfig: amaterasuRouter,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      // Text size chosen in Settings > Appearance (100-130 %, Extra E3).
      builder: (context, child) => MediaQuery(
        data: access.mediaOf(
          MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale / 100)),
        ),
        child: amaterasuSettingsV2Enabled
            ? Stack(
                children: [
                  child ?? const SizedBox.shrink(),
                  // Decisione 11: card fissa "Senza rete".
                  const AmaterasuOfflineCard(),
                  // Blocco J: suggerimento di Hikari della pagina aperta.
                  // Quinto giro (scelta 1): the welcome tour instead of a
                  // tip on every page.
                  if (amaterasuGiroBenvenutoEnabled)
                    HikariWelcomeGate(signedIn: _signedIn)
                  else if (amaterasuTipsEnabled)
                    HikariTipOverlay(router: amaterasuRouter),
                ],
              )
            : child ?? const SizedBox.shrink(),
      ),
    );
  }
}
