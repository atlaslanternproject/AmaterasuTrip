// Interruttori del giro 20 (2.1.7 e 2.1.8): correzioni del collaudo dal
// vivo. Seguono amaterasu210 (acceso di serie, come il giro 19), così
// check_all prova anche lo stato spento. Importare amaterasu_flags.dart.

import 'amaterasu_flags.dart' show amaterasuPreview;
import 'amaterasu_flags_210.dart';

/// Punto 3: Annulla, Esc, Indietro e il tocco fuori chiedono prima di
/// buttare via quello che si è scritto.
const bool amaterasuAvvisoModificheEnabled = amaterasu210;

/// Punto 9: un'ora scritta male non sparisce: "2130" diventa 21:30, se non
/// è chiaro c'è l'errore sotto il campo; la fine non va prima dell'inizio.
const bool amaterasuOreScritteEnabled = amaterasu210;

/// Punto 10: tutte le città del viaggio in Home, Informazioni (dove si
/// aggiungono e si tolgono) e Statistiche.
const bool amaterasuCittaViaggioEnabled = amaterasu210;

/// Punti 55 e 25: "Usa la cartella del Drive" accanto ai link, e i
/// pulsanti Drive sempre visibili a chi modifica, con il motivo se non vanno.
const bool amaterasuUsaCartellaEnabled = amaterasu210;

/// Punti 14 e 16: i collegamenti "aggiungi" aprono subito il "Nuovo"
/// della pagina (?add=1), non l'elenco.
const bool amaterasuApriNuovoEnabled = amaterasu210;

/// Gruppo B: i pulsanti fanno quello che dicono (Indicazioni solo con un
/// luogo, Archivia qui, Conti apre Conti, la voce della mappa, le righe).
const bool amaterasuPulsantiVeriEnabled = amaterasu210;

/// Gruppo C: i moduli. Avanti si ferma al passo con il campo obbligatorio
/// vuoto e dice cosa manca; l'errore sparisce appena il campo va bene.
const bool amaterasuModuliChiariEnabled = amaterasu210;

/// Gruppo D: mappa, dati e testi (codici aeroporto, "Sei in pari", FAQ,
/// singolare e plurale, Solo lettura senza pulsanti che il server rifiuta).
const bool amaterasuDatiTestiEnabled = amaterasu210;

/// Gruppo E (2.1.8): i punti minori di VERIFICA-168 (margini, date, barre,
/// frecce, Aggiorna, doppioni e testi nelle sezioni). Ritocchi della
/// grafica nuova: anche con l'anteprima accesa.
const bool amaterasuPuntiMinoriEnabled = amaterasu210 && amaterasuPreview;
