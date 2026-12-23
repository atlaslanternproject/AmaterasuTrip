// Indirizzo completo di una pagina dell'app da condividere (giro 11, J):
// sul web quello del sito aperto (così l'anteprima dà link dell'anteprima),
// altrove il sito vero.

import 'package:flutter/foundation.dart' show kIsWeb;

/// The public site.
const amaterasuSiteOrigin = 'https://amaterasutrip.web.app';

/// [path] (starting with "/") on the site the app runs on.
String amaterasuSiteUrl(String path) {
  final here = Uri.base;
  final origin = kIsWeb && here.scheme == 'https'
      ? here.origin
      : amaterasuSiteOrigin;
  return '$origin$path';
}
