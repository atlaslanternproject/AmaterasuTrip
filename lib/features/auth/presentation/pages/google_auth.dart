// Schermata che esegue l'accesso con Google e gestisce gli errori.

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/widgets/common/amaterasu_loader.dart';
import 'package:flutter/foundation.dart' show kDebugMode, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';
import 'package:amaterasutrip/core/navigation/invite_auth_return.dart';
import 'package:amaterasutrip/features/auth/providers/auth_controller.dart';
import 'package:amaterasutrip/l10n/app_localizations.dart';
import 'package:amaterasutrip/core/theme/amaterasu_spacing.dart';
import 'package:amaterasutrip/core/theme/amaterasu_text_size.dart';

class GoogleAuth extends ConsumerStatefulWidget {
  const GoogleAuth({super.key, this.returnTo});

  final String? returnTo;
  @override
  ConsumerState<GoogleAuth> createState() => _GoogleAuthState();
}

class _GoogleAuthState extends ConsumerState<GoogleAuth> {
  String? error;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!kIsWeb) _login();
    });
  }

  Future<void> _login() async {
    final l10n = AppLocalizations.of(context)!;
    try {
      final credential = await ref
          .read(authControllerProvider)
          .loginWithGoogle();
      if (!mounted) return;
      if (credential == null) {
        context.go(InviteAuthReturn.route('/', widget.returnTo));
        return;
      }
      final user = credential.user;
      if (user == null) {
        context.go(InviteAuthReturn.route('/', widget.returnTo));
        return;
      }
      debugPrint("GOOGLE LOGIN OK");
      if (kDebugMode) debugPrint("UID: ${user.uid}");
      if (kDebugMode) debugPrint("EMAIL: ${user.email}");
      final playerDoc = await FirebaseFirestore.instance
          .collection('viaggiatori')
          .doc(user.uid)
          .get();
      if (!mounted) return;
      if (playerDoc.exists) {
        debugPrint("PLAYER ESISTE -> HOME");
        context.go(InviteAuthReturn.destinationOrHome(widget.returnTo));
      } else {
        debugPrint("PLAYER NON ESISTE -> CREATE USERNAME");
        context.go(InviteAuthReturn.route('/create-username', widget.returnTo));
      }
    } catch (e) {
      debugPrint("GOOGLE AUTH ERROR");
      debugPrint(e.toString());
      if (!mounted) return;
      setState(() {
        error = l10n.authGoogleSignInError;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: Center(
        child: kIsWeb && error == null
            ? ElevatedButton(
                onPressed: _login,
                child: Text(l10n.commonGoogleSignIn),
              )
            : error == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const AmaterasuLoader(),
                  const SizedBox(height: AmaterasuSpacing.lg),
                  Text(
                    l10n.authGoogleSigningIn,
                    style: const TextStyle(
                      fontSize: AmaterasuTextSize.legacy18,
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    (amaterasuRoundedIconsEnabled
                        ? Icons.error_rounded
                        : Icons.error_outline),
                    size: 48,
                    color: Colors.red,
                  ),
                  const SizedBox(height: AmaterasuSpacing.md),
                  Text(error!),
                  const SizedBox(height: AmaterasuSpacing.lg),
                  ElevatedButton(
                    onPressed: kIsWeb ? _login : null,
                    child: Text(l10n.authRetry),
                  ),
                ],
              ),
      ),
    );
  }
}
