// Correzione 2.1.1: chi arriva da /invito/<nome> e accede (email o Google)
// o si registra torna all'invito, non alla Home. Segue ogni tappa del
// percorso come la fanno le pagine di accesso e le regole delle rotte.

import 'dart:io';

import 'package:amaterasutrip/core/config/amaterasu_flags.dart';
import 'package:amaterasutrip/core/navigation/auth_route_guard.dart';
import 'package:amaterasutrip/core/navigation/invite_auth_return.dart';
import 'package:flutter_test/flutter_test.dart';

const _invite = '/invito/giappone-2027-volpe-blu';

String? _guard(String location, {required bool auth, bool verified = true}) {
  final uri = Uri.parse(location);
  return AuthRouteGuard.redirect(
    isAuthenticated: auth,
    isEmailVerified: verified,
    matchedLocation: uri.path,
    uri: uri,
  );
}

void main() {
  test('dall\'invito si va all\'accesso portando il ritorno', () {
    if (!amaterasuLinkLeggibiliEnabled) return;
    // Senza account la pagina dell'invito si apre.
    expect(_guard(_invite, auth: false), isNull);
    final login = InviteAuthReturn.route('/', _invite);
    expect(Uri.parse(login).queryParameters['returnTo'], _invite);
    // Pagina di accesso senza account: resta lì con il ritorno.
    expect(_guard(login, auth: false), isNull);
  });

  test('email: accesso, registrazione e verifica tornano all\'invito', () {
    if (!amaterasuLinkLeggibiliEnabled) return;
    // Accesso con email verificata (login_card_login).
    expect(InviteAuthReturn.destinationOrHome(_invite), _invite);
    // Accesso appena fatto mentre si è ancora su "/": la regola delle rotte.
    expect(_guard(InviteAuthReturn.route('/', _invite), auth: true), _invite);
    // Registrazione: "/register" porta il ritorno, poi la verifica email.
    final register = InviteAuthReturn.route('/register', _invite);
    expect(_guard(register, auth: false), isNull);
    final verify = InviteAuthReturn.route('/verify-email', _invite);
    expect(_guard(verify, auth: true, verified: false), isNull);
    // Email verificata: dalla verifica e dalla registrazione all'invito.
    expect(_guard(verify, auth: true), _invite);
    expect(_guard(register, auth: true), _invite);
    // Email non ancora verificata: l'invito resta aperto.
    expect(_guard(_invite, auth: true, verified: false), isNull);
  });

  test('Google: utente già noto o nuovo (scelta username) torna all\'invito',
      () {
    if (!amaterasuLinkLeggibiliEnabled) return;
    final google = InviteAuthReturn.route('/google-auth', _invite);
    expect(_guard(google, auth: false), isNull);
    expect(_guard(google, auth: true), isNull);
    final username = InviteAuthReturn.route('/create-username', _invite);
    expect(_guard(username, auth: true), isNull);
    expect(
      InviteAuthReturn.destinationOrHome(
        Uri.parse(username).queryParameters['returnTo'],
      ),
      _invite,
    );
  });

  test('le pagine di accesso passano sempre il ritorno', () {
    const files = {
      'lib/features/auth/presentation/widgets/login_card_login.dart': 4,
      'lib/features/auth/presentation/pages/google_auth.dart': 4,
      'lib/features/auth/presentation/pages/create_username_page.dart': 1,
      'lib/features/auth/presentation/pages/verify_email_page.dart': 1,
      'lib/features/auth/presentation/widgets/register_card_parts.dart': 3,
    };
    for (final MapEntry(key: path, value: min) in files.entries) {
      final text = File(path).readAsStringSync();
      final uses = RegExp(r'widget\.returnTo').allMatches(text).length;
      expect(uses, greaterThanOrEqualTo(min), reason: path);
      expect(text, isNot(contains("context.go('/home')")), reason: path);
    }
  });
}
