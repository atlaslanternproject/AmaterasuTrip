// Interruttori del giro 20 (2.1.7 e 2.1.8): correzioni del collaudo dal
// vivo. Seguono amaterasu210 (acceso di serie, come il giro 19), così
// check_all prova anche lo stato spento. Importare amaterasu_flags.dart.

import 'amaterasu_flags_210.dart';

/// Punto 3: Annulla, Esc, Indietro e il tocco fuori chiedono prima di
/// buttare via quello che si è scritto.
const bool amaterasuAvvisoModificheEnabled = amaterasu210;
