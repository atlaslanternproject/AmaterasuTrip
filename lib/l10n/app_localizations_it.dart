// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get accountRecoveryTitle => 'Sicurezza e recupero';

  @override
  String get accountRecoveryStatus => 'In preparazione';

  @override
  String get accountRecoveryStatusTitle => 'Recupero cifrato non ancora attivo';

  @override
  String get accountRecoveryStatusDescription => 'La funzione è in sviluppo. Non è stato creato alcun backup dei tuoi dati tramite questa schermata.';

  @override
  String get accountRecoverySectionTitle => 'Come funzionerà';

  @override
  String get accountRecoveryCodeTitle => 'Codice personale';

  @override
  String get accountRecoveryCodeDescription => 'Potrai generare un codice di recupero da conservare in un luogo sicuro.';

  @override
  String get accountRecoveryStorageTitle => 'Dati protetti';

  @override
  String get accountRecoveryStorageDescription => 'Il codice servirà a recuperare le chiavi dei dati ancora accessibili al tuo account.';

  @override
  String get accountRecoveryDeviceTitle => 'Nuovo dispositivo';

  @override
  String get accountRecoveryDeviceDescription => 'Il recupero richiederà verifiche di sicurezza prima di autorizzare un nuovo dispositivo.';

  @override
  String get accountRecoveryNotice => 'Il recupero della password e il recupero dei dati cifrati sono due procedure differenti.';

  @override
  String get webMediaCameraTitle => 'Aprire la fotocamera?';

  @override
  String get webMediaCameraBody => 'Amaterasu aprirà la fotocamera, se supportata dal browser. In alternativa, potrai scegliere un\'immagine dal dispositivo. Nessuna foto verrà utilizzata senza una tua scelta.';

  @override
  String get webMediaGalleryTitle => 'Selezionare una foto?';

  @override
  String get webMediaGalleryBody => 'Potrai scegliere una foto dal dispositivo. Amaterasu utilizzerà soltanto il file che selezioni, senza accedere all\'intera galleria.';

  @override
  String get webMediaContinue => 'Continua';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get authWelcomeBack => 'Bentornato';

  @override
  String get authSignInSubtitle => 'Accedi per ritrovare i tuoi viaggi.';

  @override
  String get authContinueGoogle => 'Continua con Google';

  @override
  String get authRegisterSubtitle => 'Gratis. Ti chiediamo solo username, email e password.';

  @override
  String get authPasswordHint => 'Password';

  @override
  String get authForgotPassword => 'Recupera password';

  @override
  String get authInsertEmail => 'Inserisci Email';

  @override
  String get authCancel => 'Annulla';

  @override
  String get authPasswordResetEmailSent => 'Ti abbiamo inviato un\'email per reimpostare la password. Controlla la posta in arrivo e, se non la trovi, anche la cartella Spam o Posta indesiderata.';

  @override
  String get authContinue => 'Continua';

  @override
  String get authForgotPasswordQuestion => 'Password dimenticata?';

  @override
  String get authStaySignedIn => 'Rimani connesso';

  @override
  String get authSigningIn => 'Accesso...';

  @override
  String get authSignIn => 'Accedi';

  @override
  String get authNoAccountRegister => 'Non hai un account? Registrati';

  @override
  String get authLoginErrorUserNotFound => 'Nessun viaggiatore trovato con queste credenziali.';

  @override
  String get authLoginErrorWrongPassword => 'La password inserita non è corretta.';

  @override
  String get authLoginErrorInvalidEmail => 'Questa email non sembra valida.';

  @override
  String get authLoginErrorGeneric => 'Accesso negato. Riprova.';

  @override
  String get authCreateAccount => 'Crea il tuo account';

  @override
  String get authUsernameHint => 'Username';

  @override
  String get authEmailHint => 'Email';

  @override
  String get authConfirmPasswordHint => 'Conferma password';

  @override
  String get authRegister => 'Registrati';

  @override
  String get authRegisterFillFields => 'Compila tutti i campi richiesti.';

  @override
  String get authRegisterPasswordsMismatch => 'Le password non coincidono.';

  @override
  String get authRegisterEmailAlreadyInUse => 'Esiste già un account associato a questo indirizzo email.';

  @override
  String get authRegisterWeakPassword => 'La password scelta è troppo debole.';

  @override
  String get authRegisterInvalidEmail => 'L\'indirizzo email inserito non è valido.';

  @override
  String get authRegisterGenericError => 'Impossibile completare la registrazione. Riprova.';

  @override
  String get authAlreadyHaveAccountSignIn => 'Hai già un account? Accedi';

  @override
  String get authGoogleSignInError => 'Impossibile completare l\'accesso con Google.';

  @override
  String get authGoogleSigningIn => 'Accesso con Google...';

  @override
  String get authRetry => 'Riprova';

  @override
  String get authVerifyEmailNotVerified => 'L\'indirizzo email non è ancora stato verificato. Controlla la posta in arrivo e, se non trovi l\'email, anche la cartella Spam o Posta indesiderata.';

  @override
  String get authVerifyEmailSent => 'Email di verifica inviata. Controlla la posta in arrivo e, se non la trovi, anche la cartella Spam o Posta indesiderata.';

  @override
  String get authVerifyEmailTitle => 'Verifica il tuo indirizzo email';

  @override
  String get authVerifyEmailDescription => 'Abbiamo inviato una email di verifica al tuo indirizzo.\n\nAprila e conferma il tuo account prima di entrare nella Taverna.\n\nSe non la trovi, controlla anche la cartella Spam o Posta indesiderata!';

  @override
  String get authVerifyEmailConfirmed => 'Ho verificato';

  @override
  String get authVerifyEmailResend => 'Reinvia email';

  @override
  String get authVerifyCheckMail => 'Controlla la posta';

  @override
  String authVerifySentTo(String email) {
    return 'Ti abbiamo mandato un link a $email. Aprilo per attivare l’account.';
  }

  @override
  String get authVerifyHikari => 'Se non la trovi, guarda anche in Spam o Promozioni.';

  @override
  String get authVerifyContinue => 'Ho verificato, continua';

  @override
  String get authVerifyResendLink => 'Mandami di nuovo il link';

  @override
  String authVerifyWait(int seconds) {
    return 'Puoi richiederlo di nuovo tra $seconds secondi.';
  }

  @override
  String get createUsernameTitle => 'Crea Username';

  @override
  String get createUsernameSubtitle => 'Scegli il tuo nome viaggiatore';

  @override
  String get createUsernameContinue => 'Continua';

  @override
  String get createUsernameRequired => 'Inserisci un username';

  @override
  String get createUsernameGoogleUserNotFound => 'Utente Google non trovato. Riprova';

  @override
  String get createUsernameAlreadyTaken => 'Questo username è già in uso. Scegline un altro.';

  @override
  String get createUsernameAsk => 'Come ti chiamiamo?';

  @override
  String get createUsernameOnlyThis => 'Gli altri viaggiatori vedranno solo questo nome. Mai il tuo nome completo.';

  @override
  String get createUsernameLabel => 'Username';

  @override
  String get createUsernameRules => 'da 3 a 20 caratteri, lettere e numeri';

  @override
  String get createUsernameAvailable => 'Disponibile ✓';

  @override
  String get createUsernameTaken => 'Già usato';

  @override
  String get createUsernameHikari => 'Piacere! Io sono Hikari, ti accompagno nei tuoi viaggi.';

  @override
  String get createUsernameStart => 'Inizia';

  @override
  String get commonOr => 'oppure';

  @override
  String get commonDiscordSignIn => 'Accedi con Discord';

  @override
  String get commonGoogleSignIn => 'Accedi con Google';

  @override
  String get settingsProfile => 'Profilo';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsPrivacy => 'Privacy e legale';

  @override
  String get settingsDataSync => 'Dati online/offline';

  @override
  String get settingsInformation => 'Informazioni';

  @override
  String settingsLanguageName(String languageCode) {
    String _temp0 = intl.Intl.selectLogic(
      languageCode,
      {
        'it': 'Italiano',
        'en': 'Inglese',
        'other': 'Lingua',
      },
    );
    return '$_temp0';
  }

  @override
  String get bottomBarHome => 'Home';

  @override
  String get bottomBarTrips => 'Viaggi';

  @override
  String get bottomBarSettings => 'Impostazioni';

  @override
  String get appName => 'Amaterasu Trip';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsAccountSubtitle => 'Gestisci il tuo account, password e dati';

  @override
  String get settingsLanguageSubtitle => 'Scegli la lingua dell\'app';

  @override
  String get settingsProfileSubtitle => 'Personalizza il tuo profilo';

  @override
  String get settingsPrivacySubtitle => 'Informativa, permessi, consensi, esportazione e conformità';

  @override
  String get settingsDataSyncSubtitle => 'Gestisci i dati e la sincronizzazione';

  @override
  String get settingsInformationSubtitle => 'Stato dell\'app, crediti e licenze';

  @override
  String get settingsAccessibility => 'Accessibilità';

  @override
  String get settingsAccessibilitySubtitle => 'Testo, font, animazioni';

  @override
  String get settingsGroupApp => 'App';

  @override
  String get settingsGroupPrivacy => 'Privacy e aiuto';

  @override
  String get settingsProfileAndAccount => 'Profilo';

  @override
  String get settingsAppearanceShort => 'Tema, testo, date e valute';

  @override
  String get settingsDataOffline => 'Dati e offline';

  @override
  String get settingsDataOfflineSub => 'Dati del viaggio e sincronizzazione';

  @override
  String settingsInfoVersion(String version) {
    return 'Versione $version · novità';
  }

  @override
  String get languageSystem => 'Come il sistema';

  @override
  String get languageNote => 'Cambia solo la lingua dei testi. Formato delle date e valuta di visualizzazione si scelgono in Aspetto.';

  @override
  String get licensesSearch => 'Cerca una libreria';

  @override
  String get licensesNone => 'Nessuna libreria con questo nome.';

  @override
  String get offlineTitle => 'Senza rete.';

  @override
  String get offlineBody => 'Quello che hai già aperto resta consultabile. Le modifiche partono quando torna la rete; le spese invece hanno bisogno della rete.';

  @override
  String get infoHikari => 'Ciao! Qui trovi le novità di ogni versione. Quando ne esce una nuova te la presento io.';

  @override
  String get infoHistory => 'Storico delle versioni';

  @override
  String get infoReplay => 'Rivedi le novità';

  @override
  String get passwordWeak => 'Debole · usa almeno 10 caratteri';

  @override
  String get passwordMedium => 'Media · aggiungi numeri o simboli';

  @override
  String get passwordStrong => 'Forte ✓';

  @override
  String get accessReading => 'Lettura';

  @override
  String get accessDyslexia => 'Font per la dislessia';

  @override
  String get accessDyslexiaSub => 'Atkinson Hyperlegible';

  @override
  String get accessDyslexiaSubLexend => 'Lexend';

  @override
  String get accessSpacing => 'Più spazio tra righe e lettere';

  @override
  String get accessBold => 'Testo in grassetto';

  @override
  String get accessMotion => 'Movimento';

  @override
  String get accessReduceMotion => 'Riduci animazioni';

  @override
  String get accessReduceMotionSub => 'Hikari ferma, niente animazioni';

  @override
  String get accessLongToasts => 'Avvisi più lunghi';

  @override
  String get accessLongToastsSub => '10 secondi invece di 6';

  @override
  String get accessNote => 'Queste scelte valgono solo su questo dispositivo.';

  @override
  String get confirm => 'Conferma';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountEmailSubtitle => 'Gestisci il tuo indirizzo email';

  @override
  String get accountEmailCurrent => 'Indirizzo email';

  @override
  String get accountEmailVerified => 'Email verificata';

  @override
  String get accountEmailNotVerified => 'Email non verificata';

  @override
  String get accountEmailVerify => 'Verifica email';

  @override
  String get accountEmailChange => 'Modifica email';

  @override
  String get accountEmailNew => 'Nuovo indirizzo email';

  @override
  String get accountEmailConfirmChange => 'Conferma modifica email';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountPasswordSubtitle => 'Gestisci la tua password';

  @override
  String get accountPasswordChange => 'Cambia password';

  @override
  String get accountPasswordRecover => 'Recupera password';

  @override
  String get accountLinkedAccounts => 'Accessi collegati';

  @override
  String get accountLinkedAccountsSubtitle => 'Gestisci gli account collegati';

  @override
  String get accountGoogleManaged => 'Accedi con Google: si cambia dal tuo account Google';

  @override
  String accountSignInWith(String ways) {
    return 'Entri con: $ways';
  }

  @override
  String get accountWayPassword => 'email e password';

  @override
  String get accountWayGoogle => 'Google';

  @override
  String get accountSession => 'Sessione';

  @override
  String get accountSessionSubtitle => 'Gestisci gli accessi al tuo account';

  @override
  String get accountDelete => 'Elimina account';

  @override
  String get accountDeleteDescription => 'L\'eliminazione dell\'account è definitiva e comporta la cancellazione dei dati associati.';

  @override
  String get accountLogout => 'Esci';

  @override
  String get accountEmailCurrentPassword => 'Password attuale';

  @override
  String get accountEmailVerificationSent => 'Email di verifica inviata. Controlla anche la cartella Spam o Posta indesiderata.';

  @override
  String get accountEmailVerifiedDescription => 'Il tuo indirizzo email è verificato.';

  @override
  String get accountEmailChangeDescription => 'Modifica l\'indirizzo email associato al tuo account.';

  @override
  String get accountEmailUnavailable => 'Indirizzo email non disponibile';

  @override
  String get accountEmailErrorInvalidPassword => 'La password attuale non è corretta.';

  @override
  String get accountEmailErrorAlreadyInUse => 'Questo indirizzo email è già associato a un account.';

  @override
  String get accountEmailErrorInvalidEmail => 'Inserisci un indirizzo email valido.';

  @override
  String get accountEmailErrorRecentLogin => 'Per motivi di sicurezza, effettua nuovamente l\'accesso e riprova.';

  @override
  String get accountEmailErrorTooManyRequests => 'Sono state effettuate troppe richieste. Riprova più tardi.';

  @override
  String get accountEmailErrorUserNotFound => 'Non è stato possibile trovare l\'account.';

  @override
  String get accountEmailErrorGeneric => 'Non è stato possibile completare l\'operazione.';

  @override
  String get cancel => 'Annulla';

  @override
  String get accountEmailChangeLogoutWarning => 'Dopo aver modificato l\'indirizzo email, verrai disconnesso per motivi di sicurezza. Dovrai effettuare nuovamente l\'accesso con il nuovo indirizzo email.';

  @override
  String get accountEmailChangeContinue => 'Continua';

  @override
  String get accountLogoutTitle => 'Uscire da Amaterasu Trip?';

  @override
  String get accountLogoutDescription => 'La sessione verrà chiusa su questo dispositivo.';

  @override
  String get accountLogoutStay => 'Resta';

  @override
  String get accountLogoutConfirm => 'Esci';

  @override
  String get accountPasswordChangeDescription => 'Modifica la password associata al tuo account';

  @override
  String get accountPasswordRecoverSubtitle => 'Invia un\'email per reimpostare la password';

  @override
  String get accountPasswordCurrent => 'Password attuale';

  @override
  String get accountPasswordNew => 'Nuova password';

  @override
  String get accountPasswordConfirmNew => 'Conferma nuova password';

  @override
  String get accountPasswordConfirmChange => 'Cambia password';

  @override
  String get accountPasswordChanging => 'Modifica...';

  @override
  String get accountPasswordChanged => 'Password modificata correttamente.';

  @override
  String get accountPasswordSendReset => 'Invia email';

  @override
  String accountPasswordRecoverDescription(String email) {
    return 'Invieremo un\'email per reimpostare la password a $email.';
  }

  @override
  String get accountPasswordResetSent => 'Email per il recupero password inviata. Controlla la tua casella email e anche la cartella Spam o Posta indesiderata.';

  @override
  String get accountPasswordManagedByProvider => 'Questo account non utilizza una password Amaterasu Trip. La password è gestita dal provider con cui hai effettuato l\'accesso.';

  @override
  String get accountPasswordErrorEmptyFields => 'Compila tutti i campi.';

  @override
  String get accountPasswordErrorWeak => 'La nuova password deve contenere almeno 6 caratteri.';

  @override
  String get accountPasswordErrorMismatch => 'Le nuove password non coincidono.';

  @override
  String get accountPasswordErrorSamePassword => 'La nuova password deve essere diversa da quella attuale.';

  @override
  String get accountPasswordErrorWrongCurrent => 'La password attuale non è corretta.';

  @override
  String get accountPasswordErrorRecentLogin => 'Per motivi di sicurezza, effettua nuovamente l\'accesso e riprova.';

  @override
  String get accountPasswordErrorTooManyRequests => 'Sono state effettuate troppe richieste. Riprova più tardi.';

  @override
  String get accountPasswordErrorUserNotFound => 'Non è stato possibile trovare l\'account.';

  @override
  String get accountPasswordErrorNoEmail => 'Non è disponibile un indirizzo email per questo account.';

  @override
  String get accountPasswordErrorGeneric => 'Non è stato possibile completare l\'operazione.';

  @override
  String get accountDeleteIntro => 'Elimina definitivamente il tuo account Amaterasu.';

  @override
  String get accountDeleteWarning => 'Questa operazione è irreversibile. I dati associati all\'account verranno rimossi e non potranno essere recuperati.';

  @override
  String get accountDeleteButton => 'Elimina account';

  @override
  String get accountDeleteDialogTitle => 'Elimina account';

  @override
  String get accountDeleteDialogIntro => 'Stai per eliminare definitivamente il tuo account Amaterasu.';

  @override
  String get accountDeleteDialogData => 'Verranno eliminati i dati personali del tuo account e, nei viaggi in cui sei viaggiatore, le tue note, le tue checklist personali e il tuo budget privato; le spese condivise restano con il tuo nome.';

  @override
  String get accountDeleteDialogIrreversible => 'Questa operazione è irreversibile e i dati eliminati non potranno essere recuperati.';

  @override
  String get accountDeleteDialogConfirmation => 'Ho compreso che l\'eliminazione è definitiva.';

  @override
  String get accountDeleteTypeWord => 'ELIMINA';

  @override
  String accountDeleteTypeLabel(String word) {
    return 'Scrivi $word per confermare';
  }

  @override
  String get accountDeleteLoading => 'Eliminazione account in corso...';

  @override
  String get accountDeleteCancel => 'Annulla';

  @override
  String get accountDeleteConfirmButton => 'Elimina definitivamente';

  @override
  String get accountDeleteReauthenticationTitle => 'Conferma la tua identità';

  @override
  String get accountDeleteReauthenticationPasswordDescription => 'Per continuare con l\'eliminazione dell\'account, inserisci la password attuale.';

  @override
  String get accountDeleteReauthenticationPasswordLabel => 'Password attuale';

  @override
  String get accountDeleteReauthenticationConfirm => 'Conferma';

  @override
  String get accountDeleteReauthenticationWrongPassword => 'La password inserita non è corretta.';

  @override
  String get accountDeleteReauthenticationCancelled => 'Verifica dell\'identità annullata.';

  @override
  String get accountDeleteReauthenticationGoogleMismatch => 'Devi utilizzare lo stesso account Google collegato ad Amaterasu.';

  @override
  String get accountDeleteReauthenticationFailed => 'Non è stato possibile verificare la tua identità. Riprova.';

  @override
  String get accountDeleteReauthenticationUnsupported => 'Questo metodo di accesso non è ancora supportato per la verifica dell\'identità.';

  @override
  String get accountDeleteError => 'Non è stato possibile completare l\'eliminazione dell\'account. Nessun ulteriore dato verrà eliminato. Riprova.';

  @override
  String get accountDeleteBlockedByTrips => 'Prima di eliminare l\'account elimina i viaggi di cui sei organizzatore. Dagli altri viaggi uscirai in automatico.';

  @override
  String get privacyTitle => 'Privacy e legale';

  @override
  String get privacyIntro => 'Consulta come Amaterasu gestisce i tuoi dati, i permessi dell\'app e le tue scelte relative alla privacy.';

  @override
  String get privacyGroupConsents => 'Consensi e permessi';

  @override
  String get privacyGroupData => 'I tuoi dati';

  @override
  String get privacyGroupRules => 'Norme e informativa';

  @override
  String get privacyDataTitle => 'Privacy Policy';

  @override
  String get privacyDataSubtitle => 'Scopri quali dati utilizza Amaterasu e come vengono gestiti.';

  @override
  String get privacyPermissionsTitle => 'Permessi';

  @override
  String get privacyPermissionsSubtitle => 'Informazioni sui permessi che l\'app può richiedere.';

  @override
  String get privacyConsentTitle => 'Consensi';

  @override
  String get privacyConsentSubtitle => 'Consulta come vengono gestiti i consensi e le funzionalità opzionali.';

  @override
  String get privacyExportTitle => 'Esportazione dei dati';

  @override
  String get privacyExportSubtitle => 'Scarica in un file una copia dei tuoi dati.';

  @override
  String get privacyPermissionsIntro => 'Amaterasu è un sito web: chiede un permesso al browser solo quando usi la funzione che ne ha bisogno, mai all\'apertura.';

  @override
  String get privacyPermissionsNotificationsTitle => 'Notifiche';

  @override
  String get privacyPermissionsNotificationsBody => 'Amaterasu oggi non invia notifiche e non chiede il permesso per farlo.';

  @override
  String get privacyPermissionsMediaTitle => 'Foto e contenuti multimediali';

  @override
  String get privacyPermissionsMediaBody => 'Foto e documenti li scegli tu dal tuo dispositivo. Vanno nel tuo Google Drive, nella cartella del viaggio, con il permesso Google drive.file: l\'app vede solo i file che ha creato o che hai scelto tu, non il resto del tuo Drive.';

  @override
  String get privacyPermissionsLocationTitle => 'Posizione';

  @override
  String get privacyPermissionsLocationBody => 'La posizione si usa solo quando tocchi \"Vicino a me\" nella Mappa: il browser ti chiede il permesso, la posizione serve a mostrare i luoghi vicini e non viene salvata.';

  @override
  String get privacyConsentIntro => 'Le funzionalità necessarie al funzionamento dell\'account non richiedono consensi di marketing. Eventuali funzionalità opzionali che richiederanno un consenso specifico saranno presentate separatamente.';

  @override
  String get privacyConsentRequiredTitle => 'Servizi necessari';

  @override
  String get privacyConsentRequiredBody => 'L\'autenticazione e la gestione dell\'account utilizzano i dati necessari per fornire il servizio richiesto dall\'utente.';

  @override
  String get privacyConsentOptionalTitle => 'Consensi opzionali';

  @override
  String get privacyConsentOptionalBody => 'Amaterasu non utilizza attualmente consensi per pubblicità personalizzata, marketing o vendita di dati personali.';

  @override
  String get privacyConsentFutureTitle => 'Funzionalità future';

  @override
  String get privacyConsentFutureBody => 'Se in futuro verranno introdotti servizi che richiedono un consenso facoltativo, potrai accettarlo o rifiutarlo separatamente senza modificare i consensi già espressi.';

  @override
  String get privacyExportHeading => 'Una copia dei tuoi dati';

  @override
  String get privacyExportBody => 'Il file (formato JSON) contiene il tuo profilo, le tue segnalazioni e, per ogni viaggio di cui fai parte, i dati che vedi nell\'app: sezioni, note e checklist condivise e le tue private, le spese in cui partecipi, le tue spese e il tuo budget privati. Viene creato nel browser e non passa da nessun server: tienilo come backup.';

  @override
  String get profileUsername => 'Username';

  @override
  String get profileFullName => 'Nome e Cognome';

  @override
  String get profileEmail => 'Email';

  @override
  String get profileBio => 'Bio';

  @override
  String get profileEditTitle => 'Modifica profilo';

  @override
  String get profileFirstName => 'Nome';

  @override
  String get profileLastName => 'Cognome';

  @override
  String get profileBioHint => 'Racconta qualcosa di te';

  @override
  String get profileSave => 'Salva';

  @override
  String get profileSaveSuccess => 'Profilo aggiornato.';

  @override
  String get profileSaveError => 'Non è stato possibile aggiornare il profilo.';

  @override
  String get profileBioTooLong => 'La bio può contenere al massimo 200 caratteri.';

  @override
  String get unsavedChangesTitle => 'Sicuro di voler uscire senza salvare?';

  @override
  String get unsavedChangesMessage => 'Hai delle modifiche non salvate.';

  @override
  String get unsavedChangesDiscard => 'Esci senza salvare';

  @override
  String get unsavedChangesSaveAndExit => 'Salva ed esci';

  @override
  String get unsavedChangesCancel => 'Annulla';

  @override
  String get profileChangeUsername => 'Cambia username';

  @override
  String get profileNewUsername => 'Nuovo username';

  @override
  String get profileUsernameRequired => 'Inserisci un username.';

  @override
  String get profileUsernameAlreadyInUse => 'Questo username è già in uso.';

  @override
  String get profileUsernameChangeSuccess => 'Username aggiornato.';

  @override
  String get profileUsernameChangeError => 'Non è stato possibile aggiornare lo username.';

  @override
  String get profileUsernameConfirm => 'Conferma modifica';

  @override
  String get profileUsernameChanging => 'Modifica in corso...';

  @override
  String get profileEmailReadOnly => 'L\'indirizzo email si modifica dalla sezione Account.';

  @override
  String get profilePhotoCamera => 'Scatta una foto';

  @override
  String get profilePhotoGallery => 'Scegli dalla galleria';

  @override
  String get profilePhotoRemove => 'Rimuovi foto';

  @override
  String get profilePhotoPickerError => 'Non è stato possibile selezionare la foto.';

  @override
  String get profilePhotoRemoveError => 'Impossibile rimuovere la foto profilo.';

  @override
  String get informationApp => 'Stato dell\'app';

  @override
  String get informationAppSubtitle => 'Versione con le novità e build';

  @override
  String get informationCredits => 'Crediti e licenze';

  @override
  String get informationCreditsSubtitle => 'Chi la sviluppa, tecnologie e licenze open source';

  @override
  String get informationAppName => 'Nome applicazione';

  @override
  String get informationVersion => 'Versione';

  @override
  String get informationBuild => 'Build';

  @override
  String get informationOpenSourceLicenses => 'Licenze open source';

  @override
  String get informationOpenSourceLicensesSubtitle => 'Visualizza le licenze dei software utilizzati';

  @override
  String get informationCreditsDevelopedBy => 'Sviluppato da';

  @override
  String get informationCreditsTeam => 'Atlas Lantern Team';

  @override
  String get informationCreditsTechnologies => 'Tecnologie e servizi';

  @override
  String get informationCreditsTechnologiesSubtitle => 'Tecnologie e servizi utilizzati da Amaterasu Trip';

  @override
  String get dataSyncSection => 'Sincronizzazione';

  @override
  String get dataSyncSectionSubtitle => 'Gestisci la sincronizzazione dei dati';

  @override
  String get dataStorageSection => 'Archiviazione';

  @override
  String get dataStorageSectionSubtitle => 'Gestisci i dati disponibili offline e lo spazio utilizzato';

  @override
  String get dataConnectionSection => 'Connessione';

  @override
  String get dataConnectionSectionSubtitle => 'Gestisci come Amaterasu Trip usa la connessione';

  @override
  String get dataSyncEnabled => 'Sincronizzazione dati';

  @override
  String get dataSyncEnabledSubtitle => 'Consenti la sincronizzazione dei dati quando sei online';

  @override
  String get dataSyncNow => 'Sincronizza ora';

  @override
  String get dataSyncNowSubtitle => 'Sincronizza manualmente i dati in attesa';

  @override
  String get dataSyncLast => 'Ultima sincronizzazione';

  @override
  String get dataSyncNever => 'Mai';

  @override
  String get dataSyncStatus => 'Stato sincronizzazione';

  @override
  String get dataSyncStatusUnavailable => 'Non ancora disponibile';

  @override
  String get dataOfflineAvailable => 'Dati disponibili offline';

  @override
  String get dataOfflineAvailableSubtitle => 'Visualizza i contenuti salvati sul dispositivo';

  @override
  String get dataStorageUsed => 'Spazio utilizzato';

  @override
  String get dataStorageUsedUnavailable => 'Nessun dato offline disponibile';

  @override
  String get dataManageOffline => 'Gestisci dati offline';

  @override
  String get dataManageOfflineSubtitle => 'Gestisci i contenuti disponibili senza connessione';

  @override
  String get dataClearOffline => 'Cancella dati offline';

  @override
  String get dataClearOfflineSubtitle => 'Rimuovi dal dispositivo le copie offline già sincronizzate';

  @override
  String get dataWifiOnly => 'Sincronizza solo con Wi-Fi';

  @override
  String get dataWifiOnlySubtitle => 'Evita la sincronizzazione tramite rete mobile';

  @override
  String get dataMobileData => 'Usa dati mobili';

  @override
  String get dataMobileDataSubtitle => 'Consenti la sincronizzazione anche tramite rete mobile';

  @override
  String get dataAutomaticDownloads => 'Download automatici';

  @override
  String get dataAutomaticDownloadsSubtitle => 'Scarica automaticamente i contenuti disponibili offline';

  @override
  String get tripsTitle => 'I miei viaggi';

  @override
  String get tripsNewTrip => 'Nuovo viaggio';

  @override
  String get tripsInProgress => 'In corso';

  @override
  String get tripsUpcoming => 'In programma';

  @override
  String get tripsCompleted => 'Conclusi';

  @override
  String get tripsGroupNow => 'In corso e prossimi';

  @override
  String get tripsGroupArchive => 'Archivio';

  @override
  String tripsSummary(int count, int planned) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viaggi',
      one: '1 viaggio',
    );
    return '$_temp0 · $planned in programma';
  }

  @override
  String tripsInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'tra $days giorni',
      one: 'tra 1 giorno',
      zero: 'si parte oggi',
    );
    return '$_temp0';
  }

  @override
  String tripsTravellers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viaggiatori',
      one: '1 viaggiatore',
    );
    return '$_temp0';
  }

  @override
  String get tripsDone => 'Concluso';

  @override
  String get tripsArchived => 'Archiviato';

  @override
  String get tripsFilterShow => 'Mostra';

  @override
  String get tripsFilterAll => 'Tutti';

  @override
  String tripsDayProgress(int currentDay, int totalDays) {
    return 'Giorno $currentDay di $totalDays';
  }

  @override
  String get tripsCompletedStatus => 'Viaggio concluso';

  @override
  String get createTripTitle => 'Nuovo viaggio';

  @override
  String get createTripChangePhoto => 'Cambia foto';

  @override
  String get createTripName => 'Nome del viaggio';

  @override
  String get createTripNameHint => 'Es. Giappone 2027';

  @override
  String get createTripDestination => 'Destinazione';

  @override
  String get createTripDestinationHint => 'Scegli una destinazione';

  @override
  String get createTripDates => 'DATE';

  @override
  String get createTripDepartureDate => 'Partenza';

  @override
  String get createTripReturnDate => 'Ritorno';

  @override
  String get createTripCurrency => 'Valuta principale';

  @override
  String get createTripCurrencyHint => 'Scegli la valuta';

  @override
  String get createTripStorageSection => 'ARCHIVIO DEL VIAGGIO';

  @override
  String get createTripStorage => 'Configura archivio';

  @override
  String get createTripStorageConfigured => 'CONFIGURATO';

  @override
  String get createTripStorageRequirementsTitle => 'Completa prima il viaggio';

  @override
  String get createTripStorageRequirementsMessage => 'Per configurare l\'archivio, completa prima:';

  @override
  String get createTripStorageSubtitle => 'Potrai collegare Google Drive, OneDrive o Dropbox.';

  @override
  String get createTripCreate => 'CREA VIAGGIO';

  @override
  String get createTripStepNameDates => 'Nome e date';

  @override
  String get createTripStepDestination => 'Destinazione';

  @override
  String get createTripStepCover => 'Copertina';

  @override
  String get createTripStepFolder => 'Cartella dei ricordi';

  @override
  String createTripStepsDuration(int days, int nights) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    String _temp1 = intl.Intl.pluralLogic(
      nights,
      locale: localeName,
      other: '$nights notti',
      one: '1 notte',
      zero: 'nessuna notte',
    );
    return '$_temp0, $_temp1. Le date decidono le fasi: Prima, Durante, Dopo.';
  }

  @override
  String get createTripStepsWhere => 'Dove andate?';

  @override
  String get createTripAddCity => 'Aggiungi un’altra città';

  @override
  String get createTripRemoveCity => 'Togli la città';

  @override
  String get createTripCitiesHint => 'Puoi scegliere più città.';

  @override
  String createTripLocalCurrency(String currency) {
    return 'Valuta del posto: $currency.';
  }

  @override
  String get createTripCoverHint => 'Copertine pronte dell’app (colori del tema) oppure una tua foto.';

  @override
  String get createTripCoverOwn => 'Carica una tua foto';

  @override
  String get createTripCoverDawn => 'Alba';

  @override
  String get createTripCoverSunset => 'Tramonto';

  @override
  String get createTripCoverSea => 'Mare';

  @override
  String get createTripCoverMountain => 'Montagna';

  @override
  String get createTripCoverCity => 'Città';

  @override
  String get createTripCoverNight => 'Notte';

  @override
  String get createTripCoverSakura => 'Sakura';

  @override
  String get createTripCoverSand => 'Sabbia';

  @override
  String get createTripFolderHikari => 'Foto dei ricordi, ricevute, prenotazioni, biglietti e PDF vanno nella cartella Google Drive del viaggio. L’app salva solo il link.';

  @override
  String get createTripFolderChoose => 'Scegli o crea la cartella';

  @override
  String get createTripFolderOptional => 'Facoltativo: puoi farlo anche dopo.';

  @override
  String get createTripCreateSteps => 'Crea il viaggio';

  @override
  String tripCreatedTitle(String tripName) {
    return '$tripName è pronto!';
  }

  @override
  String get tripCreatedSubtitle => 'Il tuo viaggio è stato creato. Invita i tuoi compagni di viaggio oppure entra e inizia a organizzarlo.';

  @override
  String get tripCreatedInviteTravellers => 'Invita viaggiatori';

  @override
  String get tripCreatedCopyLink => 'Copia link';

  @override
  String get tripCreatedShare => 'Condividi';

  @override
  String get tripCreatedEnterTrip => 'Entra nel viaggio';

  @override
  String tripCreatedDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mancano $days giorni.',
      one: 'Manca 1 giorno.',
      zero: 'Si parte oggi.',
    );
    return '$_temp0';
  }

  @override
  String get tripCreatedImportant => 'Cominciamo dalle cose importanti?';

  @override
  String get tripCreatedInviteHint => 'Link da mandare al gruppo';

  @override
  String get tripCreatedFirstStay => 'Aggiungi il primo alloggio';

  @override
  String get tripCreatedFirstStayHint => 'Serve per la prontezza';

  @override
  String get tripCreatedGoToTrip => 'Vai al viaggio';

  @override
  String get tripsUpcomingStatus => 'Viaggio in programma';

  @override
  String get tripNavTrips => 'Viaggi';

  @override
  String get tripNavItinerary => 'Itinerario';

  @override
  String get tripNavBucketList => 'Bucket List';

  @override
  String get tripNavMore => 'Altro';

  @override
  String get tripSideBarTrip => 'Viaggio';

  @override
  String get tripMoreTitle => 'Altro';

  @override
  String get tripMoreSubtitle => 'Tutto ciò che riguarda il tuo viaggio';

  @override
  String get tripMoreRestaurants => 'Ristoranti';

  @override
  String get tripMoreRestaurantsSubtitle => 'Organizza ristoranti e posti dove mangiare';

  @override
  String get tripMoreHotels => 'Hotel e alloggi';

  @override
  String get tripMoreHotelsSubtitle => 'Gestisci hotel e sistemazioni';

  @override
  String get tripMoreShopping => 'Shopping';

  @override
  String get tripMoreShoppingSubtitle => 'Salva negozi e luoghi per gli acquisti';

  @override
  String get tripMoreTransport => 'Trasporti';

  @override
  String get tripMoreTransportSubtitle => 'Organizza gli spostamenti del viaggio';

  @override
  String get tripMoreBookings => 'Prenotazioni';

  @override
  String get tripMoreBookingsSubtitle => 'Biglietti, ingressi e prenotazioni';

  @override
  String get tripMoreSavedPlaces => 'Luoghi salvati';

  @override
  String get tripMoreSavedPlacesSubtitle => 'Raccogli i luoghi utili per il viaggio';

  @override
  String get tripMoreMemories => 'Ricordi';

  @override
  String get tripMoreMemoriesSubtitle => 'Foto, video e momenti del viaggio';

  @override
  String get tripMoreNotes => 'Note';

  @override
  String get tripMoreNotesSubtitle => 'Annotazioni e informazioni utili';

  @override
  String get tripMoreSettings => 'Impostazioni viaggio';

  @override
  String get tripMoreSettingsSubtitle => 'Gestisci informazioni, privacy e opzioni del viaggio';

  @override
  String get tripRestaurantsTitle => 'Ristoranti';

  @override
  String get tripHotelsTitle => 'Hotel e alloggi';

  @override
  String get tripStaysShort => 'Alloggi';

  @override
  String get tripShoppingTitle => 'Shopping';

  @override
  String get tripTransportTitle => 'Trasporti';

  @override
  String get tripBookingsTitle => 'Prenotazioni';

  @override
  String get tripSavedPlacesTitle => 'Luoghi salvati';

  @override
  String get tripMemoriesTitle => 'Ricordi';

  @override
  String get tripNotesTitle => 'Note';

  @override
  String get tripSettingsTitle => 'Impostazioni viaggio';

  @override
  String get tripSettingsSubtitle => 'Gestisci questo viaggio';

  @override
  String get tripSettingsInformation => 'Informazioni';

  @override
  String get tripSettingsInformationSubtitle => 'Nome, destinazione, date e dettagli del viaggio';

  @override
  String get tripSettingsTravellers => 'Viaggiatori';

  @override
  String get tripSettingsTravellersSubtitle => 'Gestisci partecipanti, inviti e ruoli';

  @override
  String get tripSettingsPrivacy => 'Privacy e condivisione';

  @override
  String get tripSettingsPrivacySubtitle => 'Gestisci visibilità e condivisione del viaggio';

  @override
  String get tripSettingsManagement => 'Gestione viaggio';

  @override
  String get tripSettingsManagementSubtitle => 'Stato, archiviazione, duplicazione ed eliminazione del viaggio';

  @override
  String get tripSettingsInformationShort => 'Nome, date, destinazione, copertina';

  @override
  String get tripSettingsTravellersShort => 'Persone, inviti e ruoli';

  @override
  String get tripSettingsPrivacyShort => 'Accesso, link di invito, archivio';

  @override
  String get tripSettingsManagementShort => 'Stato, archivia, duplica, elimina';

  @override
  String get tripPrivacyIntro => 'Controlla accesso, inviti e condivisione di questo viaggio.';

  @override
  String get tripPrivacyAccess => 'Accesso al viaggio';

  @override
  String get tripPrivacyInviteLink => 'Link di invito';

  @override
  String get tripPrivacyTravellers => 'Viaggiatori';

  @override
  String get tripPrivacyTravellersSubtitle => 'Visualizza e gestisci i partecipanti al viaggio';

  @override
  String get tripPrivacyRoles => 'Ruoli e permessi';

  @override
  String get tripManagementLoadError => 'Impossibile caricare le informazioni di gestione del viaggio.';

  @override
  String get tripManagementDuplicate => 'Duplica viaggio';

  @override
  String get tripManagementDuplicateSubtitle => 'Copia nome, date, destinazione e bucket list';

  @override
  String get tripManagementDelete => 'Elimina viaggio';

  @override
  String get tripManagementDeleteSubtitle => 'Elimina definitivamente i dati del viaggio da Amaterasu; i file nel cloud personale restano intatti';

  @override
  String get tripMapTitle => 'Mappa';

  @override
  String get tripExpensesTitle => 'Spese';

  @override
  String get tripTravellersTitle => 'Viaggiatori';

  @override
  String get tripTravellersSubtitle => 'Visualizza i partecipanti al viaggio';

  @override
  String get tripMapSubtitle => 'Visualizza e organizza i luoghi del viaggio';

  @override
  String get tripExpensesSubtitle => 'Gestisci spese, divisioni e rimborsi';

  @override
  String get tripOverviewNotFound => 'Viaggio non trovato';

  @override
  String get tripOverviewError => 'Impossibile caricare il viaggio';

  @override
  String get tripCoverRemoveError => 'Non è stato possibile rimuovere la copertina.';

  @override
  String get tripCoverCamera => 'Scatta una foto';

  @override
  String get tripCoverTitle => 'Copertina del viaggio';

  @override
  String get tripCoverAdd => 'Aggiungi copertina';

  @override
  String get tripCoverRemoved => 'Copertina rimossa';

  @override
  String get tripCoverUpdated => 'Copertina aggiornata';

  @override
  String get tripCoverGallery => 'Scegli dalla galleria';

  @override
  String get tripCoverPickerError => 'Non è stato possibile selezionare la copertina.';

  @override
  String get tripCoverUploadError => 'Non è stato possibile caricare la copertina.';

  @override
  String get tripCoverSubtitle => 'Scegli l\'immagine che rappresenta il tuo viaggio';

  @override
  String get tripCoverChange => 'Cambia copertina';

  @override
  String get tripCoverRemove => 'Rimuovi copertina';

  @override
  String get destinationPickerTitle => 'Scegli destinazione';

  @override
  String get destinationPickerSearchHint => 'Cerca paese o città...';

  @override
  String get destinationPickerMapLabel => 'MAPPA MONDIALE';

  @override
  String get destinationPickerConfirm => 'CONFERMA';

  @override
  String get destinationPickerNoResults => 'Nessuna destinazione trovata';

  @override
  String get destinationGenericError => 'Non è stato possibile completare la ricerca. Riprova.';

  @override
  String get destinationMapResolving => 'Identificazione del luogo...';

  @override
  String get destinationMapNoPlace => 'Nessun luogo geografico trovato in questo punto.';

  @override
  String get destinationMapTapToExplore => 'Tocca la mappa per esplorarla';

  @override
  String get destinationMapTwoFingers => 'Usa due dita per esplorare';

  @override
  String get createTripCurrencyNoResults => 'Nessuna valuta trovata';

  @override
  String get createTripCurrencySearchHint => 'Cerca valuta...';

  @override
  String get tripCloudTitle => 'Archivio del viaggio';

  @override
  String get tripCloudHeading => 'Dove vuoi conservare i tuoi ricordi?';

  @override
  String get tripCloudDescription => 'Collega il tuo servizio cloud. Amaterasu creerà la cartella del viaggio all\'interno della cartella principale che sceglierai.';

  @override
  String get tripCloudGoogleDrive => 'Google Drive';

  @override
  String get tripCloudGoogleDriveSubtitle => 'Collega Drive e scegli la cartella principale';

  @override
  String get tripCloudOneDrive => 'OneDrive';

  @override
  String get tripCloudDropbox => 'Dropbox';

  @override
  String get tripCloudProviderComingSoon => 'Configurazione disponibile a breve';

  @override
  String get tripCloudPrivacyNote => 'Amaterasu richiederà soltanto l\'accesso necessario ai file e alle cartelle utilizzati con l\'app.';

  @override
  String get tripCloudGoogleDriveLocationTitle => 'Dove vuoi creare l\'archivio?';

  @override
  String get tripCloudGoogleDriveLocationDescription => 'Scegli Il mio Drive oppure una cartella specifica. La cartella del viaggio verrà creata solo quando creerai il viaggio.';

  @override
  String get tripCloudGoogleDriveRoot => 'Il mio Drive';

  @override
  String get tripCloudGoogleDriveRootSubtitle => 'Crea la cartella del viaggio direttamente nel tuo Drive';

  @override
  String get tripCloudGoogleDriveChooseFolder => 'Scegli una cartella';

  @override
  String get tripCloudGoogleDriveChooseFolderSubtitle => 'Apri Google Drive e seleziona la cartella principale';

  @override
  String get tripCloudGoogleDriveError => 'Non è stato possibile configurare Google Drive. Riprova.';

  @override
  String get createTripCreationError => 'Non è stato possibile creare il viaggio. Riprova.';

  @override
  String get tripManagementDeleteTitle => 'Eliminare il viaggio?';

  @override
  String get tripManagementDeleteConfirm => 'Elimina viaggio';

  @override
  String get tripManagementCancel => 'Annulla';

  @override
  String get tripManagementOperationError => 'Operazione non riuscita. Riprova.';

  @override
  String get tripInformationSectionTitle => 'Informazioni del viaggio';

  @override
  String get tripInformationName => 'Nome';

  @override
  String get tripInformationDestination => 'Destinazione';

  @override
  String get tripInformationStartDate => 'Data di partenza';

  @override
  String get tripInformationEndDate => 'Data di ritorno';

  @override
  String get tripInformationDescription => 'Descrizione';

  @override
  String get tripInformationDescriptionEmpty => 'Aggiungi una descrizione';

  @override
  String get tripInformationCurrency => 'Valuta principale';

  @override
  String get tripInformationSave => 'Salva';

  @override
  String get tripInformationCancel => 'Annulla';

  @override
  String get tripInformationUpdated => 'Informazioni del viaggio aggiornate.';

  @override
  String get tripInformationUpdateError => 'Impossibile aggiornare le informazioni del viaggio.';

  @override
  String get tripInviteAppBarTitle => 'Invito al viaggio';

  @override
  String get tripInviteHeading => 'Sei stato invitato a un viaggio';

  @override
  String get tripInviteInvited => 'Sei stato invitato';

  @override
  String get tripInviteHikari => 'Entra e trovi già itinerario, alloggi e bucket list del gruppo.';

  @override
  String get tripInviteJoin => 'Chiedi di entrare';

  @override
  String get tripInviteOnlyUsername => 'Gli altri vedranno solo il tuo username.';

  @override
  String get tripInviteUnavailableTitle => 'Invito non disponibile';

  @override
  String get tripInviteUnavailableBody => 'Il link potrebbe non essere valido, essere stato revocato oppure essere stato sostituito da un nuovo invito.';

  @override
  String get tripInviteRetry => 'Riprova';

  @override
  String tripCreatedInviteShareSubject(String tripName) {
    return 'Invito a $tripName';
  }

  @override
  String tripCreatedInviteShareText(String tripName, String link) {
    return 'Unisciti al viaggio $tripName su Amaterasu Trip.\nApri questo invito:\n$link';
  }

  @override
  String get tripCreatedInviteError => 'Non è stato possibile preparare l\'invito. Riprova.';

  @override
  String get tripTravellersSettingsIntro => 'Gestisci partecipanti, inviti e profili del viaggio.';

  @override
  String get tripTravellersInvite => 'Invita viaggiatore';

  @override
  String get tripTravellersInviteSubtitle => 'Copia o condividi il link: chi lo apre chiede di entrare';

  @override
  String get tripTravellersParticipants => 'Partecipanti';

  @override
  String tripTravellersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nel viaggio',
      one: '1 nel viaggio',
    );
    return '$_temp0';
  }

  @override
  String get tripTravellersEmpty => 'Non ci sono ancora partecipanti nel viaggio.';

  @override
  String get tripTravellersLoadError => 'Impossibile caricare i partecipanti.';

  @override
  String get tripTravellersOwnerRole => 'Organizzatore';

  @override
  String get tripTravellersTravelerRole => 'Può modificare';

  @override
  String get tripTravellersYou => 'Tu';

  @override
  String get tripTravellersOwnerName => 'Organizzatore';

  @override
  String get tripTravellersTravelerName => 'Viaggiatore';

  @override
  String tripTravellersRoleYou(String role) {
    return '$role · tu';
  }

  @override
  String get tripTravellersSensitiveDataNotice => 'Il profilo viaggio contiene informazioni organizzative, come la disponibilità di una connessione Internet e le preferenze sui bagagli. Le risposte sono visibili ai partecipanti del viaggio e possono essere aggiornate dal rispettivo proprietario.';

  @override
  String get tripTravellersCopyInvite => 'Copia link invito';

  @override
  String get tripTravellersShareInvite => 'Condividi invito';

  @override
  String get tripTravellersRegenerateInvite => 'Rigenera link invito';

  @override
  String get tripTravellersRevokeInvite => 'Revoca link invito';

  @override
  String get tripTravellersInviteCopied => 'Link di invito copiato.';

  @override
  String get tripTravellersInviteRegenerated => 'Nuovo link di invito generato. Il precedente non è più valido.';

  @override
  String get tripTravellersInviteRevoked => 'Link di invito revocato.';

  @override
  String get tripTravellersRevokeInviteTitle => 'Revocare il link di invito?';

  @override
  String get tripTravellersRevokeInviteBody => 'Chi possiede il link attuale non potrà più usarlo per entrare nel viaggio.';

  @override
  String get tripTravellersRevoke => 'Revoca';

  @override
  String get tripTravellersCancel => 'Annulla';

  @override
  String get tripTravellersMembership => 'Partecipazione';

  @override
  String get tripTravellersRole => 'Ruolo';

  @override
  String get tripTravellersJoinedAt => 'Nel viaggio dal';

  @override
  String get tripTravellersOrganisation => 'Organizzazione del viaggio';

  @override
  String get tripTravellersEsim => 'eSIM / connessione internet';

  @override
  String get tripTravellersCheckedBaggage => 'Bagaglio da stiva';

  @override
  String get tripTravellersCabinBaggage => 'Bagaglio a mano 10 kg';

  @override
  String get tripTravellersYes => 'Sì';

  @override
  String get tripTravellersNo => 'No';

  @override
  String get tripTravellersUnknown => 'Non disponibile';

  @override
  String get tripTravellersNotProvided => 'Non indicato';

  @override
  String get tripTravellersEditMyProfile => 'Modifica il mio profilo viaggio';

  @override
  String get tripTravellersEditProfileNote => 'Queste informazioni appartengono a questo viaggio. Solo tu puoi modificare i tuoi dati personali del profilo viaggio.';

  @override
  String get tripTravellersProfileUpdated => 'Profilo viaggio aggiornato.';

  @override
  String get tripTravellersRemove => 'Rimuovi dal viaggio';

  @override
  String get tripTravellersLeave => 'Lascia il viaggio';

  @override
  String get tripTravellersRemoveTitle => 'Rimuovere il viaggiatore?';

  @override
  String tripTravellersRemoveBody(String name) {
    return '$name perderà l\'accesso al viaggio e ai dati condivisi con i partecipanti.';
  }

  @override
  String get tripTravellersRemoveConfirm => 'Rimuovi';

  @override
  String get tripTravellersLeaveTitle => 'Lasciare il viaggio?';

  @override
  String get tripTravellersLeaveBody => 'Perderai l\'accesso al viaggio e ai dati condivisi con i partecipanti. Potrai rientrare solo tramite un nuovo invito.';

  @override
  String get tripTravellersLeaveConfirm => 'Lascia viaggio';

  @override
  String get tripTravellersRemovedSuccess => 'Viaggiatore rimosso dal viaggio.';

  @override
  String get tripTravellersRemoveError => 'Impossibile completare l\'operazione.';

  @override
  String get tripTravellersOwnerProtected => 'L\'Organizzatore non può essere tolto dal viaggio. Prima di uscire può passare il ruolo a un altro.';

  @override
  String get tripTravellersOwnerProtectedShort => 'L\'organizzatore non può essere tolto dal viaggio.';

  @override
  String get tripPrivacyAccessSection => 'Accesso e inviti';

  @override
  String get tripPrivacyAccessPrivateDetail => 'Questo viaggio è privato. Possono accedere soltanto i membri autorizzati del viaggio. Amaterasu non prevede una modalità \"viaggio pubblico\": il link di invito serve esclusivamente ad avviare il processo di ingresso e non rende automaticamente membri.';

  @override
  String get tripPrivacyInviteStatusChecking => 'Verifica in corso';

  @override
  String get tripPrivacyInviteStatusMissing => 'Non ancora creato';

  @override
  String get tripPrivacyInviteStatusActive => 'Attivo';

  @override
  String get tripPrivacyInviteStatusUnavailable => 'Stato non disponibile';

  @override
  String tripPrivacyInviteLinkWithStatus(String status) {
    return 'Stato: $status';
  }

  @override
  String get tripPrivacyProfileSection => 'Dati del profilo viaggio';

  @override
  String get tripPrivacyProfileData => 'Profilo viaggio dei partecipanti';

  @override
  String get tripPrivacyProfileDataSubtitle => 'Informazioni organizzative dei partecipanti';

  @override
  String get tripPrivacyRolesSection => 'Ruoli e permessi';

  @override
  String tripPrivacyRolesCurrentAllowed(String role) {
    return 'Il tuo ruolo è $role.';
  }

  @override
  String tripPrivacyRolesCurrentReadOnly(String role) {
    return 'Il tuo ruolo è $role. Solo l\'Organizzatore cambia i ruoli.';
  }

  @override
  String get tripPrivacyExternalSection => 'Condivisione esterna';

  @override
  String get tripPrivacyExternalArchive => 'Archivio cloud esterno';

  @override
  String get tripPrivacyExternalArchiveNone => 'Nessun archivio cloud esterno è attualmente collegato a questo viaggio.';

  @override
  String tripPrivacyExternalArchiveConnected(String provider) {
    return '$provider è collegato a questo viaggio.';
  }

  @override
  String get tripPrivacyExternalControl => 'Il link di invito di Amaterasu e l\'archivio cloud sono separati. File, spazio disponibile e permessi di Google Drive, OneDrive o Dropbox restano sotto il controllo dell\'account del provider esterno e non vengono resi pubblici da Amaterasu.';

  @override
  String get tripPrivacyAccessDenied => 'Non hai accesso alle impostazioni di privacy e condivisione di questo viaggio.';

  @override
  String get tripPrivacyLoadError => 'Impossibile caricare le impostazioni di privacy e condivisione.';

  @override
  String get tripManagementFinalStatusSection => 'Stato del viaggio';

  @override
  String get tripManagementFinalTripStatus => 'Stato';

  @override
  String get tripManagementFinalStatusActive => 'Attivo';

  @override
  String get tripManagementFinalStatusClosed => 'Archiviato';

  @override
  String get tripManagementFinalStatusActiveBody => 'Il viaggio è attivo e compare normalmente tra i viaggi in corso o programmati.';

  @override
  String get tripManagementFinalStatusClosedBody => 'Il viaggio è archiviato, ma resta completamente consultabile e modificabile.';

  @override
  String get tripManagementFinalArchiveAction => 'Archivia viaggio';

  @override
  String get tripManagementFinalArchiveActionSubtitle => 'Sposta il viaggio tra quelli archiviati senza bloccare modifiche o consultazione';

  @override
  String get tripManagementFinalReactivateAction => 'Riattiva viaggio';

  @override
  String get tripManagementFinalReactivateActionSubtitle => 'Riporta il viaggio allo stato attivo';

  @override
  String get tripManagementFinalArchiveConfirmTitle => 'Archiviare il viaggio?';

  @override
  String get tripManagementFinalArchiveConfirmBody => 'Il viaggio verrà contrassegnato come archiviato. Tutti i dati resteranno disponibili e potrai continuare a consultarli e modificarli.';

  @override
  String get tripManagementFinalArchiveConfirmAction => 'Archivia';

  @override
  String get tripManagementFinalReactivateConfirmTitle => 'Riattivare il viaggio?';

  @override
  String get tripManagementFinalReactivateConfirmBody => 'Il viaggio tornerà allo stato attivo senza perdere o modificare alcun contenuto.';

  @override
  String get tripManagementFinalReactivateConfirmAction => 'Riattiva';

  @override
  String get tripManagementFinalStatusUpdated => 'Stato del viaggio aggiornato';

  @override
  String get tripManagementFinalOperationsSection => 'Operazioni';

  @override
  String get tripManagementFinalDuplicateConfirmTitle => 'Duplicare il viaggio?';

  @override
  String get tripManagementFinalDuplicateConfirmBody => 'Copia nome, date, destinazione e bucket list. Alloggi, trasporti, prenotazioni, itinerario, note, checklist, ricordi e spese non si copiano. Il nuovo viaggio avrà come unico membro chi lo duplica.';

  @override
  String get tripManagementFinalDuplicateConfirmAction => 'Duplica';

  @override
  String tripManagementFinalDuplicateCopyName(String name) {
    return 'Copia di $name';
  }

  @override
  String get tripManagementFinalDuplicateSuccessTitle => 'Viaggio duplicato';

  @override
  String tripManagementFinalDuplicateSuccessBody(String name) {
    return 'La copia \"$name\" è stata creata correttamente.';
  }

  @override
  String get tripManagementFinalDuplicateOpen => 'Apri copia';

  @override
  String get tripManagementFinalStayHere => 'Resta qui';

  @override
  String get tripManagementFinalDangerSection => 'Zona pericolosa';

  @override
  String get tripManagementFinalDeleteCloudWarning => 'Eliminare il viaggio da Amaterasu NON elimina i file personali presenti su Google Drive, OneDrive o Dropbox. Quei file restano sotto il controllo dell\'account cloud esterno.';

  @override
  String tripManagementFinalDeleteConfirmInstruction(String name) {
    return 'Per confermare l\'eliminazione definitiva, scrivi esattamente \"$name\".';
  }

  @override
  String get tripManagementFinalDeleteInputLabel => 'Nome del viaggio';

  @override
  String get tripManagementFinalAccessDenied => 'Non hai accesso alla gestione di questo viaggio.';

  @override
  String get budgetScreenTitle => 'Budget e Spese';

  @override
  String get budgetAddExpense => 'Aggiungi spesa';

  @override
  String get budgetSplitExpense => 'Come si divide la spesa';

  @override
  String get budgetSupplierPayments => 'Chi ha pagato il fornitore';

  @override
  String get budgetBalanceLoadError => 'Impossibile aggiornare i saldi.';

  @override
  String get budgetMovementConfirmed => 'Confermato';

  @override
  String get budgetMovementHistory => 'Storico rimborsi';

  @override
  String get budgetMovementPending => 'In attesa';

  @override
  String get budgetMovementRejected => 'Rifiutato';

  @override
  String get budgetNamesUnavailable => 'Nomi dei viaggiatori non disponibili.';

  @override
  String get budgetNoMovements => 'Nessun rimborso registrato.';

  @override
  String get budgetNothingToPay => 'Nessun rimborso da effettuare.';

  @override
  String get budgetNothingToReceive => 'Nessun rimborso da ricevere.';

  @override
  String get budgetOthersOweYou => 'Ti devono';

  @override
  String get budgetPendingConfirmation => 'In attesa di conferma';

  @override
  String get budgetYouOwe => 'Devi restituire';

  @override
  String get budgetEven => 'Sei in pari: nessun rimborso da dare o da ricevere.';

  @override
  String get budgetMyShareInfo => 'La somma delle tue parti nelle spese condivise a cui partecipi.';

  @override
  String get budgetGroupTotalInfo => 'Il totale delle spese condivise a cui partecipi, di tutto il gruppo.';

  @override
  String get budgetIPaidInfo => 'Quanto hai pagato tu di tasca tua per il gruppo.';

  @override
  String get budgetPlanGroupTitle => 'Budget del gruppo per categoria';

  @override
  String get budgetPlanPersonalTitle => 'Il mio budget per categoria';

  @override
  String get budgetPlanEdit => 'Imposta';

  @override
  String get budgetPlanSave => 'Salva';

  @override
  String budgetPlanTotal(String amount) {
    return 'Totale previsto: $amount';
  }

  @override
  String budgetPlanHint(String currency) {
    return 'Importi previsti in $currency; lascia vuoto per non impostarlo.';
  }

  @override
  String budgetPlanLine(String spent, String planned) {
    return 'Speso $spent su $planned';
  }

  @override
  String budgetPlanOverBy(String amount) {
    return 'Oltre il previsto di $amount';
  }

  @override
  String budgetPlanOver(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categorie oltre il previsto',
      one: '1 categoria oltre il previsto',
    );
    return '$_temp0';
  }

  @override
  String get budgetPlanPartial => 'Parziale: alcuni importi non hanno un tasso di cambio.';

  @override
  String get budgetSplitAmounts => 'Importi';

  @override
  String get budgetSplitPercent => 'Percentuali';

  @override
  String get budgetSplitParts => 'Parti';

  @override
  String get budgetSplitPartsSuffix => 'parti';

  @override
  String get budgetSplitPercentSum => 'Le percentuali devono fare 100 % (fino a due decimali).';

  @override
  String get budgetSplitPartsInvalid => 'Scrivi un numero intero di parti per ogni persona (almeno una parte in tutto).';

  @override
  String get privacyExportButton => 'Scarica i miei dati';

  @override
  String get privacyExpensesReportBody => 'Il report delle spese di un viaggio si scarica da Esporta del viaggio.';

  @override
  String privacyExpensesReportOpen(String trip) {
    return 'Report spese · $trip';
  }

  @override
  String get privacyExportBusy => 'Preparo il file...';

  @override
  String get privacyExportDone => 'File scaricato: tienilo come copia dei tuoi dati.';

  @override
  String get privacyExportError => 'Non è stato possibile creare il file. Riprova.';

  @override
  String get memoryPlace => 'Luogo (facoltativo)';

  @override
  String get memoryMap => 'Mappa dei ricordi';

  @override
  String get authPrivacyPolicy => 'Informativa privacy';

  @override
  String get shoppingMarkBought => 'Segna comprato';

  @override
  String get shoppingUnmarkBought => 'Segna da comprare';

  @override
  String get authCreateAccountButton => 'Crea account';

  @override
  String get authConsent => 'Ho letto l\'informativa privacy e accetto i termini.';

  @override
  String get authConsentRead => 'Leggi l\'informativa';

  @override
  String get authConsentMissing => 'Per creare l\'account spunta \"Ho letto l\'informativa privacy\".';

  @override
  String authRegisterMissing(String fields) {
    return 'Manca: $fields.';
  }

  @override
  String tripHomeReadyWhich(String label, String element) {
    return '$label: $element';
  }

  @override
  String speseRevisionIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Se nessuno rifiuta, vale da sola tra $days giorni',
      one: 'Se nessuno rifiuta, vale da sola tra 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get speseRevisionDue => 'Sono passati 3 giorni senza rifiuti: la modifica si può applicare.';

  @override
  String get speseRevisionApply => 'Applica la modifica';

  @override
  String get speseRevisionApplyNow => 'Applica ora';

  @override
  String get speseRevisionReject => 'Rifiuta';

  @override
  String get exportExpensesTitle => 'Report spese';

  @override
  String get exportExpensesBody => 'Tutte le spese del viaggio con rimborsi e totali: CSV per Excel o PDF da stampare. Solo lettura.';

  @override
  String get exportPdfWithExpenses => 'Aggiungi il report spese';

  @override
  String get speseSituationTitle => 'La tua situazione';

  @override
  String speseOweYou(String amount) {
    return 'Ti devono $amount';
  }

  @override
  String speseYouOwe(String amount) {
    return 'Devi restituire $amount';
  }

  @override
  String get speseEven => 'Sei in pari';

  @override
  String get speseOweYouLabel => 'Ti devono';

  @override
  String get speseYouOweLabel => 'Devi restituire';

  @override
  String get speseContiTitle => 'Conti';

  @override
  String get speseContiSubtitle => 'Chi deve a chi';

  @override
  String get speseContiOpen => 'Conti';

  @override
  String speseSpentLine(String mine, String group) {
    return 'Hai speso $mine · gruppo $group';
  }

  @override
  String speseSpentMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spese non ancora contate: manca il cambio',
      one: '1 spesa non ancora contata: manca il cambio',
    );
    return '$_temp0';
  }

  @override
  String get speseTitle => 'Spese';

  @override
  String get speseShortest => 'Conti più corti';

  @override
  String speseShortestCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bastano $count rimborsi per chiudere tutto',
      one: 'Basta 1 rimborso per chiudere tutto',
    );
    return '$_temp0';
  }

  @override
  String get speseShortestNone => 'Nessun rimborso da fare';

  @override
  String get speseShortestNote => 'È una proposta: ogni rimborso si segna poi qui sotto con \"Ho pagato\" e \"Confermo\".';

  @override
  String speseHikariShortest(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Con $count rimborsi siete tutti pari. Ho già fatto io i conti più corti.',
      one: 'Con 1 rimborso siete tutti pari. Ho già fatto io i conti più corti.',
    );
    return '$_temp0';
  }

  @override
  String speseDailyGroup(String value) {
    return 'Gruppo: $value al giorno';
  }

  @override
  String speseDailyMine(String value) {
    return 'Tu: $value al giorno';
  }

  @override
  String speseDailyDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'su $count giorni',
      one: 'su 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get soldiMyShareGroup => 'La mia parte nel gruppo';

  @override
  String get soldiMyTotalCost => 'Totale a mio carico (senza le spese previste)';

  @override
  String soldiReturned(String value) {
    return 'di cui già restituito $value';
  }

  @override
  String get soldiExplainTitle => 'Come si arriva a questo numero';

  @override
  String get soldiExplainTotal => 'Totale';

  @override
  String get soldiExplainNone => 'Nessuna voce.';

  @override
  String get soldiExplainUntitled => 'Spesa senza titolo';

  @override
  String get soldiExplainHint => 'Tocca per vedere le voci';

  @override
  String get soldiClose => 'Chiudi';

  @override
  String soldiDailyTripDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'su $count giorni di viaggio',
      one: 'su 1 giorno di viaggio',
    );
    return '$_temp0';
  }

  @override
  String get speseTableDate => 'Data';

  @override
  String get speseTableStatus => 'Stato';

  @override
  String get speseTablePaidBy => 'Pagato da';

  @override
  String speseCardPaidBy(String category, String names) {
    return '$category · pagato da $names';
  }

  @override
  String speseCardYourShare(String amount) {
    return 'tua parte $amount';
  }

  @override
  String get speseViewTable => 'Vista tabella';

  @override
  String get speseViewCards => 'Vista a schede';

  @override
  String get speseNewTitle => 'Nuova spesa';

  @override
  String get speseQuickTitle => 'Spesa veloce';

  @override
  String get speseStepWhat => 'Quanto e cosa';

  @override
  String get speseAmount => 'Importo';

  @override
  String get speseName => 'Cosa hai pagato';

  @override
  String get speseCurrency => 'Valuta';

  @override
  String get speseCategory => 'Categoria';

  @override
  String get speseGroup => 'Di gruppo';

  @override
  String get speseMine => 'Solo mia';

  @override
  String get speseWhoPaid => 'Chi ha pagato';

  @override
  String get speseYouPaid => 'Hai pagato tu. Se ha pagato un\'altra persona, sarà lei a segnarlo.';

  @override
  String get speseAlreadyPaid => 'Già pagata';

  @override
  String get speseToPay => 'Da pagare';

  @override
  String get speseForeseen => 'Prevista';

  @override
  String get speseHowSplit => 'Come si divide';

  @override
  String get speseSplitEqual => 'Uguale';

  @override
  String get speseSplitAmounts => 'Importi';

  @override
  String get speseSplitPercent => '%';

  @override
  String get speseSplitParts => 'Parti';

  @override
  String get speseWhoTakesPart => 'Chi partecipa';

  @override
  String speseShareOf(String amount) {
    return 'Parte: $amount';
  }

  @override
  String get speseCheck => 'Controlla e salva';

  @override
  String get speseReceipt => 'Allega ricevuta (link alla cartella Drive del viaggio, facoltativo)';

  @override
  String get speseQuickHint => 'Divisa in parti uguali tra tutti; il resto lo completi dopo.';

  @override
  String get speseErrorAmount => 'Scrivi un importo valido.';

  @override
  String get speseErrorName => 'Scrivi cosa hai pagato.';

  @override
  String get speseErrorPeople => 'Scegli almeno una persona.';

  @override
  String get speseErrorSplit => 'Le parti non tornano con il totale.';

  @override
  String get speseSaveError => 'Non è stato possibile salvare la spesa. Riprova.';

  @override
  String get speseSaved => 'Spesa salvata!';

  @override
  String get dataOnDevice => 'Sul dispositivo';

  @override
  String get dataClearCache => 'Elimina cache';

  @override
  String get dataClearCacheSubtitle => 'Foto e mappe salvate su questo dispositivo. I tuoi dati restano sul server.';

  @override
  String get dataClearCacheOfflineSubtitle => 'Foto, mappe e copia dei viaggi su questo dispositivo. I tuoi dati restano sul server.';

  @override
  String get dataClearCacheConfirmTitle => 'Eliminare la cache?';

  @override
  String get dataClearCacheConfirmBody => 'Si cancellano foto, mappe e la copia dei viaggi su questo dispositivo, poi la pagina si ricarica. I tuoi dati restano sul server.';

  @override
  String get dataClearCacheConfirm => 'Elimina';

  @override
  String get dataOfflineTrips => 'Viaggi sul dispositivo';

  @override
  String get dataOfflineNotDownloaded => 'Non scaricato';

  @override
  String dataOfflineDownloaded(String size, String date) {
    return 'Sul dispositivo · $size · $date';
  }

  @override
  String get dataOfflineDownload => 'Scarica per usarlo senza rete';

  @override
  String get dataOfflineRemove => 'Togli dal dispositivo';

  @override
  String dataOfflineDone(String trip) {
    return '$trip è sul dispositivo.';
  }

  @override
  String get dataOfflineFailed => 'Non sono riuscita a scaricarlo. Riprova con la rete.';

  @override
  String get dataOfflineRemoveTitle => 'Togliere il viaggio dal dispositivo?';

  @override
  String get dataOfflineRemoveBody => 'La copia sul dispositivo si cancella e la pagina si ricarica. Gli altri viaggi scaricati si riscaricano da soli.';

  @override
  String get dataOfflineLimits => 'Senza rete i viaggi scaricati si consultano tenendo la pagina aperta; le modifiche partono quando torna la rete, le spese hanno bisogno della rete. La mappa Google e le foto dei luoghi non funzionano senza rete.';

  @override
  String get dataOfflineSpace => 'Spazio occupato';

  @override
  String dataOfflineSpaceValue(String size) {
    return '$size usati da Amaterasu Trip su questo dispositivo';
  }

  @override
  String get dataOfflineSpaceUnknown => 'Questo browser non lo indica';

  @override
  String get dataCacheCleared => 'Cache eliminata.';

  @override
  String get sectionsInfoPanelEmpty => 'Tocca una card: i dettagli compaiono qui.';

  @override
  String get sectionsInfoPanelHikari => 'Tocca un elemento per vedere i dettagli.';

  @override
  String get sectionsDetailEdit => 'Modifica';

  @override
  String get cropTitle => 'Sistema la foto';

  @override
  String get cropCover => 'Copertina 16:9';

  @override
  String get cropSquare => 'Quadrato';

  @override
  String get cropFree => 'Libero';

  @override
  String get cropRotate => 'Ruota';

  @override
  String get cropUse => 'Usa';

  @override
  String get cropHint => 'Trascina per spostare · pizzica o usa la rotellina per lo zoom';

  @override
  String get cropError => 'Non è stato possibile ritagliare la foto.';

  @override
  String get restaurantPriceCheap => 'Economico';

  @override
  String get restaurantPriceMedium => 'Medio';

  @override
  String get restaurantPriceMediumHigh => 'Medio-alto';

  @override
  String get restaurantPriceHigh => 'Alto';

  @override
  String get tripNavToday => 'Oggi';

  @override
  String get tripNavMap => 'Mappa';

  @override
  String get tripNavQuick => 'Al volo';

  @override
  String get tripNavSummary => 'Riepilogo';

  @override
  String get tripNavMemories => 'Ricordi';

  @override
  String get tripNavAccounts => 'Conti';

  @override
  String get tripQuickTitle => 'Aggiungi al volo';

  @override
  String get tripQuickExpense => 'Spesa';

  @override
  String get tripQuickExpenseHint => 'Apre le spese del viaggio';

  @override
  String get tripQuickNote => 'Nota';

  @override
  String get tripQuickNoteHint => 'Apre le note del viaggio';

  @override
  String get tripQuickSubtitle => 'Solo le cose che servono in giro, con un tocco.';

  @override
  String get tripQuickFastExpense => 'Spesa veloce';

  @override
  String get tripQuickFastExpenseHint => 'Importo e chi ha pagato, il resto dopo';

  @override
  String get tripQuickDayNote => 'Nota del giorno';

  @override
  String get tripQuickDayNoteHint => 'Due righe sul diario';

  @override
  String get tripQuickPlace => 'Posto trovato ora';

  @override
  String get tripQuickPlaceHint => 'Salvalo in Luoghi salvati';

  @override
  String get tripQuickDone => 'Segna fatto';

  @override
  String get tripQuickDoneHint => 'Spunta la tappa in corso';

  @override
  String get tripQuickPhoto => 'Foto nei Ricordi';

  @override
  String get tripQuickPhotoHint => 'Apre la cartella condivisa';

  @override
  String get tripQuickClose => 'Chiudi';

  @override
  String get tripMoreGroupOrganize => 'Organizza';

  @override
  String get tripMoreGroupTools => 'Strumenti';

  @override
  String get tripMoreGroupTrip => 'Viaggio';

  @override
  String get tripTravellerQuizSaveError => 'Salvataggio non riuscito. Riprova.';

  @override
  String get tripTravellerQuizUnsavedTitle => 'Modifiche non salvate';

  @override
  String get tripTravellerQuizUnsavedBody => 'Vuoi uscire senza salvare le risposte?';

  @override
  String get tripTravellerQuizStay => 'Resta';

  @override
  String get tripTravellerQuizLeave => 'Esci';

  @override
  String get tripTravellerQuizYes => 'Sì';

  @override
  String get tripTravellerQuizNo => 'No';

  @override
  String get tripTravellerQuizTitle => 'Il mio questionario';

  @override
  String get tripTravellerQuizLoadError => 'Impossibile caricare i dati del viaggio.';

  @override
  String get tripTravellerQuizNotMember => 'Non sei un membro attivo di questo viaggio.';

  @override
  String get tripTravellerQuizHeading => 'Organizza il tuo viaggio';

  @override
  String get tripTravellerQuizIntro => 'Tre semplici domande per organizzarti insieme agli altri viaggiatori.';

  @override
  String get tripTravellerQuizQuestionInternet => 'Avrai una connessione Internet o una eSIM?';

  @override
  String get tripTravellerQuizQuestionChecked => 'Porterai un bagaglio da stiva?';

  @override
  String get tripTravellerQuizQuestionCabin => 'Porterai un bagaglio a mano da 10 kg?';

  @override
  String get tripTravellerQuizSaving => 'Salvataggio...';

  @override
  String get tripTravellerQuizSave => 'Salva e torna al viaggio';

  @override
  String get tripTravellerQuizBack => 'Indietro';

  @override
  String get uiShowPassword => 'Mostra la password';

  @override
  String get uiHidePassword => 'Nascondi la password';

  @override
  String get uiClear => 'Cancella';

  @override
  String get bucketGroupTitle => 'Dalla bucket list';

  @override
  String get bucketGroupHint => 'Idee della bucket list adatte a questa sezione: trasformale per aggiungere i dettagli. L\'idea resta com\'è.';

  @override
  String get bucketTransform => 'Trasforma in...';

  @override
  String get bucketTransformRestaurant => 'Trasforma in ristorante';

  @override
  String get bucketTransformPlace => 'Trasforma in luogo';

  @override
  String get bucketInRestaurants => 'Già in Ristoranti';

  @override
  String get bucketInPlaces => 'Già in Luoghi salvati';

  @override
  String get bucketGoTo => 'Vai a...';

  @override
  String get checklistAddToShopping => 'Aggiungi a Shopping';

  @override
  String get checklistInShopping => 'In Shopping';

  @override
  String get mascotTipOk => 'Ho capito';

  @override
  String get mapProblemKey => 'La mappa non si apre: Google non ha accettato la richiesta da questo indirizzo. Il resto del viaggio funziona; Indicazioni apre comunque Google Maps.';

  @override
  String get mapProblemLoad => 'La mappa non si è caricata. Controlla la connessione e tocca Riprova.';

  @override
  String votoSemantics(String level) {
    return 'Priorità $level';
  }

  @override
  String get listSlowLoading => 'Ci sta mettendo più del solito. Controlla la connessione: l\'elenco arriva appena possibile.';

  @override
  String get welcomeTitle1 => 'Ciao, sono Hikari';

  @override
  String get welcomeBody1 => 'Ti accompagno nel tuo viaggio: qui scrivi, organizzi e ritrovi tutto in un posto solo.';

  @override
  String get welcomeTitle2 => 'Prima crea il viaggio';

  @override
  String get welcomeBody2 => 'In Viaggi tocca \"Nuovo viaggio\": nome, date e destinazione. Il resto lo aggiungi quando vuoi.';

  @override
  String get welcomeTitle3 => 'Prima, Durante, Dopo';

  @override
  String get welcomeBody3 => 'La Home del viaggio cambia con le date: prima ti aiuta a prepararti, durante mostra la giornata, dopo raccoglie i ricordi.';

  @override
  String get welcomeTitle4 => 'Spese e Conti';

  @override
  String get welcomeBody4 => 'Segna le spese di gruppo e quelle personali. In Conti vedi chi deve a chi e segni i rimborsi.';

  @override
  String get welcomeTitle5 => 'Tutto pronto';

  @override
  String get welcomeBody5 => 'Se hai un dubbio, in Supporto trovi le domande frequenti. Buon viaggio!';

  @override
  String get welcomeNext => 'Avanti';

  @override
  String get welcomeStart => 'Inizia';

  @override
  String get welcomeSkip => 'Salta';

  @override
  String welcomeStep(int step, int total) {
    return '$step di $total';
  }

  @override
  String get tipHome => 'Qui trovi il viaggio in corso o il prossimo, con quello che serve oggi. Tocca una card per entrare nel viaggio.';

  @override
  String get tipTrips => 'Tutti i tuoi viaggi, divisi tra in corso, in programma e passati. Con Nuovo viaggio ne crei uno in quattro passi.';

  @override
  String get tipSettings => 'Qui scegli lingua, aspetto e accessibilità, e gestisci account e privacy.';

  @override
  String get tipTrip => 'La Home del viaggio cambia con le date: prima ti aiuta a preparare, durante ti mostra la giornata, dopo ti fa ripercorrere il viaggio.';

  @override
  String get tipItinerary => 'Il viaggio giorno per giorno. Aggiungi le tappe dalle altre sezioni o scrivine di nuove, poi mettile nell\'ordine giusto.';

  @override
  String get tipBucketList => 'Le idee del gruppo: chi viaggia con te può votarle e le migliori entrano nell\'itinerario.';

  @override
  String get tipMore => 'Tutte le sezioni del viaggio in un posto: organizza, strumenti e impostazioni.';

  @override
  String get tipMap => 'Tutti i luoghi del viaggio su una mappa. Tocca un segnaposto per i dettagli e le indicazioni, che si aprono in Google Maps.';

  @override
  String get tipExpenses => 'Segna chi ha pagato cosa: i conti li fa l\'app e ti dice chi deve restituire a chi, con meno rimborsi possibili.';

  @override
  String get tipRestaurants => 'I posti dove mangiare, con orari e prenotazioni. Un tocco e finiscono nell\'itinerario.';

  @override
  String get tipHotels => 'Gli alloggi del viaggio, con le date di arrivo e partenza e la spesa collegata.';

  @override
  String get tipShopping => 'Le cose da comprare. Quando segni Comprato puoi aggiungere subito la spesa.';

  @override
  String get tipConvert => 'Converti gli importi tra la tua valuta e quella del posto, con i valori più usati già pronti.';

  @override
  String get tipWeather => 'Il meteo dei giorni del viaggio, con le ore della giornata.';

  @override
  String get tipCountryInfo => 'Le informazioni utili sul paese, divise per argomento.';

  @override
  String get tipSearch => 'Cerca in tutto il viaggio: note, luoghi, prenotazioni, spese e altro.';

  @override
  String get tipExport => 'Prepara il PDF del viaggio, il file del calendario o il report delle spese. Scegli tu cosa metterci.';

  @override
  String get tipCalendar => 'Aggiungi le date del viaggio al tuo calendario, scegliendo quali categorie portare.';

  @override
  String get tipStats => 'I numeri del viaggio: giorni, luoghi, chilometri a piedi e un riassunto delle spese.';

  @override
  String get tipAudit => 'Chi ha fatto cosa nel viaggio, giorno per giorno.';

  @override
  String get tipChecklists => 'Le liste da spuntare, come la valigia. Puoi partire da un modello.';

  @override
  String get tipTransport => 'Voli, treni e spostamenti, con orari e posti. Ogni tratta può entrare nell\'itinerario.';

  @override
  String get tipBookings => 'Le prenotazioni con i loro codici. Incolla una conferma e i dati si compilano da soli.';

  @override
  String get tipSavedPlaces => 'Il raccoglitore dei posti che ti incuriosiscono: decidi dopo se metterli nell\'itinerario.';

  @override
  String get tipMemories => 'Il diario del viaggio: scrivi com\'è andata la giornata e collega le foto.';

  @override
  String get tipNotes => 'Le note del viaggio. Con il + scegli una nota vuota o parti da un modello.';

  @override
  String get appearanceHikariTips => 'Suggerimenti di Hikari';

  @override
  String get appearanceHikariTipsSummary => 'Consigli brevi, una volta sola';

  @override
  String get appearanceHikariTipsReset => 'Ripristina i suggerimenti';

  @override
  String get appearanceHikariTipsResetDone => 'Suggerimenti ripristinati';

  @override
  String get mascotLabel => 'Hikari';

  @override
  String get mascotNext => 'Avanti';

  @override
  String uiErrorCode(String code) {
    return 'Codice: $code';
  }

  @override
  String get uiErrorRetry => 'Riprova';

  @override
  String get uiErrorDetails => 'Dettagli';

  @override
  String get tripsLoadFailed => 'Non riesco a caricare i viaggi. Riprova tra poco.';

  @override
  String get updateNoticeTitle => 'Nuova versione disponibile';

  @override
  String get updateNoticeBody => 'È uscita una versione più nuova di Amaterasu Trip. Ricarica la pagina per usarla: quello che hai salvato resta com\'è.';

  @override
  String get updateNoticeReload => 'Ricarica';

  @override
  String get updateNoticeLater => 'Più tardi';

  @override
  String get budgetYourBalance => 'La tua situazione';

  @override
  String get budgetRevisionApprove => 'Approva';

  @override
  String get budgetRevisionApproved => 'Ha approvato';

  @override
  String get budgetRevisionCancel => 'Annulla';

  @override
  String get budgetRevisionEdit => 'Modifica spesa';

  @override
  String get budgetRevisionInfo => 'Le modifiche economiche devono essere approvate dai viaggiatori interessati prima di diventare effettive.';

  @override
  String get budgetRevisionInvalid => 'Controlla importi, quote e stato del pagamento: devono essere coerenti.';

  @override
  String get budgetRevisionLoadError => 'Impossibile caricare le modifiche proposte.';

  @override
  String get budgetRevisionLocked => 'Questa spesa contiene rimborsi registrati: la revisione economica e bloccata per preservare lo storico.';

  @override
  String get budgetRevisionOutstanding => 'Da saldare';

  @override
  String get budgetRevisionPaid => 'Saldata';

  @override
  String get budgetRevisionPaymentStatus => 'Stato del pagamento al fornitore';

  @override
  String get budgetRevisionPending => 'Modifica in attesa di approvazione';

  @override
  String get budgetRevisionPlanned => 'Prevista';

  @override
  String get budgetRevisionPropose => 'Proponi modifica';

  @override
  String get budgetRevisionReject => 'Rifiuta';

  @override
  String get budgetRevisionSection => 'Modifiche e approvazioni';

  @override
  String get budgetRevisionSent => 'Richiesta registrata. Lo stato si aggiornera dopo le approvazioni.';

  @override
  String get budgetRevisionShares => 'Quote individuali';

  @override
  String get budgetRevisionTotal => 'Importo totale';

  @override
  String get budgetRevisionWaiting => 'In attesa';

  @override
  String get budgetMultiPayerHeading => 'Chi ha effettivamente pagato il fornitore';

  @override
  String get budgetMultiPayerApproval => 'Ogni viaggiatore interessato, compreso chi viene indicato come pagatore, deve approvare la modifica.';

  @override
  String get b6Group => 'Spese del gruppo';

  @override
  String get b6Personal => 'Le mie spese personali';

  @override
  String get b6GroupByCategory => 'Spese del gruppo per categoria';

  @override
  String get b6PersonalByCategory => 'Le mie spese per categoria';

  @override
  String get b6Category => 'Categoria';

  @override
  String get b6CreateCategory => 'Nuova categoria';

  @override
  String get b6EditCategory => 'Modifica categoria';

  @override
  String get b6CategoryName => 'Nome categoria';

  @override
  String get b6LoadingError => 'Impossibile caricare il riepilogo.';

  @override
  String get b6PersonalTotal => 'Totale delle mie spese';

  @override
  String get b6GroupTotal => 'Totale del gruppo';

  @override
  String get b6PartialTotal => 'Totale parziale: alcune valute non sono convertibili.';

  @override
  String get b6ExpenseCount => 'Numero spese';

  @override
  String get b6MyShare => 'La mia parte';

  @override
  String get b6LatestExpense => 'Ultima spesa';

  @override
  String get b6PaidToSuppliers => 'Pagato ai fornitori';

  @override
  String get b6OutstandingSuppliers => 'Ancora da pagare';

  @override
  String get b6NoExpenses => 'Nessuna spesa disponibile per il grafico.';

  @override
  String get b6RateSource => 'Fonte e data dei cambi applicati:';

  @override
  String b6RateSourceCount(int count) {
    return 'Fonte e data dei cambi applicati ($count): tocca per vederli';
  }

  @override
  String get b6RateDoesNotChangeDebts => 'La conversione è informativa: quote, debiti e rimborsi restano nella valuta originale.';

  @override
  String get b6MissingRate => 'Cambio non disponibile. Importi esclusi, nessun valore inventato:';

  @override
  String get b6ExcludedCount => 'spese non convertite.';

  @override
  String get b6ManualRate => 'Correggi tasso manualmente';

  @override
  String get b6RateValue => 'Tasso (valuta destinazione per 1 unità originale)';

  @override
  String get b6RateReason => 'Motivo della correzione (obbligatorio)';

  @override
  String get b6InvalidRate => 'Inserisci un tasso positivo e una motivazione.';

  @override
  String get b6Cancel => 'Annulla';

  @override
  String get b6Save => 'Salva';

  @override
  String get b86FormerTraveler => 'Ex viaggiatore';

  @override
  String get b86ReadOnlyFormer => 'Ex viaggiatore: debito in sola lettura';

  @override
  String get b86CloseDebt => 'Chiudi debito';

  @override
  String get b86CloseDebtTitle => 'Chiudi il debito di un ex viaggiatore';

  @override
  String get b86CloseDebtExplain => 'Il debito originale resta nello storico. Verranno registrati chi lo ha chiuso, quando e perché.';

  @override
  String get b86CloseDebtReason => 'Motivo (obbligatorio)';

  @override
  String get b86CloseDebtInvalid => 'Scrivi un motivo di almeno 3 caratteri.';

  @override
  String get b86Closed => 'Chiuso (ex viaggiatore)';

  @override
  String b86ClosedBy(String name) {
    return 'Chiuso da $name';
  }

  @override
  String b86Reason(String reason) {
    return 'Motivo: $reason';
  }

  @override
  String get b86ExpenseHistory => 'Storico della spesa';

  @override
  String get b86HistoryEmpty => 'Nessuna operazione registrata.';

  @override
  String get b86HistoryError => 'Impossibile caricare lo storico.';

  @override
  String get b86HistoryVisibility => 'Ogni viaggiatore vede solo le operazioni delle spese a cui partecipa. Le spese private sono visibili solo a te.';

  @override
  String b86EvCreated(String actor) {
    return '$actor ha creato la spesa';
  }

  @override
  String b86EvRevised(String actor, String version) {
    return '$actor ha applicato la modifica n. $version';
  }

  @override
  String b86EvRefundRequested(String actor, String other) {
    return '$actor ha segnalato un rimborso a $other';
  }

  @override
  String b86EvRefundConfirmed(String actor, String other) {
    return '$actor ha confermato il rimborso di $other';
  }

  @override
  String b86EvRefundRejected(String actor, String other) {
    return '$actor ha rifiutato il rimborso di $other';
  }

  @override
  String b86EvDebtClosed(String actor, String other) {
    return '$actor ha chiuso il debito di $other';
  }

  @override
  String b86EvCancelRequested(String actor) {
    return '$actor ha chiesto di annullare la spesa';
  }

  @override
  String b86EvCancelApproved(String actor) {
    return '$actor ha approvato l\'annullamento';
  }

  @override
  String b86EvCancelRejected(String actor) {
    return '$actor ha rifiutato l\'annullamento';
  }

  @override
  String b86EvCancelled(String actor) {
    return 'Spesa annullata da $actor';
  }

  @override
  String b86EvRateChanged(String actor, String rate) {
    return '$actor ha corretto il tasso di cambio ($rate)';
  }

  @override
  String get b86EvUnknown => 'Operazione registrata';

  @override
  String get b86PrivateTag => 'Privata';

  @override
  String get b86UnknownTime => 'Data non disponibile';

  @override
  String get b85CategoryChart => 'Ripartizione per categoria';

  @override
  String get b85TrendChart => 'Andamento nel tempo';

  @override
  String get b85TrendByDay => 'Totale per giorno';

  @override
  String get b85TrendByMonth => 'Totale per mese';

  @override
  String get b85ChartsExcludeMissingRates => 'I grafici non includono le spese senza tasso di cambio.';

  @override
  String b85ChartSemantics(String description) {
    return 'Grafico: $description';
  }

  @override
  String get btAmountOriginal => 'Originale';

  @override
  String get btAmountAutomaticExchangeRate => 'Cambio automatico';

  @override
  String get btAmountEstimatedExchangeRate => 'Cambio stimato';

  @override
  String get btAmountEstimatedInfo => 'La spesa è in una data futura: si usa l\'ultimo tasso disponibile. Quando arriva la data, viene bloccato il tasso di quel giorno.';

  @override
  String get budgetKindPersonal => 'Personale';

  @override
  String get budgetKindGroup => 'Gruppo';

  @override
  String get sectionsExpensePersonalCreated => 'Spesa personale creata e collegata (la vedi solo tu).';

  @override
  String get sectionsExpensePickAnyTitle => 'Scegli una spesa';

  @override
  String get sectionsExpensePersonalLinked => 'Spesa personale collegata (la vedi solo tu).';

  @override
  String sectionsExpensePersonalTitle(String title) {
    return 'Spesa personale: $title';
  }

  @override
  String get btAmountConverting => 'Conversione in corso';

  @override
  String get btAmountExchangeRateUnavailable => 'Tasso di cambio non disponibile';

  @override
  String get btDashMyAdvances => 'Ho pagato';

  @override
  String get btCatAccommodation => 'Alloggio';

  @override
  String get btCatFoodDrinks => 'Cibo e bevande';

  @override
  String get btCatTransport => 'Trasporti';

  @override
  String get btCatActivities => 'Attività';

  @override
  String get btCatOther => 'Altro';

  @override
  String get btHistHistoryUnavailable => 'Storico non disponibile';

  @override
  String get btHistShare => 'Parte';

  @override
  String get btHistAdvance => 'Anticipo';

  @override
  String get btHistAccount => 'Conto';

  @override
  String get btHistRevision => 'Revisione';

  @override
  String get btMethodsCash => 'Contanti';

  @override
  String get btMethodsCard => 'Carta';

  @override
  String get btMethodsBankTransfer => 'Bonifico';

  @override
  String get btMethodsOther => 'Altro';

  @override
  String get btMethodsPaymentMethods => 'Metodi di pagamento';

  @override
  String get btMethodsRecordHowYouPaid => 'Indica come hai pagato, anche usando piu metodi.';

  @override
  String get btMethodsMethod => 'Metodo';

  @override
  String get btMethodsAmountPaid => 'Importo pagato';

  @override
  String get btMethodsAccountCurrencyEG => 'Valuta del conto (es. EUR)';

  @override
  String get btMethodsActualAccountDebitIf => 'Addebito effettivo, se noto';

  @override
  String get btMethodsMethodDescription => 'Descrizione metodo';

  @override
  String get btActionRemove => 'Rimuovi';

  @override
  String get btMethodsAddMethod => 'Aggiungi metodo';

  @override
  String get btControlsRequestRecorded => 'Richiesta registrata.';

  @override
  String get btControlsConfirmAction => 'Conferma operazione';

  @override
  String get btControlsTheExpenseWillBe => 'La spesa sarà annullata solo dopo tutte le approvazioni necessarie. Lo storico sarà conservato.';

  @override
  String get btActionCancel => 'Annulla';

  @override
  String get btActionConfirm => 'Conferma';

  @override
  String get btControlsCancelledExpenseHistoryRetained => 'Spesa annullata · storico conservato';

  @override
  String get btControlsExpenseManagement => 'Gestione spesa';

  @override
  String get btControlsCancelPersonalExpense => 'Annulla spesa personale';

  @override
  String get btControlsProposeCancellation => 'Proponi annullamento';

  @override
  String btControlsPendingCancellation(Object value1, Object value2) {
    return 'Annullamento in attesa: $value1/$value2';
  }

  @override
  String get btActionReject => 'Rifiuta';

  @override
  String get btControlsApprove => 'Approva';

  @override
  String get btListPaid => 'Saldata';

  @override
  String get btStatusPlanned => 'Prevista';

  @override
  String get btStatusOutstanding => 'Da saldare';

  @override
  String get btListStatusUnavailable => 'Stato non disponibile';

  @override
  String get btUnableToLoadExpenses => 'Impossibile caricare le spese.';

  @override
  String get btListNoExpensesToDisplay => 'Nessuna spesa da mostrare.';

  @override
  String get btUntitledExpense => 'Spesa senza titolo';

  @override
  String btListTravelers(int value1) {
    String _temp0 = intl.Intl.pluralLogic(
      value1,
      locale: localeName,
      other: '$value1 partecipanti',
      one: '1 partecipante',
    );
    return '$_temp0';
  }

  @override
  String get btDetailsFood => 'Cibo e ristoranti';

  @override
  String get btStatusPaid => 'Pagata';

  @override
  String get btDetailsUnavailable => 'Non disponibile';

  @override
  String get btDetailsNoAmountsRecorded => 'Nessun importo registrato.';

  @override
  String get btDetailsNameUnavailable => 'Nome non disponibile';

  @override
  String get btDetailsLoading => 'Caricamento...';

  @override
  String get btDetailsExpenseDetails => 'Dettaglio spesa';

  @override
  String btDetailsAdjustRate(Object originalCurrency, Object target) {
    return 'Rettifica cambio $originalCurrency/$target';
  }

  @override
  String get btDetailsAccount => 'Conto';

  @override
  String get btDetailsNotes => 'Note';

  @override
  String get btDetailsManageExpense => 'Gestisci spesa';

  @override
  String get btRefundsOperationRecorded => 'Operazione registrata.';

  @override
  String get btRefundsReportReimbursement => 'Segnala un rimborso';

  @override
  String btRefundsReimbursementTo(Object creditorName) {
    return 'Rimborso verso $creditorName';
  }

  @override
  String get btRefundsMaximumReimbursable => 'Massimo rimborsabile';

  @override
  String btRefundsRecordHowYouReimbursed(Object currency) {
    return 'Indica come hai rimborsato in $currency. Il destinatario dovrà confermare.';
  }

  @override
  String get btRefundsDeclaredTotal => 'Totale dichiarato';

  @override
  String get btRefundsAddValidMethodsThe => 'Aggiungi metodi validi. Il totale deve essere positivo e non superare il massimo.';

  @override
  String get btRefundsSubmitRequest => 'Invia richiesta';

  @override
  String get btRefundsReimbursementMethodNotRecorded => 'Metodo di rimborso non registrato';

  @override
  String get btRefundsDetailsUnavailable => 'Dettagli non disponibili';

  @override
  String get btRefundsDeclaredMethods => 'Metodi dichiarati';

  @override
  String get btRefundsDebtsBetweenTravelersBecome => 'I debiti tra viaggiatori saranno definitivi solo quando la spesa risulterà pagata al fornitore.';

  @override
  String get btRefundsUnableToLoadTraveler => 'Impossibile caricare i nomi dei viaggiatori.';

  @override
  String get btRefundsUnableToLoadReimbursements => 'Impossibile caricare i rimborsi.';

  @override
  String get btRefundsDebtsAndReimbursements => 'Debiti e rimborsi';

  @override
  String get btRefundsWhoOwesMoneyCan => 'Chi deve restituire denaro può segnalare un rimborso. Chi deve riceverlo deve confermarlo.';

  @override
  String get btRefundsRequestsWaitingForYour => 'Richieste in attesa della tua conferma';

  @override
  String get btRefundsRequested => 'Richiesto';

  @override
  String get btRefundsDecision => 'Decisione';

  @override
  String get btRefundsDecidedBy => 'Deciso da';

  @override
  String get btRefundsOutstanding => 'Da restituire';

  @override
  String get btRefundsConfirmed => 'Confermato';

  @override
  String get btRefundsPendingConfirmation => 'In attesa di conferma';

  @override
  String get btRefundsReportAReimbursement => 'Segnala un rimborso';

  @override
  String get btRefundsReimbursementHistory => 'Storico rimborsi';

  @override
  String get btRefundsRejected => 'Rifiutato';

  @override
  String get btRefundsPending => 'In attesa';

  @override
  String get btPersonalEn => 'it';

  @override
  String get btPersonalBudgetCurrency => 'Valuta del budget';

  @override
  String get btSearchCurrencies => 'Cerca una valuta';

  @override
  String get btNoCurrenciesFound => 'Nessuna valuta trovata';

  @override
  String get btPersonalFirestoreDeniedTheWrite => 'Firestore ha negato il salvataggio. Le regole B7 devono essere presenti nel progetto Firebase utilizzato.';

  @override
  String get btPersonalInvalidAmountOrCurrency => 'Importo o valuta non validi.';

  @override
  String btPersonalOperationFailed(Object error) {
    return 'Operazione non riuscita: $error';
  }

  @override
  String get btPersonalMyTravelBudget => 'Il mio budget';

  @override
  String get btPersonalOnlyYouCanSee => 'Solo tu puoi vedere questo budget. Superarlo non blocca nuove spese.';

  @override
  String get btPersonalPlannedAmount => 'Importo previsto';

  @override
  String get btCurrencyLabel => 'Valuta';

  @override
  String get btPersonalSave => 'Salva';

  @override
  String get btPersonalBudgetLoadError => 'Errore nel caricamento del budget.';

  @override
  String get btPersonalSetAnOptionalPersonal => 'Imposta un budget personale facoltativo, visibile soltanto a te.';

  @override
  String get btPersonalSetBudget => 'Imposta budget';

  @override
  String get btPersonalUnableToLoadPersonal => 'Impossibile caricare le spese personali.';

  @override
  String get btPersonalEditBudget => 'Modifica budget';

  @override
  String get btPersonalPlannedBudget => 'Budget previsto';

  @override
  String get btPersonalYourSharePaidAnd => 'La mia parte (pagata e da saldare)';

  @override
  String get btPersonalRemainingUnavailableAnAmount => 'Rimanente non determinabile: manca un importo o un tasso di cambio.';

  @override
  String get btPersonalOverBudget => 'Oltre il budget';

  @override
  String get btPersonalRemaining => 'Disponibile';

  @override
  String get btPersonalPlannedExpensesAreExcluded => 'Le spese previste sono escluse. Il superamento non blocca nuove spese.';

  @override
  String get btToolbarEn => 'it';

  @override
  String get btToolbarDisplayCurrency => 'Valuta di visualizzazione';

  @override
  String get btToolbarAllCategories => 'Tutte le categorie';

  @override
  String get btToolbarFiltersAndDisplay => 'Filtri e visualizzazione';

  @override
  String get btToolbarCustomizeHowYouView => 'Personalizza come consulti le spese.';

  @override
  String get btToolbarOriginalAmountsRemainUnchanged => 'Gli importi originali rimangono invariati.';

  @override
  String get btToolbarSortExpenses => 'Ordina le spese';

  @override
  String get btToolbarNewest => 'Più recenti';

  @override
  String get btToolbarOldest => 'Meno recenti';

  @override
  String get btToolbarAmountAscending => 'Importo crescente';

  @override
  String get btToolbarAmountDescending => 'Importo decrescente';

  @override
  String get btCategoryLabel => 'Categoria';

  @override
  String get btStatusLabel => 'Stato';

  @override
  String get btToolbarAllStatuses => 'Tutti gli stati';

  @override
  String get btToolbarPeriod => 'Periodo';

  @override
  String get btToolbarAnyTime => 'Sempre';

  @override
  String get btToolbarLast30Days => 'Ultimi 30 giorni';

  @override
  String get btToolbarLast90Days => 'Ultimi 90 giorni';

  @override
  String get btToolbarReset => 'Ripristina';

  @override
  String get btToolbarApply => 'Applica';

  @override
  String get btToolbarAmountsSortedWithinEach => 'Importi ordinati all’interno della stessa valuta originale.';

  @override
  String get btCreateEn => 'it';

  @override
  String get btCreateExpenseCurrency => 'Valuta della spesa';

  @override
  String get btCreateYou => 'Tu';

  @override
  String get btCreateTraveler => 'Viaggiatore';

  @override
  String get btCreatePaymentsExceedTotal => 'I pagamenti superano il totale.';

  @override
  String get btCreateSplitPreview => 'Riepilogo della ripartizione';

  @override
  String get btCreateRecordedBy => 'Registrata da';

  @override
  String get btCreateTotal => 'Totale';

  @override
  String get btCreateDeclaredPayments => 'Pagamenti dichiarati';

  @override
  String get btCreateRemaining => 'Da saldare';

  @override
  String get btCreateCompleteTheAmountParticipants => 'Completa importo, partecipanti e quote per visualizzare l’anteprima.';

  @override
  String get btCreateConfirmNewExpense => 'Conferma nuova spesa';

  @override
  String get btCreateType => 'Tipo';

  @override
  String get btCreateShared => 'Condivisa';

  @override
  String get btCreatePersonal => 'Personale';

  @override
  String get btCreateKindAll => 'Con tutti';

  @override
  String get btCreateKindSome => 'Con alcune persone';

  @override
  String get btCreateKindAdvance => 'Anticipata per altri';

  @override
  String get btCreateTotalToSplit => 'Totale da dividere';

  @override
  String get btCreatePerPerson => 'Per persona';

  @override
  String get btCreatePricePerPerson => 'Prezzo a persona';

  @override
  String get btCreateAllTravelers => 'Tutti';

  @override
  String get btCreateLinkOptional => 'Link (facoltativo)';

  @override
  String get btCreateLinkInvalid => 'Il link deve iniziare con http:// o https://.';

  @override
  String get btDetailsSourceLinks => 'Origine e link';

  @override
  String get btGoToStay => 'Vai all\'alloggio';

  @override
  String get btGoToTransport => 'Vai al trasporto';

  @override
  String get btGoToReservation => 'Vai alla prenotazione';

  @override
  String get btGoToRestaurant => 'Vai al ristorante';

  @override
  String get btGoToShopping => 'Vai allo shopping';

  @override
  String get btCreatePaymentsRecordedInThis => 'I pagamenti registrati in questa versione devono essere stati effettuati da te.';

  @override
  String get btCreateBackToEditing => 'Torna a modificare';

  @override
  String get btCreateConfirmAndSave => 'Conferma e salva';

  @override
  String get btCreateNewExpense => 'Nuova spesa';

  @override
  String get btCreateEssentialDetails => 'Informazioni essenziali';

  @override
  String get btCreateAmountsAndTravelers => 'Importi e partecipanti';

  @override
  String get btCreate1Details => '1. Dettagli';

  @override
  String get btCreate2Amounts => '2. Importi';

  @override
  String get btCreateEnterAnExpenseName => 'Inserisci il nome della spesa.';

  @override
  String get btCreateExpenseType => 'Tipo di spesa';

  @override
  String get btCreateChooseWhoCanSee => 'Scegli chi potrà vedere questa spesa.';

  @override
  String get btCreateExpenseDetails => 'Informazioni della spesa';

  @override
  String get btCreateExpenseName => 'Nome della spesa';

  @override
  String get btCreateEGKyotoHotel => 'Es. Hotel a Kyoto';

  @override
  String get btCreateExpenseDate => 'Data della spesa';

  @override
  String get btCreateNotesOptional => 'Note (facoltative)';

  @override
  String get btCreateExpenseAmount => 'Importo della spesa';

  @override
  String get btCreateTotalAmount => 'Importo totale';

  @override
  String get btCreateExpenseStatus => 'Stato della spesa';

  @override
  String get btCreateSplitBetweenTravelers => 'Dividi tra i viaggiatori';

  @override
  String get btCreateEqualShares => 'Quote uguali';

  @override
  String get btCreateCustomShares => 'Personalizzate';

  @override
  String btCreateShare(Object value1) {
    return 'Quota di $value1';
  }

  @override
  String get btCreateHowWasItPaid => 'Come è stata pagata?';

  @override
  String get btCreateRecordOnlyPaymentsYou => 'Registra solo pagamenti effettuati da te.';

  @override
  String get btCreateSummary => 'Riepilogo';

  @override
  String get btCreateBack => 'Indietro';

  @override
  String get btCreateContinue => 'Continua';

  @override
  String get btCreateSaveExpense => 'Salva spesa';

  @override
  String get btPageRefresh => 'Aggiorna';

  @override
  String get btPageFilters => 'Filtri';

  @override
  String get btPageUnableToLoadTrip => 'Impossibile caricare il viaggio.';

  @override
  String get btPageTripExpenseList => 'Le spese del viaggio';

  @override
  String get btPageShared => 'Condivise';

  @override
  String get btPagePersonal => 'Personali';

  @override
  String get btPaidMarkAsPaid => 'Segna come pagato';

  @override
  String btPaidIntro(String name) {
    return '$name ti ha pagato, anche fuori dall\'app.';
  }

  @override
  String btPaidRemaining(String amount) {
    return 'Residuo da saldare: $amount';
  }

  @override
  String btPaidAmount(String currency) {
    return 'Importo ricevuto ($currency)';
  }

  @override
  String get btPaidAmountInvalid => 'Inserisci un importo maggiore di zero e non superiore al residuo.';

  @override
  String get btPaidDate => 'Data del pagamento';

  @override
  String get btPaidMethod => 'Metodo (facoltativo)';

  @override
  String get btPaidMethodNone => 'Non indicato';

  @override
  String get btPaidMethodOther => 'Quale metodo?';

  @override
  String get btPaidNote => 'Nota (facoltativa)';

  @override
  String get btPaidSave => 'Registra pagamento';

  @override
  String get btPaidPendingTitle => 'C\'è una richiesta in attesa';

  @override
  String btPaidPendingBody(String name, String amount) {
    return '$name ha già segnalato un rimborso di $amount. Vuoi confermare quella richiesta?';
  }

  @override
  String get btPaidConfirmPending => 'Conferma la richiesta';

  @override
  String get btPaidRecordAnother => 'Registra un altro pagamento';

  @override
  String btPaidRecordedBy(String name) {
    return 'Registrato da $name';
  }

  @override
  String btPaidOn(String date) {
    return 'Pagato il $date';
  }

  @override
  String btPaidNoteText(String note) {
    return 'Nota: $note';
  }

  @override
  String get btPaidVoided => 'Annullato';

  @override
  String btPaidVoidedBy(String name) {
    return 'Annullato da $name';
  }

  @override
  String get btPaidVoidAction => 'Annulla pagamento';

  @override
  String get btPaidVoidTitle => 'Annullare il pagamento registrato?';

  @override
  String get btPaidVoidBody => 'Il pagamento resta nello storico come annullato e non conta più nel residuo.';

  @override
  String get btPaidVoidReason => 'Motivo (almeno 3 caratteri)';

  @override
  String get btPaidAmountTooHigh => 'L\'importo supera il residuo: qualcuno ha appena registrato un altro pagamento.';

  @override
  String get btPaidRequestExceeds => 'Questa richiesta supera il residuo dopo i pagamenti registrati: rifiutala e chiedi al viaggiatore una nuova richiesta.';

  @override
  String get btPaidDebtClosed => 'Il debito è stato chiuso: il pagamento non si può più annullare.';

  @override
  String btHistPaymentDeclared(String actor, String other) {
    return '$actor ha registrato un pagamento di $other';
  }

  @override
  String btHistPaymentVoided(String actor, String other) {
    return '$actor ha annullato il pagamento registrato di $other';
  }

  @override
  String get commonLinkInvalid => 'Il link non è valido.';

  @override
  String get commonLinkOpenFailed => 'Impossibile aprire il link. Puoi copiarlo e aprirlo nel browser.';

  @override
  String get commonUsefulLinks => 'Link utili';

  @override
  String commonLinkNumber(int number) {
    return 'Link $number';
  }

  @override
  String get commonLinkRemove => 'Rimuovi link';

  @override
  String get commonLinkAdd => 'Aggiungi un link';

  @override
  String get tripMoreConvert => 'Converti';

  @override
  String get tripMoreConvertSubtitle => 'Valute, unità, taglie e mancia';

  @override
  String get tripMoreWeather => 'Meteo';

  @override
  String get tripMoreWeatherSubtitle => 'Previsioni, clima, aria e cosa mettere';

  @override
  String get convertTitle => 'Converti';

  @override
  String get convertCurrencies => 'Valute';

  @override
  String get convertAmount => 'Importo';

  @override
  String get convertFrom => 'Da';

  @override
  String get convertTo => 'A';

  @override
  String get convertSwap => 'Inverti';

  @override
  String get convertUnavailable => 'Cambio non disponibile ora';

  @override
  String convertRateSource(String source, String date) {
    return 'Cambio $source del $date (lo stesso del budget)';
  }

  @override
  String convertRateEcb(Object date) {
    return 'Cambio della Banca centrale europea del $date (lo stesso del budget)';
  }

  @override
  String get convertUnits => 'Unità di misura';

  @override
  String get convertValue => 'Valore';

  @override
  String get convertShoeSizes => 'Taglie delle scarpe';

  @override
  String get convertUsMen => 'US uomo';

  @override
  String get convertUsWomen => 'US donna';

  @override
  String get convertSizesNote => 'Tabella indicativa: le taglie cambiano tra le marche, prova sempre.';

  @override
  String get convertTip => 'Mancia';

  @override
  String get convertTipBill => 'Conto';

  @override
  String get convertTipPeople => 'Persone';

  @override
  String convertTipResult(String tip, String total, String each) {
    return 'Mancia $tip · totale $total · $each a testa';
  }

  @override
  String get convertSubtitle => 'Valute del viaggio';

  @override
  String get convertQuick => 'Al volo';

  @override
  String get zoneSource => 'Dati delle città: Open-Meteo.com (CC BY 4.0)';

  @override
  String get weatherTitle => 'Meteo';

  @override
  String get weatherForecast => 'Previsioni';

  @override
  String weatherForecastNote(String place) {
    return 'Previsioni per 16 giorni a $place. I giorni del viaggio hanno la scritta «Viaggio».';
  }

  @override
  String get weatherTripFar => 'Il viaggio è oltre i 16 giorni di previsione: intanto vedi il meteo di questi giorni a destinazione e il clima tipico del periodo.';

  @override
  String get weatherTripDay => 'Viaggio';

  @override
  String weatherHours(String day) {
    return 'Ora per ora · $day';
  }

  @override
  String weatherRainChance(String value) {
    return '$value% pioggia';
  }

  @override
  String weatherSun(String sunrise, String sunset) {
    return 'Alba $sunrise · tramonto $sunset';
  }

  @override
  String weatherWindUv(String wind, String uv) {
    return 'Vento fino a $wind km/h · UV $uv';
  }

  @override
  String get weatherClimate => 'Clima tipico del periodo';

  @override
  String weatherClimateBody(String years, String max, String min, String precip, String rainy) {
    return 'Media degli stessi giorni negli anni $years: massime $max°, minime $min°, $precip mm di pioggia al giorno, giorni di pioggia $rainy%.';
  }

  @override
  String get weatherClimateNone => 'Clima tipico non disponibile ora.';

  @override
  String get weatherAir => 'Aria e pollini';

  @override
  String weatherAirIndex(String level, String value) {
    return 'Qualità dell\'aria: $level (indice europeo $value)';
  }

  @override
  String get weatherAirNone => 'Qualità dell\'aria non disponibile per questo giorno.';

  @override
  String get weatherPollenNone => 'Pollini: nessun dato (solo in Europa e nella stagione dei pollini).';

  @override
  String weatherPollenLine(String kind, String level) {
    return '$kind: $level';
  }

  @override
  String get weatherWear => 'Cosa mettere';

  @override
  String get weatherWearNote => 'Consigli con regole fisse da temperatura, pioggia, neve, vento e raggi UV.';

  @override
  String get weatherUnavailable => 'Meteo non disponibile ora. Riprova più tardi.';

  @override
  String get weatherNoDestination => 'Il viaggio non ha una destinazione sulla mappa: aggiungila nelle impostazioni del viaggio.';

  @override
  String weatherForCity(String city) {
    return 'Previsioni per $city';
  }

  @override
  String get weatherRetry => 'Riprova';

  @override
  String get weatherStale => 'Il servizio meteo non risponde: vedi i dati dell\'ultimo aggiornamento.';

  @override
  String weatherUpdated(String date, String time) {
    return 'Aggiornato il $date alle $time';
  }

  @override
  String get weatherOpen3b => 'Apri su 3B Meteo';

  @override
  String get weatherSource => 'Dati meteo: Open-Meteo.com (CC BY 4.0), riassunti per giorno.';

  @override
  String get weatherSkyClear => 'Sereno';

  @override
  String get weatherSkyPartly => 'Poco nuvoloso';

  @override
  String get weatherSkyCloudy => 'Nuvoloso';

  @override
  String get weatherSkyFog => 'Nebbia';

  @override
  String get weatherSkyDrizzle => 'Pioviggine';

  @override
  String get weatherSkyRain => 'Pioggia';

  @override
  String get weatherSkySnow => 'Neve';

  @override
  String get weatherSkyStorm => 'Temporale';

  @override
  String get weatherWearLight => 'Vestiti leggeri e traspiranti';

  @override
  String get weatherWearSunHat => 'Cappello e crema solare';

  @override
  String get weatherWearTshirt => 'Maglietta';

  @override
  String get weatherWearLightLayer => 'Uno strato leggero per la sera';

  @override
  String get weatherWearSweater => 'Felpa o giacca leggera';

  @override
  String get weatherWearWarmCoat => 'Giacca pesante';

  @override
  String get weatherWearHeavyCoat => 'Cappotto invernale';

  @override
  String get weatherWearHatGloves => 'Berretto, sciarpa e guanti';

  @override
  String get weatherWearUmbrella => 'Ombrello o impermeabile';

  @override
  String get weatherWearBoots => 'Scarpe impermeabili';

  @override
  String get weatherWearWindproof => 'Giacca antivento';

  @override
  String get weatherWearSunscreen => 'Crema solare';

  @override
  String get weatherAirGood => 'buona';

  @override
  String get weatherAirFair => 'discreta';

  @override
  String get weatherAirModerate => 'moderata';

  @override
  String get weatherAirPoor => 'scarsa';

  @override
  String get weatherAirVeryPoor => 'molto scarsa';

  @override
  String get weatherPollenLow => 'basso';

  @override
  String get weatherPollenMedium => 'medio';

  @override
  String get weatherPollenHigh => 'alto';

  @override
  String get weatherPollenAlder => 'Ontano';

  @override
  String get weatherPollenBirch => 'Betulla';

  @override
  String get weatherPollenGrass => 'Graminacee';

  @override
  String get weatherPollenMugwort => 'Artemisia';

  @override
  String get weatherPollenOlive => 'Olivo';

  @override
  String get weatherPollenRagweed => 'Ambrosia';

  @override
  String get countryInfoTitle => 'Info paese';

  @override
  String get countryInfoVerify => 'Verifica sempre su fonti ufficiali prima di partire: questi dati vengono da fonti aperte e possono essere incompleti o non aggiornati.';

  @override
  String get countryInfoCountry => 'Paese';

  @override
  String get countryInfoPick => 'Scegli un paese per vedere le sue informazioni.';

  @override
  String get countryInfoPractical => 'Informazioni pratiche';

  @override
  String get countryInfoCallingCode => 'Prefisso telefonico';

  @override
  String get countryInfoEmergency => 'Numeri di emergenza';

  @override
  String get countryInfoUsePolice => 'polizia';

  @override
  String get countryInfoUseFire => 'vigili del fuoco';

  @override
  String get countryInfoUseAmbulance => 'ambulanza';

  @override
  String get countryInfoUseGeneral => 'numero unico di emergenza';

  @override
  String get countryInfoUseCoastGuard => 'guardia costiera';

  @override
  String get countryInfoUseDeaf => 'per persone sorde';

  @override
  String get countryInfoPlugs => 'Prese elettriche';

  @override
  String countryInfoPlugType(String letters) {
    return 'Tipo $letters';
  }

  @override
  String get countryInfoVoltage => 'Tensione';

  @override
  String get countryInfoDriving => 'Lato di guida';

  @override
  String get countryInfoDrivingLeft => 'Si guida a sinistra';

  @override
  String get countryInfoDrivingRight => 'Si guida a destra';

  @override
  String get countryInfoTimeZones => 'Fusi orari';

  @override
  String countryInfoSource(String source, String licence, String date) {
    return 'Fonte: $source ($licence) · dati del $date';
  }

  @override
  String get countryInfoOfficial => 'Schede ufficiali';

  @override
  String get countryInfoOfficialBody => 'Acqua potabile, salute, documenti, visti e requisiti d\'ingresso: non abbiamo una fonte aperta affidabile, quindi non li mostriamo. Leggili nella scheda ufficiale.';

  @override
  String get countryInfoViaggiareSicuri => 'Viaggiare Sicuri (Farnesina)';

  @override
  String get countryInfoConsulate => 'Trova il consolato (Farnesina)';

  @override
  String get countryInfoWikidata => 'Scheda su Wikidata';

  @override
  String countryInfoSubtitle(String name) {
    return '$name · cose utili da sapere';
  }

  @override
  String get countryInfoBefore => 'Prima di partire';

  @override
  String get countryInfoOnSite => 'Sul posto';

  @override
  String get countryInfoHelp => 'Se serve aiuto';

  @override
  String get tripMoreCountryInfo => 'Info paese';

  @override
  String get tripMoreCountryInfoSubtitle => 'Emergenze, prese, guida, fusi e schede ufficiali';

  @override
  String get tripMoreSearchSubtitle => 'Trova un elemento in tutte le sezioni del viaggio';

  @override
  String get tripSideBarSearch => 'Cerca nel viaggio';

  @override
  String get tripSideBarSearchKey => 'Ctrl K';

  @override
  String get searchTitle => 'Cerca';

  @override
  String get searchSubtitle => 'In tutto il viaggio';

  @override
  String get searchHint => 'Cerca in alloggi, trasporti, note…';

  @override
  String get searchStart => 'Scrivi una o più parole: cerco nei nomi, nei testi, nelle note, negli indirizzi e nei codici di prenotazione delle sezioni del viaggio. Le note e le checklist private degli altri non compaiono mai.';

  @override
  String get searchRecent => 'Ricerche recenti';

  @override
  String get searchClearRecent => 'Cancella';

  @override
  String searchEmpty(String query) {
    return 'Nessun risultato per «$query».';
  }

  @override
  String searchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risultati',
      one: '1 risultato',
    );
    return '$_temp0';
  }

  @override
  String get searchMore => 'Mostra altri';

  @override
  String get searchRefresh => 'Aggiorna';

  @override
  String get searchError => 'Ricerca non disponibile ora.';

  @override
  String get searchRetry => 'Riprova';

  @override
  String searchSectionCount(String section, int count) {
    return '$section ($count)';
  }

  @override
  String get tripSectionFocusHidden => 'L\'elemento cercato è nascosto dai filtri attivi: cambia i filtri per vederlo.';

  @override
  String get tripMoreExport => 'Esporta';

  @override
  String get tripMoreExportSubtitle => 'Calendario .ics e PDF del viaggio';

  @override
  String get tripMoreCalendar => 'Aggiungi al calendario';

  @override
  String get tripMoreCalendarSubtitle => 'Alloggi, trasporti e prenotazioni nel tuo calendario';

  @override
  String get exportTitle => 'Esporta';

  @override
  String get exportIcs => 'Calendario (.ics)';

  @override
  String get exportIcsBody => 'Scarica un file da aprire con Google Calendar, Apple Calendario o Outlook. Gli orari usano il fuso della città quando lo hai scelto, altrimenti l\'ora locale; gli alloggi occupano le giornate dal check-in al check-out; gli elementi annullati non ci sono.';

  @override
  String get exportIcsPick => 'Cosa mettere nel calendario';

  @override
  String get exportIcsDownload => 'Scarica calendario';

  @override
  String exportIcsDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventi nel calendario',
      one: '1 evento nel calendario',
    );
    return '$_temp0';
  }

  @override
  String get exportIcsEmpty => 'Nessun elemento con una data nelle categorie scelte.';

  @override
  String get exportIcsFailed => 'Download non riuscito: riprova dal browser.';

  @override
  String get calendarIntro => 'Scarica il file del calendario e aprilo con Google Calendar, Apple, Outlook o un altro calendario. Il file non si aggiorna da solo: se il viaggio cambia, scaricalo di nuovo.';

  @override
  String get calendarCheckInOut => 'Check-in e check-out';

  @override
  String calendarEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count eventi',
      one: '1 evento',
      zero: 'nessun evento',
    );
    return '$_temp0';
  }

  @override
  String get calendarDownload => 'Scarica il calendario (.ics)';

  @override
  String get calendarOnlyYou => 'Il file lo scarichi solo tu: non crea link condivisi.';

  @override
  String exportIcsCode(String code) {
    return 'Codice di prenotazione: $code';
  }

  @override
  String exportIcsCheckIn(String time) {
    return 'Check-in $time';
  }

  @override
  String exportIcsCheckOut(String time) {
    return 'Check-out $time';
  }

  @override
  String get tripMoreStats => 'Statistiche';

  @override
  String get tripMoreStatsSubtitle => 'Notti, luoghi, spese, trasporti e ristoranti';

  @override
  String get statsTitle => 'Statistiche';

  @override
  String get statsNights => 'Notti';

  @override
  String get statsCities => 'Città';

  @override
  String get statsSpent => 'Spese condivise';

  @override
  String get statsPlannedTitle => 'Previsto e speso';

  @override
  String get statsPlannedStays => 'Alloggi';

  @override
  String get statsPlannedTransports => 'Trasporti';

  @override
  String get statsPlannedBookings => 'Prenotazioni';

  @override
  String get statsPlannedRestaurants => 'Ristoranti';

  @override
  String statsPlannedLine(String planned, String spent, String diff) {
    return 'Previsto $planned · Speso $spent · Differenza $diff';
  }

  @override
  String get statsPlannedPartial => 'Parziale: alcuni importi non hanno un tasso di cambio.';

  @override
  String get statsPlannedNote => 'Previsto: costo previsto degli elementi. Speso: totale delle spese collegate. Elementi annullati esclusi.';

  @override
  String get budgetTrendByDay => 'Per giorno';

  @override
  String budgetTrendPeak(String amount, String period) {
    return 'Il più alto: $amount ($period)';
  }

  @override
  String get budgetTrendByMonth => 'Per mese';

  @override
  String get statsByCategory => 'Spese per categoria';

  @override
  String get statsByPerson => 'Spese per persona';

  @override
  String get statsExpensesNote => 'Spese condivise in cui partecipi, nella valuta del viaggio, con gli stessi cambi e gli stessi totali del cruscotto delle spese; le spese annullate non contano.';

  @override
  String statsPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spese senza cambio non sono nei totali.',
      one: '1 spesa senza cambio non è nei totali.',
    );
    return '$_temp0';
  }

  @override
  String get statsNoExpenses => 'Nessuna spesa condivisa.';

  @override
  String get statsExpensesUnavailable => 'Spese non disponibili ora: riapri la pagina più tardi.';

  @override
  String get statsPlaces => 'Paesi e città';

  @override
  String get statsPlacesNote => 'Dagli alloggi del viaggio.';

  @override
  String get statsNone => 'Nessuno';

  @override
  String get statsTransports => 'Trasporti per tipo';

  @override
  String get statsFoodAndPlaces => 'Ristoranti e luoghi';

  @override
  String statsTried(int tried, int total) {
    return 'Ristoranti provati: $tried su $total';
  }

  @override
  String statsRating(String value) {
    return 'Voto medio: $value stelle';
  }

  @override
  String statsVisited(int visited, int total) {
    return 'Luoghi visitati: $visited su $total';
  }

  @override
  String get statsError => 'Statistiche non disponibili ora.';

  @override
  String get statsRetry => 'Riprova';

  @override
  String get statsDays => 'Giorni';

  @override
  String get statsVisitedPlaces => 'Luoghi visitati';

  @override
  String get statsKm => 'tra le tappe';

  @override
  String get statsKmPerDay => 'Distanza tra le tappe per giorno';

  @override
  String get statsKmNote => 'In linea d\'aria tra le tappe dell\'Itinerario: è una stima.';

  @override
  String get statsInShort => 'In breve';

  @override
  String get statsSeeExpenses => 'Vedi Spese';

  @override
  String get exportPdf => 'PDF del viaggio';

  @override
  String get exportPdfBody => 'Un riepilogo da stampare o salvare come PDF: alloggi, trasporti, prenotazioni e ristoranti prenotati in ordine di data, con i link della cartella del viaggio e degli album dei ricordi. Si apre in una nuova scheda: scegli «Salva come PDF» nella stampa.';

  @override
  String get exportPdfButton => 'Apri il PDF';

  @override
  String get exportPdfBlocked => 'Il browser ha bloccato la nuova scheda: consenti i pop-up per questo sito e riprova.';

  @override
  String get exportPdfName => 'Nome';

  @override
  String get exportPdfWhen => 'Quando';

  @override
  String get exportPdfPlace => 'Luogo';

  @override
  String get exportPdfCode => 'Codice';

  @override
  String get exportPdfCost => 'Costo';

  @override
  String exportPdfPlanned(String amount) {
    return 'Previsto $amount';
  }

  @override
  String exportPdfSpent(String amount) {
    return 'Spesa $amount';
  }

  @override
  String get exportPdfTotal => 'Totale';

  @override
  String get exportPdfRoute => 'Tratta';

  @override
  String get exportPdfDeparture => 'Partenza';

  @override
  String get exportPdfArrival => 'Arrivo';

  @override
  String get exportPdfFolder => 'Cartella del viaggio';

  @override
  String exportPdfGenerated(String date) {
    return 'Creato il $date con Amaterasu Trip';
  }

  @override
  String get exportSubtitle => 'Scegli cosa mettere nel report';

  @override
  String get exportPackAll => 'Tutto il viaggio';

  @override
  String get exportPackExpenses => 'Solo spese';

  @override
  String get exportPackDeparture => 'Per la partenza';

  @override
  String get exportPartStays => 'Indirizzi, date, check-in';

  @override
  String get exportPartTransports => 'Tratte e orari';

  @override
  String get exportPartReservations => 'Attività e biglietti';

  @override
  String get exportPartRestaurants => 'Prenotati, in ordine di data';

  @override
  String get exportPartMemories => 'Cartella del viaggio e album';

  @override
  String get exportPartExpenses => 'Totali, categorie, chi deve a chi';

  @override
  String get exportCodes => 'Codici di prenotazione';

  @override
  String get exportCodesNote => 'Spenti di serie: il PDF si può inoltrare.';

  @override
  String exportPdfContains(String list) {
    return 'Contiene: $list';
  }

  @override
  String exportPdfDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get tripMoreAudit => 'Audit Trail';

  @override
  String get tripMoreAuditSubtitle => 'Chi ha cambiato cosa e quando';

  @override
  String get auditTitle => 'Audit Trail';

  @override
  String get auditIntro => 'Registro delle modifiche alle sezioni del viaggio: chi, cosa e quando, con il valore prima e dopo. Lo scrive solo il server e nessuno può modificarlo o cancellarlo. Note e checklist private non ci sono mai.';

  @override
  String get auditEmpty => 'Nessuna modifica registrata con questi filtri.';

  @override
  String get auditExpensesFiltersNote => 'Persona, azione e periodo non valgono per le spese: qui c\'è tutto lo Storico del budget che puoi vedere.';

  @override
  String get auditMore => 'Mostra altre';

  @override
  String get auditError => 'Registro non disponibile ora.';

  @override
  String get auditRetry => 'Riprova';

  @override
  String auditCreate(String name) {
    return '$name ha creato';
  }

  @override
  String auditUpdate(String name) {
    return '$name ha modificato';
  }

  @override
  String auditDelete(String name) {
    return '$name ha eliminato';
  }

  @override
  String get auditFilterSection => 'Sezione';

  @override
  String get auditFilterPerson => 'Persona';

  @override
  String get auditFilterAction => 'Azione';

  @override
  String get auditFilterPeriod => 'Periodo';

  @override
  String get auditAll => 'Tutte';

  @override
  String get auditActionCreate => 'Creazione';

  @override
  String get auditActionUpdate => 'Modifica';

  @override
  String get auditActionDelete => 'Eliminazione';

  @override
  String get auditLast7 => 'Ultimi 7 giorni';

  @override
  String get auditLast30 => 'Ultimi 30 giorni';

  @override
  String get auditDeletedUser => 'Utente eliminato';

  @override
  String get auditFormerTraveler => 'Ex viaggiatore';

  @override
  String get auditUnknownPerson => 'Sconosciuto';

  @override
  String get auditEmptyValue => '(vuoto)';

  @override
  String get auditUntitled => '(senza nome)';

  @override
  String get auditFieldName => 'Nome';

  @override
  String get auditFieldTitle => 'Titolo';

  @override
  String get auditFieldText => 'Testo';

  @override
  String get auditFieldStatus => 'Stato';

  @override
  String get auditFieldDate => 'Data';

  @override
  String get auditFieldTime => 'Ora';

  @override
  String get auditFieldNotes => 'Note';

  @override
  String get auditFieldExpense => 'Spesa collegata';

  @override
  String get auditFieldItems => 'Voci';

  @override
  String get auditFieldVotes => 'Voti';

  @override
  String get auditFieldBookingCode => 'Codice di prenotazione';

  @override
  String get auditFieldDeparture => 'Partenza';

  @override
  String get auditFieldArrival => 'Arrivo';

  @override
  String get auditFieldCost => 'Costo previsto';

  @override
  String get auditSubtitle => 'Chi ha fatto cosa nel viaggio';

  @override
  String get auditViewAll => 'Tutto';

  @override
  String get auditViewExpenses => 'Spese';

  @override
  String get auditToday => 'Oggi';

  @override
  String get auditYesterday => 'Ieri';

  @override
  String authGoogleErrorCode(String code) {
    return 'Errore Google: $code';
  }

  @override
  String get authGoogleFailed => 'Impossibile accedere con Google.';

  @override
  String get accountLogoutFailed => 'Logout non riuscito. Riprova.';

  @override
  String get driveBrowserLoadError => 'Impossibile caricare le cartelle di Google Drive.';

  @override
  String get driveBrowserNewFolder => 'Nuova cartella';

  @override
  String get driveBrowserFolderName => 'Nome cartella';

  @override
  String get driveBrowserCancel => 'Annulla';

  @override
  String get driveBrowserCreate => 'Crea';

  @override
  String get driveBrowserCreateError => 'Impossibile creare la cartella.';

  @override
  String get driveBrowserTripFolderError => 'Impossibile creare la cartella del viaggio.';

  @override
  String get driveBrowserTitle => 'Scegli dove salvare';

  @override
  String get driveBrowserEmpty => 'Questa cartella è vuota';

  @override
  String get driveBrowserEmptyHint => 'Puoi creare qui la cartella del viaggio oppure aggiungere una nuova cartella.';

  @override
  String get driveBrowserTripFolder => 'Cartella del viaggio';

  @override
  String get driveBrowserCreating => 'Creazione in corso...';

  @override
  String get driveBrowserCreateHere => 'Crea la cartella qui';

  @override
  String get itineraryViewTimeline => 'Linea del tempo';

  @override
  String get itineraryViewDay => 'Giorno per giorno';

  @override
  String get itineraryViewMap => 'Mappa';

  @override
  String itineraryDayTitle(int number, String date) {
    return 'Giorno $number · $date';
  }

  @override
  String get itineraryNoZone => 'Senza zona';

  @override
  String get itineraryFreeDay => 'Giornata libera';

  @override
  String get itineraryFreeItem => 'Voce libera';

  @override
  String itineraryActual(String text) {
    return 'Fatto invece: $text';
  }

  @override
  String itineraryOverlap(String first, String second) {
    return '«$first» e «$second» si sovrappongono.';
  }

  @override
  String itineraryEmptyDays(String days) {
    return 'Giorni senza voci: $days.';
  }

  @override
  String itineraryEmptyDaysShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni senza voci',
      one: '1 giorno senza voci',
    );
    return '$_temp0';
  }

  @override
  String itineraryLeg(String distance, String name) {
    return '$distance in linea d\'aria fino a «$name»';
  }

  @override
  String get itineraryWalk => 'Apri a piedi su Google Maps';

  @override
  String itineraryWalkMinutes(int minutes, String distance) {
    return '~$minutes min a piedi · $distance';
  }

  @override
  String itineraryTight(int gap, int walk, String distance) {
    return 'Tempo stretto: $gap min tra le tappe, a piedi ne servono $walk ($distance)';
  }

  @override
  String itinerarySleepAt(String name) {
    return 'Dormi a: $name';
  }

  @override
  String get itineraryTabDays => 'Giorni';

  @override
  String get itineraryTabLine => 'Linea';

  @override
  String get itineraryTabMap => 'Mappa';

  @override
  String itinerarySubDays(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$name · $_temp0';
  }

  @override
  String get itinerarySubLine => 'Tutto il viaggio a colpo d\'occhio';

  @override
  String get itinerarySubMap => 'Mappa · per giorno e per zona';

  @override
  String itineraryLineNights(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti',
      one: '1 notte',
    );
    return '$name · $_temp0';
  }

  @override
  String get itineraryLineHint => 'Scegli un giorno per aprirlo.';

  @override
  String get itineraryBackToMap => 'Torna alla mappa';

  @override
  String get itineraryLineNoStay => 'Senza alloggio';

  @override
  String itineraryLineInTransit(String name) {
    return 'In viaggio · $name';
  }

  @override
  String get itineraryMapAll => 'Tutti';

  @override
  String itineraryMapDaySummary(int count, String distance) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tappe',
      one: '1 tappa',
    );
    return '$_temp0 · $distance';
  }

  @override
  String get itineraryMapsFailed => 'Impossibile aprire Google Maps.';

  @override
  String get itineraryAdd => 'Aggiungi voce';

  @override
  String get itineraryAddFree => 'Voce libera';

  @override
  String get itineraryAddFreeDay => 'Giornata libera';

  @override
  String get itineraryAddExisting => 'Da una sezione';

  @override
  String get itineraryBlockWhat => 'Cosa';

  @override
  String get itineraryBlockWhen => 'Quando';

  @override
  String get itineraryBlockWhere => 'Dove';

  @override
  String get itineraryBlockActual => 'Previsto / fatto';

  @override
  String get itineraryFieldTitle => 'Titolo';

  @override
  String get itineraryFieldTime => 'Ora (HH:MM, facoltativa)';

  @override
  String get itineraryFieldZone => 'Zona';

  @override
  String get itineraryFieldNote => 'Nota';

  @override
  String get itineraryFieldActual => 'Fatto invece (se è andata diversamente)';

  @override
  String get itinerarySave => 'Salva';

  @override
  String get itineraryCancel => 'Annulla';

  @override
  String get itineraryDelete => 'Elimina';

  @override
  String get itineraryDeleteTitle => 'Eliminare la voce?';

  @override
  String itineraryDeleteBody(String name) {
    return '«$name» esce dall\'itinerario; l\'elemento della sezione resta.';
  }

  @override
  String get itineraryDeleteLegsBody => 'Escono dall\'itinerario tutte le parti di questo trasporto (partenza, scali e arrivo); il trasporto resta nella sua sezione.';

  @override
  String itineraryPartDeparture(String place) {
    return 'Partenza da $place';
  }

  @override
  String itineraryPartStop(String place) {
    return 'Scalo a $place';
  }

  @override
  String itineraryPartArrival(String place) {
    return 'Arrivo a $place';
  }

  @override
  String itineraryPartCheckIn(String place) {
    return 'Check-in $place';
  }

  @override
  String itineraryPartCheckOut(String place) {
    return 'Check-out $place';
  }

  @override
  String itineraryUntil(String day) {
    return 'fino al $day';
  }

  @override
  String get itineraryDatesFromElement => 'Giorno e ora vengono dall\'elemento collegato: si cambiano nella sua sezione e qui si aggiornano da soli.';

  @override
  String get itineraryMoveUp => 'Sposta su';

  @override
  String get itineraryMoveDown => 'Sposta giù';

  @override
  String get itineraryAddNew => 'Nuovo (apri l\'editor della sezione)';

  @override
  String get itineraryAddThis => 'Aggiungi all\'itinerario';

  @override
  String get itineraryActualLink => 'Collega un elemento';

  @override
  String get itineraryActualLinked => 'Elemento collegato';

  @override
  String get itineraryAdded => 'Aggiunto all\'itinerario.';

  @override
  String get itineraryOpen => 'Apri';

  @override
  String get itineraryReorder => 'Riordina';

  @override
  String get itineraryReorderDone => 'Fine';

  @override
  String get itineraryReorderHint => 'Trascina le voci senza ora. Per spostare una voce con ora cambia la sua ora.';

  @override
  String get itineraryReorderFilters => 'Togli i filtri per riordinare.';

  @override
  String get itineraryShare => 'Condividi il giorno';

  @override
  String itineraryShareHeader(String date) {
    return 'Programma del $date';
  }

  @override
  String get itineraryFilterSection => 'Sezione';

  @override
  String get itineraryFilterPerson => 'Persona';

  @override
  String get itineraryFilterStatus => 'Stato';

  @override
  String get itineraryFilterDay => 'Giorno';

  @override
  String get itineraryAll => 'Tutti';

  @override
  String get itineraryEmpty => 'Nessuna voce con questi filtri.';

  @override
  String get itineraryToday => 'Oggi';

  @override
  String get itineraryFieldEndTime => 'Fine (HH:MM, facoltativa)';

  @override
  String get itineraryEmptyState => 'L\'itinerario lo costruisci tu: aggiungi le voci che vuoi, una alla volta, dal pulsante qui sotto o dalle card delle sezioni.';

  @override
  String get itineraryKindStay => 'Alloggio';

  @override
  String get itineraryKindTransport => 'Trasporto';

  @override
  String get itineraryKindReservation => 'Prenotazione';

  @override
  String get itineraryKindRestaurant => 'Ristorante';

  @override
  String get itineraryKindSavedPlace => 'Luogo salvato';

  @override
  String get itineraryKindBucket => 'Bucket list';

  @override
  String get itineraryKindShopping => 'Shopping';

  @override
  String get itinerarySearchHint => 'Cerca per nome';

  @override
  String get itinerarySearchNone => 'Nessun elemento trovato in questa sezione.';

  @override
  String get itineraryAlreadyIn => 'Già nell\'itinerario';

  @override
  String get itineraryOutsideDates => 'Fuori dalle date';

  @override
  String get itineraryOutsideDatesHint => 'Queste voci hanno un giorno fuori dalle date del viaggio: aprile e scegli un giorno.';

  @override
  String get itineraryNoDates => 'Il viaggio non ha ancora le date: impostale per costruire l\'itinerario giorno per giorno.';

  @override
  String get itineraryNoDatesAction => 'Imposta le date';

  @override
  String get mapOpenSection => 'Apri la sezione';

  @override
  String get mapGoTo => 'Portami alla selezione';

  @override
  String get mapFilterInItinerary => 'In itinerario';

  @override
  String get mapFilterInItineraryDim => 'Attenua quelli già inseriti';

  @override
  String get mapLegend => 'Legenda';

  @override
  String get mapLegendHint => 'Il tipo viene dalla sezione, dalla categoria e dal nome del luogo.';

  @override
  String get mapLegendRoutes => 'Linea tratteggiata e numeri: ordine del giorno, non percorso';

  @override
  String get mapLegendRoutesHint => 'Collega le tappe di ogni giorno nell\'ordine dell\'itinerario. Per la strada vera apri il percorso su Google Maps.';

  @override
  String get mapKindStay => 'Alloggio';

  @override
  String get mapKindFlight => 'Volo';

  @override
  String get mapKindTrain => 'Treno';

  @override
  String get mapKindBus => 'Bus';

  @override
  String get mapKindFerry => 'Traghetto';

  @override
  String get mapKindCar => 'Auto e transfer';

  @override
  String get mapKindTransport => 'Altro trasporto';

  @override
  String get mapKindTicket => 'Biglietto o ingresso';

  @override
  String get mapKindTour => 'Tour o escursione';

  @override
  String get mapKindRestaurant => 'Ristorante e cibo';

  @override
  String get mapKindTemple => 'Tempio, santuario o chiesa';

  @override
  String get mapKindMuseum => 'Museo o galleria';

  @override
  String get mapKindPark => 'Parco, giardino e natura';

  @override
  String get mapKindSight => 'Da vedere';

  @override
  String get mapKindShopping => 'Shopping';

  @override
  String get mapKindNightlife => 'Vita notturna';

  @override
  String get mapKindCity => 'Città o zona';

  @override
  String get mapKindExperience => 'Esperienza o evento';

  @override
  String get mapKindPlace => 'Luogo';

  @override
  String get mapKindFree => 'Voce libera';

  @override
  String get mapOpenMaps => 'Apri su Maps';

  @override
  String mapPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luoghi',
      one: '1 luogo',
    );
    return '$_temp0';
  }

  @override
  String get mapNorth => 'Nord in alto';

  @override
  String mapWithoutPosition(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count senza posizione',
      one: '1 senza posizione',
    );
    return '$_temp0';
  }

  @override
  String get mapMissingTitle => 'Senza posizione';

  @override
  String get mapMissingHint => 'Questi elementi non compaiono sulla mappa perché non hanno un luogo. Tocca per aprire la sezione e aggiungerlo.';

  @override
  String get mapError => 'Mappa non disponibile ora.';

  @override
  String get mapNearMe => 'Vicino a me';

  @override
  String get mapNearYou => 'Vicino a te';

  @override
  String get mapNearFromBucket => 'Dalla bucket list';

  @override
  String mapNearWalk(int minutes) {
    return '$minutes min a piedi';
  }

  @override
  String get mapNearGo => 'Vai';

  @override
  String get mapSubtitle => 'Tutto il viaggio su una mappa';

  @override
  String get mapSearchHint => 'Cerca un posto del viaggio';

  @override
  String get mapDirections => 'Indicazioni';

  @override
  String get mapNearNoPosition => 'Posizione non disponibile: controlla il permesso del browser.';

  @override
  String get mapNearEmpty => 'Nessun luogo con posizione nel viaggio.';

  @override
  String get mapRetry => 'Riprova';

  @override
  String get settingsSupport => 'Assistenza';

  @override
  String get settingsSupportSubtitle => 'Segnala un problema, suggerisci un\'idea, contatti';

  @override
  String get supportTitle => 'Assistenza';

  @override
  String get supportReportProblem => 'Segnala un problema';

  @override
  String get supportReportProblemSubtitle => 'Scrivi cosa non funziona';

  @override
  String get supportSuggestIdea => 'Suggerisci un\'idea';

  @override
  String get supportSuggestIdeaSubtitle => 'Cosa ti piacerebbe nell\'app';

  @override
  String get supportCompliance => 'Conformità e normative';

  @override
  String get supportComplianceSubtitle => 'Le regole che seguiamo e come';

  @override
  String get supportContacts => 'Contatti';

  @override
  String get supportContactsSubtitle => 'Scrivici un\'email all\'indirizzo di assistenza';

  @override
  String get supportEmailBugSubject => 'Amaterasu Trip: segnalazione di un problema';

  @override
  String get supportEmailIdeaSubject => 'Amaterasu Trip: un\'idea';

  @override
  String supportEmailBugBody(String version, String build, String language) {
    return 'Descrivi qui il problema: cosa stavi facendo, cosa ti aspettavi e cosa è successo.\n\n\n---\nVersione $version (build $build) · lingua $language';
  }

  @override
  String supportEmailIdeaBody(String version, String build, String language) {
    return 'Scrivi qui la tua idea: cosa ti piacerebbe fare e in quale sezione.\n\n\n---\nVersione $version (build $build) · lingua $language';
  }

  @override
  String get supportNoTracking => 'Nessun registro automatico degli errori e nessuna statistica d\'uso: arriva solo ciò che scrivi tu.';

  @override
  String get faqGroup1 => 'Primi passi';

  @override
  String get faqQ1 => 'Come creo un viaggio?';

  @override
  String get faqA1 => 'Vai in Viaggi e tocca \"Nuovo viaggio\". Scegli nome, date e destinazione: il resto lo aggiungi quando vuoi.';

  @override
  String get faqQ2 => 'Cosa sono Prima, Durante e Dopo?';

  @override
  String get faqA2 => 'Sono le fasi del viaggio, decise dalle date. La Home del viaggio cambia: prima ti aiuta a prepararti, durante mostra la giornata, dopo raccoglie i ricordi.';

  @override
  String get faqQ3 => 'Come entro nell\'app?';

  @override
  String get faqA3 => 'Con la tua email e una password, oppure con il tuo account Google.';

  @override
  String get faqQ4 => 'Posso cambiare lingua?';

  @override
  String get faqA4 => 'Sì, in Impostazioni > Lingua: italiano o inglese.';

  @override
  String get faqGroup2 => 'Viaggio e gruppo';

  @override
  String get faqQ5 => 'Come invito il gruppo?';

  @override
  String get faqA5 => 'Apri le impostazioni del viaggio, poi Viaggiatori e \"Invita viaggiatore\". Condividi il link privato con chi vuoi. Puoi revocarlo o crearne uno nuovo.';

  @override
  String get faqQ6 => 'Chi può modificare il viaggio?';

  @override
  String get faqA6 => 'Tutti i viaggiatori possono aggiungere e modificare i contenuti. Solo l\'organizzatore può eliminare il viaggio.';

  @override
  String get faqQ7 => 'Come esco da un viaggio?';

  @override
  String get faqA7 => 'In Viaggiatori tocca il tuo nome e poi \"Lascia il viaggio\". L\'organizzatore non può uscire: può eliminare il viaggio.';

  @override
  String get faqQ8 => 'L\'app mi porta a destinazione?';

  @override
  String get faqA8 => 'No. Toccando \"Indicazioni\" o \"Apri in Maps\" si apre Google Maps con il percorso.';

  @override
  String get faqGroup3 => 'Spese';

  @override
  String get faqQ9 => 'Che differenza c\'è tra spese di gruppo e personali?';

  @override
  String get faqA9 => 'Le spese di gruppo si dividono tra i viaggiatori e tutti le vedono. Quelle personali le vedi solo tu.';

  @override
  String get faqQ10 => 'Come chiudo i conti?';

  @override
  String get faqA10 => 'In Spese tocca \"Conti\": vedi chi deve a chi. Quando qualcuno ti ha pagato, anche fuori dall\'app, tocca \"Segna come pagato\".';

  @override
  String get faqQ11 => 'Posso usare valute diverse?';

  @override
  String get faqA11 => 'Sì. Ogni spesa resta nella sua valuta. Gli importi convertiti servono solo a darti un\'idea e non cambiano la spesa.';

  @override
  String get faqQ12 => 'Chi vede le mie spese personali?';

  @override
  String get faqA12 => 'Solo tu. Gli altri non vedono né l\'importo né il titolo.';

  @override
  String get faqQ20 => 'Perché una modifica è in attesa?';

  @override
  String get faqA20 => 'Quando qualcuno cambia una spesa di gruppo, chi è coinvolto può rifiutare la modifica. Se nessuno la rifiuta entro 3 giorni, la modifica si può applicare. L\'organizzatore può decidere prima: \"Applica ora\" o \"Rifiuta\".';

  @override
  String get faqGroup4 => 'Account e privacy';

  @override
  String get faqQ13 => 'Dove stanno i miei dati?';

  @override
  String get faqA13 => 'Su server Google Firebase protetti. Salviamo solo quello che scrivi tu.';

  @override
  String get faqQ14 => 'Come scarico i miei dati?';

  @override
  String get faqA14 => 'In Impostazioni > Privacy > Esportazione dei dati: ricevi un solo file con il tuo profilo e i dati dei tuoi viaggi.';

  @override
  String get faqQ15 => 'Come elimino l\'account?';

  @override
  String get faqA15 => 'In Impostazioni > Account > Elimina account. Prima elimina i viaggi di cui sei organizzatore; dagli altri esci in automatico.';

  @override
  String get faqQ16 => 'Raccogliete statistiche su di me?';

  @override
  String get faqA16 => 'No. L\'app non usa statistiche d\'uso né cookie di profilazione.';

  @override
  String get faqGroup5 => 'Problemi';

  @override
  String get faqQ17 => 'Senza rete cosa funziona?';

  @override
  String get faqA17 => 'La mappa di Google e le foto dei luoghi servono la rete. Per il resto riprova appena torna la connessione.';

  @override
  String get faqA17Offline => 'I viaggi che hai aperto restano sul dispositivo e si consultano anche senza rete, finché la pagina resta aperta. La mappa di Google e le foto dei luoghi servono la rete. Puoi vedere e togliere i viaggi salvati in Impostazioni > Dati e offline.';

  @override
  String get faqQ18 => 'Come segnalo un problema?';

  @override
  String get faqA18 => 'In Supporto tocca \"Segnala un problema\": si apre la tua app di posta con la versione già scritta.';

  @override
  String get faqQ19 => 'Come suggerisco un\'idea?';

  @override
  String get faqA19 => 'In Supporto tocca \"Suggerisci un\'idea\": si apre la tua app di posta.';

  @override
  String get supportFaqSearch => 'Cerca nelle domande';

  @override
  String get supportFaqNone => 'Nessuna domanda trovata.';

  @override
  String get supportFaqTitle => 'Domande frequenti';

  @override
  String get supportWriteUs => 'Scrivici';

  @override
  String get supportComplianceApplies => 'Ci riguarda';

  @override
  String get supportComplianceYes => 'Sì';

  @override
  String get supportComplianceNo => 'No';

  @override
  String get supportCompliancePartial => 'Parziale';

  @override
  String supportComplianceDisclaimer(String date) {
    return 'Principi che applichiamo, non una certificazione né consulenza legale. Ultima verifica: $date. I punti «da verificare» non sono stati confermati.';
  }

  @override
  String get complianceTitle => 'Norme a cui siamo conformi';

  @override
  String get complianceDetails => 'Dettagli e fonti';

  @override
  String get complianceNotNeeded => 'Non serve';

  @override
  String get complianceInPart => 'In parte';

  @override
  String get complianceGdpr => 'GDPR';

  @override
  String get complianceGdprWhy => 'Dati nell\'Unione Europea, solo quelli che scrivi tu.';

  @override
  String get complianceRights => 'I tuoi diritti';

  @override
  String get complianceRightsWhy => 'Vedi, correggi, esporti in un file ed elimini i tuoi dati dall\'app.';

  @override
  String get complianceCookies => 'Cookie (ePrivacy)';

  @override
  String get complianceCookiesWhy => 'Nessun cookie di profilazione; quelli di reCAPTCHA sono da verificare.';

  @override
  String get complianceAccessibility => 'Accessibilità (EAA)';

  @override
  String get complianceAccessibilityWhy => 'Testo più grande, grassetto, carattere per la dislessia e meno animazioni; verifica completa da fare.';

  @override
  String get compliancePayments => 'Pagamenti (PSD2)';

  @override
  String get compliancePaymentsWhy => 'L\'app non sposta soldi: registra solo le spese.';

  @override
  String get complianceMinors => 'Minori (Codice Privacy)';

  @override
  String get complianceMinorsWhy => 'L\'app non chiede l\'età: da verificare se serve un\'età minima.';

  @override
  String get complianceTerms => 'Informativa e termini';

  @override
  String get complianceTermsWhy => 'L\'informativa è online; i termini d\'uso sono ancora da scrivere.';

  @override
  String get complianceFirebase => 'Firebase e Google Cloud';

  @override
  String get complianceFirebaseWhy => 'Regole di sicurezza provate dai test, server in Europa.';

  @override
  String get complianceMaps => 'Google Maps';

  @override
  String get complianceMapsWhy => 'Le foto non si salvano mai; telefono e sito salvati nei tuoi campi: da verificare.';

  @override
  String get complianceDrive => 'Google Drive';

  @override
  String get complianceDriveWhy => 'Solo i file creati dall\'app; la verifica di Google è da fare prima dell\'uscita.';

  @override
  String get complianceOpenData => 'Dati aperti';

  @override
  String get complianceOpenDataWhy => 'Meteo, Info paese e cambi con fonte e licenza indicate.';

  @override
  String get complianceCfr => '21 CFR Part 11';

  @override
  String get complianceCfrWhy => 'Solo l\'ispirazione per l\'Audit Trail, non una norma per noi.';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsAppearanceSubtitle => 'Testo, unità, date e valute';

  @override
  String get appearanceTextSize => 'Dimensione del testo';

  @override
  String get appearanceUnits => 'Unità di misura';

  @override
  String get appearanceUnitsKm => 'Chilometri';

  @override
  String get appearanceUnitsMi => 'Miglia';

  @override
  String get appearanceDateFormat => 'Formato della data';

  @override
  String get appearanceDateLocale => 'Come la lingua';

  @override
  String get appearanceTimeFormat => 'Formato dell\'ora';

  @override
  String get appearanceTime24 => '24 ore';

  @override
  String get appearanceTime12 => '12 ore (AM/PM)';

  @override
  String get appearanceCurrencies => 'Valute';

  @override
  String get appearanceIntro => 'Scegli come l\'app mostra testi, unità, date, ore e importi. Le scelte valgono su questo dispositivo e nel tuo profilo; gli importi salvati non cambiano.';

  @override
  String get appearanceDateTime => 'Data e ora';

  @override
  String appearanceCurrenciesSummary(String entry, String shown) {
    return 'Nuove voci: $entry · Visualizzazione: $shown';
  }

  @override
  String get appearanceDefaultCurrency => 'Valuta per le nuove voci';

  @override
  String get appearanceDisplayCurrency => 'Valuta di visualizzazione';

  @override
  String get appearanceCurrencyTrip => 'quella del viaggio';

  @override
  String get appearanceDisplayOriginal => 'quella originale';

  @override
  String appearanceDisplayFollows(String currency) {
    return 'come le nuove voci ($currency)';
  }

  @override
  String get appearanceCurrencyAuto => 'Torna al valore automatico';

  @override
  String get settingsSupportV2 => 'Supporto';

  @override
  String get settingsSupportSubV2 => 'Domande e segnalazioni';

  @override
  String get settingsAppearanceSubV2 => 'Tema, date e valute';

  @override
  String get settingsDataOfflineSubV2 => 'Viaggi disponibili senza rete';

  @override
  String get appearanceTheme => 'Tema';

  @override
  String get appearanceThemeDark => 'Scuro';

  @override
  String get appearanceThemeSoon => 'Il tema chiaro e «Come il sistema» arriveranno più avanti: per ora Amaterasu Trip è solo scura.';

  @override
  String appearanceCurrenciesSummaryV2(Object entry, Object shown) {
    return 'Nuove spese in $entry, importi mostrati in $shown';
  }

  @override
  String get appearanceCurrencyTripShort => 'valuta del viaggio';

  @override
  String get appearanceDisplayOriginalShort => 'valuta originale';

  @override
  String get dataPageIntro => 'I viaggi scaricati si aprono anche senza rete. Mappe e foto di Google servono online.';

  @override
  String get dataGroupOffline => 'Senza rete';

  @override
  String get appearanceOriginalsUnchanged => 'Gli importi originali rimangono invariati: la valuta di visualizzazione cambia solo come li vedi.';

  @override
  String get appearanceSaveFailed => 'Scelta salvata su questo dispositivo, ma non nel profilo. Riprova più tardi.';

  @override
  String get appearancePreview => 'Anteprima';

  @override
  String appearancePreviewLine(String date, String time, String distance) {
    return '$date · $time · $distance a piedi';
  }

  @override
  String get appearanceCancel => 'Annulla';

  @override
  String get appearanceConfirm => 'Conferma';

  @override
  String get appearancePending => 'Le scelte valgono dopo Conferma.';

  @override
  String get sectionsCategories => 'Categorie personalizzate';

  @override
  String get sectionsCategoryNew => 'Nuova categoria';

  @override
  String get sectionsCategoryAdd => 'Aggiungi la categoria';

  @override
  String get sectionsCategoriesFull => 'Al massimo 5 categorie';

  @override
  String get sectionsCategoriesUsed => 'Già usate nel viaggio';

  @override
  String get sectionsFilterCustomCategory => 'Categoria personalizzata';

  @override
  String get zoneLabel => 'Fuso orario';

  @override
  String get zoneNone => 'scegli la città';

  @override
  String get zoneRemove => 'Togli il fuso orario';

  @override
  String get zoneSheetTitle => 'Fuso orario della città';

  @override
  String get zoneSearchHint => 'Scrivi una città, es. venezia';

  @override
  String get zoneSearch => 'Cerca';

  @override
  String get zoneNoResults => 'Nessuna città trovata.';

  @override
  String get zoneSearchError => 'Ricerca non disponibile ora. Riprova più tardi.';

  @override
  String zoneLocalTime(String place, String time) {
    return '$place, ora locale $time';
  }

  @override
  String whatsNewTitle(String version) {
    return 'Novità della versione $version';
  }

  @override
  String get whatsNewOk => 'Ho capito';

  @override
  String get versionsTitle => 'Tutte le versioni';

  @override
  String get versionsOpen => 'Tocca per vedere tutte le versioni';

  @override
  String get commonLinksInvalid => 'Link utili: scrivi indirizzi che iniziano con http:// o https:// (al massimo 10).';

  @override
  String get commonLinkCopy => 'Copia link';

  @override
  String get commonLinkOpen => 'Apri link';

  @override
  String get commonMapsOpenFailed => 'Impossibile aprire Google Maps.';

  @override
  String get staysEmptyBody => 'Aggiungi hotel, appartamenti e altri alloggi del viaggio: date, prenotazione e link in un unico posto.';

  @override
  String get staysAdd => 'Aggiungi alloggio';

  @override
  String get staysLoadError => 'Impossibile caricare gli alloggi.';

  @override
  String get staysStatusBooked => 'Prenotato';

  @override
  String get staysStatusToConfirm => 'Da confermare';

  @override
  String get staysStatusCancelled => 'Annullato';

  @override
  String get staysCheckIn => 'Check-in';

  @override
  String get staysCheckOut => 'Check-out';

  @override
  String staysNights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti',
      one: '1 notte',
      zero: 'Stessa giornata',
    );
    return '$_temp0';
  }

  @override
  String staysBookedVia(String platform) {
    return 'Prenotato su $platform';
  }

  @override
  String get staysPlatformBooking => 'Booking.com';

  @override
  String get staysPlatformAirbnb => 'Airbnb';

  @override
  String get staysPlatformPropertySite => 'Sito dell\'alloggio';

  @override
  String get staysPlatformAgency => 'Agenzia';

  @override
  String get staysPlatformOther => 'Altro';

  @override
  String staysConfirmationCode(String code) {
    return 'Codice: $code';
  }

  @override
  String get staysLinkBooking => 'Prenotazione';

  @override
  String get staysLinkProperty => 'Sito dell\'alloggio';

  @override
  String get staysOpenMap => 'Mappa';

  @override
  String staysGuests(String names) {
    return 'Ospiti: $names';
  }

  @override
  String get staysFormerGuest => 'Ex viaggiatore';

  @override
  String staysOverlapWarning(String first, String second) {
    return '$first e $second si sovrappongono nelle date.';
  }

  @override
  String get staysEdit => 'Modifica';

  @override
  String get staysDelete => 'Elimina';

  @override
  String get staysDeleteTitle => 'Eliminare questo alloggio?';

  @override
  String staysDeleteBody(String name) {
    return '$name verrà eliminato per tutti i viaggiatori. Se la prenotazione è solo annullata, cambia lo stato in \"Annullato\".';
  }

  @override
  String get staysDeleted => 'Alloggio eliminato.';

  @override
  String get staysDeleteError => 'Impossibile eliminare l\'alloggio.';

  @override
  String get staysCancel => 'Annulla';

  @override
  String get staysEditorNewTitle => 'Nuovo alloggio';

  @override
  String get staysEditorEditTitle => 'Modifica alloggio';

  @override
  String get staysSectionPlace => 'Luogo';

  @override
  String get staysSectionDates => 'Date e orari';

  @override
  String get staysSectionStatus => 'Stato';

  @override
  String get staysSectionType => 'Tipo di alloggio';

  @override
  String get staysTypeHotel => 'Hotel';

  @override
  String get staysTypeBnb => 'B&B';

  @override
  String get staysTypeApartment => 'Appartamento';

  @override
  String get staysTypeHostel => 'Ostello';

  @override
  String get staysTypeCamping => 'Campeggio';

  @override
  String get staysTypeOther => 'Altro';

  @override
  String get staysSectionContacts => 'Contatti';

  @override
  String get staysPhone => 'Telefono (facoltativo)';

  @override
  String get staysEmail => 'Email (facoltativa)';

  @override
  String get staysErrPhone => 'Il telefono può contenere solo numeri, spazi e + ( ) . / - (da 4 a 40 caratteri).';

  @override
  String get staysErrEmail => 'Scrivi un\'email valida, ad esempio nome@esempio.it.';

  @override
  String get staysContact => 'Contatta';

  @override
  String staysContactTitle(String name) {
    return 'Contatta $name';
  }

  @override
  String get placesContactPhone => 'Telefono';

  @override
  String get placesContactEmail => 'Email';

  @override
  String get placesContactWebsite => 'Sito';

  @override
  String get placesContactCall => 'Chiama';

  @override
  String get placesContactWrite => 'Scrivi';

  @override
  String get placesContactOpen => 'Apri';

  @override
  String get placesContactCopy => 'Copia';

  @override
  String get placesContactCopied => 'Copiato negli appunti.';

  @override
  String get placesContactOpenFailed => 'Impossibile aprire l\'app. Puoi copiare il dato.';

  @override
  String get placesContactClose => 'Chiudi';

  @override
  String get placesPhotoPrevious => 'Foto precedente';

  @override
  String get placesPhotoNext => 'Foto successiva';

  @override
  String get staysFilters => 'Filtri';

  @override
  String staysFiltersActive(int count) {
    return 'Filtri ($count)';
  }

  @override
  String staysFiltersShown(int shown, int total) {
    return '$shown di $total';
  }

  @override
  String get staysFiltersClear => 'Azzera filtri';

  @override
  String get staysFiltersDone => 'Fatto';

  @override
  String get staysFilterWhen => 'Quando';

  @override
  String get staysFilterAll => 'Tutti';

  @override
  String get staysFilterUpcoming => 'Prossimi';

  @override
  String get staysFilterPast => 'Passati';

  @override
  String get staysSortTitle => 'Ordine';

  @override
  String get staysSortAsc => 'Check-in: dal più vicino';

  @override
  String get staysSortDesc => 'Check-in: dal più lontano';

  @override
  String get staysNoMatchBody => 'Prova a cambiare o azzerare i filtri per vedere gli altri alloggi.';

  @override
  String get staysViewCards => 'Card';

  @override
  String get staysViewList => 'Elenco';

  @override
  String get staysViewDetails => 'Dettagli';

  @override
  String get staysExpense => 'Spesa';

  @override
  String get staysSectionBooking => 'Prenotazione';

  @override
  String get staysSectionGuests => 'Ospiti';

  @override
  String get staysSectionNotes => 'Note';

  @override
  String get staysName => 'Nome dell\'alloggio';

  @override
  String get placesSearchHint => 'Cerca su Google: nome o indirizzo';

  @override
  String get placesSearchButton => 'Cerca';

  @override
  String get placesSearchError => 'Ricerca non disponibile. Riprova.';

  @override
  String get placesLoadError => 'Impossibile caricare questo luogo.';

  @override
  String get placesNoResults => 'Nessun risultato.';

  @override
  String get placesLinked => 'Luogo collegato a Google Maps';

  @override
  String get placesUnlink => 'Scollega';

  @override
  String get staysAddress => 'Indirizzo (facoltativo)';

  @override
  String get staysCity => 'Città (facoltativa)';

  @override
  String get staysCountry => 'Paese (facoltativo)';

  @override
  String get staysCheckInDay => 'Giorno di check-in';

  @override
  String get staysCheckOutDay => 'Giorno di check-out';

  @override
  String get staysCheckInTime => 'Orario di check-in';

  @override
  String get staysCheckOutTime => 'Orario di check-out';

  @override
  String get staysTimeNone => 'Orario non indicato';

  @override
  String get staysTimeClear => 'Togli orario';

  @override
  String get staysBookedViaLabel => 'Prenotato su (facoltativo)';

  @override
  String get staysBookedViaNone => 'Non indicato';

  @override
  String get staysBookedViaOther => 'Quale piattaforma?';

  @override
  String get staysBookingUrl => 'Link della prenotazione (facoltativo)';

  @override
  String get staysInfoBooking => 'Prenotazione';

  @override
  String get staysPropertyUrl => 'Link del sito dell\'alloggio (facoltativo)';

  @override
  String get staysCode => 'Codice di conferma (facoltativo)';

  @override
  String get staysGuestsHint => 'Chi dorme qui (facoltativo)';

  @override
  String get staysNotes => 'Note (facoltative)';

  @override
  String get staysSave => 'Salva';

  @override
  String get staysSaved => 'Alloggio salvato.';

  @override
  String get staysSaveError => 'Impossibile salvare l\'alloggio. Controlla la connessione e riprova.';

  @override
  String get staysErrName => 'Scrivi il nome dell\'alloggio.';

  @override
  String staysErrTooLong(int max) {
    return 'Testo troppo lungo (massimo $max caratteri).';
  }

  @override
  String get staysErrDates => 'Il check-out non può essere prima del check-in.';

  @override
  String get staysErrTime => 'Orario non valido.';

  @override
  String get staysErrCoordinates => 'Coordinate del luogo non valide.';

  @override
  String get staysErrOther => 'Scrivi dove è stato prenotato.';

  @override
  String get staysErrLink => 'Il link deve iniziare con http:// o https:// e non contenere spazi.';

  @override
  String get staysErrGuests => 'Al massimo 50 ospiti.';

  @override
  String get staysErrExpense => 'Spesa collegata non valida.';

  @override
  String get staysErrCost => 'Costo previsto non valido: scrivi un importo maggiore di zero nel formato della valuta.';

  @override
  String get staysErrExtras => 'Arrivo, accesso o tassa: controlla i dati (orario, importo, persone da 1 a 50).';

  @override
  String get staysSectionArrival => 'Arrivo, accesso e tassa';

  @override
  String get staysLateArrival => 'Arrivo tardivo (orario)';

  @override
  String get staysReception => 'Contatto della reception';

  @override
  String get staysDoorCode => 'Codice della porta';

  @override
  String get staysWifiName => 'Nome del Wi-Fi';

  @override
  String get staysWifiPassword => 'Password del Wi-Fi';

  @override
  String get staysAccessNotes => 'Istruzioni di accesso';

  @override
  String get staysCityTax => 'Tassa di soggiorno a persona per notte';

  @override
  String get staysCityTaxPersons => 'Persone che pagano la tassa';

  @override
  String get staysCityTaxPersonsHint => 'Se vuoto si usano gli ospiti dell\'alloggio.';

  @override
  String staysLateArrivalValue(String time) {
    return 'Arrivo alle $time';
  }

  @override
  String staysReceptionValue(String contact) {
    return 'Reception: $contact';
  }

  @override
  String staysDoorCodeValue(String code) {
    return 'Codice porta: $code';
  }

  @override
  String staysWifiValue(String value) {
    return 'Wi-Fi: $value';
  }

  @override
  String staysCityTaxEach(String amount) {
    return 'Tassa di soggiorno: $amount a persona per notte';
  }

  @override
  String staysCityTaxValue(String total, String amount, int nights, int persons) {
    return 'Tassa di soggiorno: $total ($amount × $nights notti × $persons persone)';
  }

  @override
  String get staysSectionCost => 'Costo e cancellazione';

  @override
  String get staysCost => 'Costo previsto';

  @override
  String get staysCostCurrency => 'Valuta';

  @override
  String get staysCostHint => 'Facoltativo: sarà l\'importo di partenza di «Crea spesa».';

  @override
  String get staysFreeCancellation => 'Cancellazione gratuita fino al';

  @override
  String get staysFreeCancellationNone => 'nessuna data';

  @override
  String get staysFreeCancellationClear => 'Togli la data';

  @override
  String get staysSectionServices => 'Servizi e come arrivare';

  @override
  String get staysAmenityBreakfast => 'Colazione';

  @override
  String get staysAmenityParking => 'Parcheggio';

  @override
  String get staysAmenityWifi => 'Wi-Fi';

  @override
  String get staysAmenityKitchen => 'Cucina';

  @override
  String get staysDirections => 'Come arrivare';

  @override
  String staysCancellationUntil(String date) {
    return 'Cancellazione gratuita fino al $date';
  }

  @override
  String staysCancellationSoon(int count, String date) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cancellazione gratuita: mancano $count giorni ($date)',
      one: 'Cancellazione gratuita: manca 1 giorno ($date)',
      zero: 'Cancellazione gratuita: ultimo giorno oggi',
    );
    return '$_temp0';
  }

  @override
  String staysCancellationExpired(String date) {
    return 'Cancellazione gratuita scaduta il $date';
  }

  @override
  String staysCostEstimated(String amount) {
    return 'Costo previsto: $amount';
  }

  @override
  String staysAmenities(String list) {
    return 'Inclusi: $list';
  }

  @override
  String staysGapsWarning(int count, String nights) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti del viaggio senza alloggio: $nights.',
      one: '1 notte del viaggio senza alloggio: $nights.',
    );
    return '$_temp0';
  }

  @override
  String get staysGapsHint => 'Solo un promemoria: se è voluto, puoi ignorarlo.';

  @override
  String get sectionsViewCards => 'Card';

  @override
  String get sectionsViewList => 'Elenco';

  @override
  String get sectionsViewDetails => 'Dettagli';

  @override
  String get sectionsEdit => 'Modifica';

  @override
  String get sectionsDelete => 'Elimina';

  @override
  String get sectionsMore => 'Altre azioni';

  @override
  String get sectionsCancel => 'Annulla';

  @override
  String get sectionsSave => 'Salva';

  @override
  String get sectionsSaved => 'Salvato.';

  @override
  String get sectionsSaveError => 'Salvataggio non riuscito. Controlla la connessione e riprova.';

  @override
  String get sectionsLoadError => 'Impossibile caricare i dati. Riprova più tardi.';

  @override
  String get sectionsDeleteTitle => 'Eliminare per tutti?';

  @override
  String sectionsDeleteBody(String name) {
    return '«$name» verrà eliminato per tutti i viaggiatori. L\'operazione non si può annullare.';
  }

  @override
  String get sectionsDeleted => 'Eliminato.';

  @override
  String get sectionsDeleteError => 'Eliminazione non riuscita: può eliminare solo chi l\'ha creato o il proprietario del viaggio.';

  @override
  String get sectionsOpenMap => 'Apri in Google Maps';

  @override
  String get sectionsOpen => 'Apri';

  @override
  String get sectionsOpenMapShort => 'Apri in Maps';

  @override
  String get sectionsInfo => 'Info';

  @override
  String get sectionsAddDetails => 'Aggiungi dettagli';

  @override
  String get sectionsStepBack => 'Indietro';

  @override
  String get sectionsStepNext => 'Avanti';

  @override
  String sectionsStepOf(int step, int total) {
    return 'Passo $step di $total';
  }

  @override
  String get sectionsAddChoiceTitle => 'Come vuoi aggiungerlo?';

  @override
  String get sectionsAddSearchMaps => 'Cerca su Google Maps';

  @override
  String get sectionsAddSearchMapsHint => 'Trovi il posto e indirizzo e posizione si compilano da soli';

  @override
  String get sectionsAddManual => 'Inserisci a mano';

  @override
  String get sectionsAddManualHint => 'Scrivi tu nome, indirizzo e dettagli';

  @override
  String get sectionsAddChoiceHint => 'Scegli come iniziare: potrai cambiare tutto dopo.';

  @override
  String get sectionsAddPasteLink => 'Incolla un link';

  @override
  String get sectionsAddPasteLinkHint => 'Da Google Maps o dal sito del locale';

  @override
  String get sectionsAddPasteLinkField => 'Link';

  @override
  String get sectionsAddPasteLinkGo => 'Continua';

  @override
  String get sectionsAddPasteLinkUnknown => 'Non trovo il nome nel link: scrivilo nella ricerca.';

  @override
  String sectionsSummaryRestaurants(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ristoranti',
      one: '1 ristorante',
    );
    return '$_temp0 · $other prenotati';
  }

  @override
  String sectionsSummaryTransport(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tratte',
      one: '1 tratta',
    );
    String _temp1 = intl.Intl.pluralLogic(
      other,
      locale: localeName,
      other: '$other prenotate',
      one: '1 prenotata',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String sectionsSummaryBookings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prenotazioni',
      one: '1 prenotazione',
    );
    return '$_temp0';
  }

  @override
  String sectionsSummaryExpiring(int count) {
    return '$count in scadenza';
  }

  @override
  String sectionsSummaryPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luoghi salvati',
      one: '1 luogo salvato',
    );
    return '$_temp0';
  }

  @override
  String sectionsSummaryChecklists(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liste',
      one: '1 lista',
    );
    return '$_temp0 · prima e dopo il viaggio';
  }

  @override
  String sectionsSummaryNotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count note del gruppo',
      one: '1 nota del gruppo',
    );
    return '$_temp0';
  }

  @override
  String sectionsSummaryMemories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni scritti',
      one: '1 giorno scritto',
    );
    return 'Diario del gruppo · $_temp0';
  }

  @override
  String sectionsSummaryShopping(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cose',
      one: '1 cosa',
    );
    return '$_temp0 · $other comprate';
  }

  @override
  String sectionsSummaryStays(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alloggi',
      one: '1 alloggio',
    );
    String _temp1 = intl.Intl.pluralLogic(
      other,
      locale: localeName,
      other: '$other notti coperte',
      one: '1 notte coperta',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String sectionsStaysAllCovered(int count) {
    return 'Tutte le $count notti hanno un alloggio';
  }

  @override
  String placesAllIntro(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tutti i $count luoghi del viaggio, da ogni sezione',
      one: 'L\'unico luogo del viaggio, da ogni sezione',
    );
    return '$_temp0';
  }

  @override
  String get placesAll => 'Tutti';

  @override
  String get placesOther => 'Altri luoghi';

  @override
  String get placesNoZone => 'Senza zona';

  @override
  String get placesOnce => 'Ogni luogo compare una volta sola, anche se è in più sezioni. Toccalo per aprirlo dove è salvato.';

  @override
  String get placesViewList => 'Elenco';

  @override
  String get placesViewMap => 'Mappa';

  @override
  String sectionsSummaryBucket(int count, int members, int toVote) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count idee',
      one: '1 idea',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members viaggiatori',
      one: '1 viaggiatore',
    );
    return '$_temp0 · $_temp1 · $toVote da votare';
  }

  @override
  String get stripPrevious => 'Indietro';

  @override
  String get stripNext => 'Avanti';

  @override
  String homeGreeting(String name) {
    return 'Ciao, $name';
  }

  @override
  String get homeGreetingNoName => 'Ciao!';

  @override
  String get homeSubtitle => 'Da qui riparti con i tuoi viaggi.';

  @override
  String get homeNowTrip => 'In viaggio adesso';

  @override
  String get homeNextTrip => 'Il prossimo viaggio';

  @override
  String homeCountdown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Parte tra $count giorni',
      one: 'Parte domani',
      zero: 'Parte oggi',
    );
    return '$_temp0';
  }

  @override
  String get homeOtherTrips => 'Altri viaggi';

  @override
  String get homeNoTrips => 'Non hai ancora viaggi in programma: creane uno per iniziare.';

  @override
  String get homeAllTrips => 'Tutti i miei viaggi';

  @override
  String get homeGoodMorning => 'Buongiorno';

  @override
  String get homeGoodAfternoon => 'Buon pomeriggio';

  @override
  String get homeGoodEvening => 'Buonasera';

  @override
  String get homeNextTripTitle => 'Prossimo viaggio';

  @override
  String get homeBeforeDeparture => 'Prima della partenza';

  @override
  String homeDaysToGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni alla partenza',
      one: 'giorno alla partenza',
    );
    return '$_temp0';
  }

  @override
  String get homeOtherTripsTitle => 'Gli altri viaggi';

  @override
  String get homeOtherTripsNone => 'Nessun altro viaggio per ora. Quelli nuovi e quelli conclusi compariranno qui.';

  @override
  String get homeMissingTitle => 'Cosa manca';

  @override
  String get homeOtherTripsHikari => 'Per ora c\'è solo questo viaggio. Quando ne crei un altro, lo ritrovi qui.';

  @override
  String get homeTripsError => 'Impossibile caricare i viaggi. Riprova più tardi.';

  @override
  String get tripHomeBefore => 'Prima del viaggio';

  @override
  String get tripHomeDuring => 'Durante il viaggio';

  @override
  String get tripHomeAfter => 'Dopo il viaggio';

  @override
  String get tripHomeCountdownTitle => 'Conto alla rovescia';

  @override
  String tripHomeDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count giorni',
      one: 'Manca 1 giorno',
      zero: 'Si parte oggi',
    );
    return '$_temp0';
  }

  @override
  String get tripHomeDuringTitle => 'Oggi';

  @override
  String get tripHomeAfterTitle => 'Viaggio concluso';

  @override
  String tripHomeEnded(String day) {
    return 'Finito il $day';
  }

  @override
  String get tripHomeReadyTitle => 'Sei pronto?';

  @override
  String get tripCloseTitle => 'Chiudi il viaggio';

  @override
  String tripCloseBackSince(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'tornato da $days giorni',
      one: 'tornato da 1 giorno',
      zero: 'tornato oggi',
    );
    return '$_temp0';
  }

  @override
  String get tripCloseHikari => 'Bentornato! Quattro cose e il viaggio è archiviato per bene.';

  @override
  String get tripCloseAccounts => 'Conti chiusi';

  @override
  String get tripCloseAccountsHint => 'Controlla che nessuno debba niente';

  @override
  String get tripCloseRate => 'Dai un voto ai posti';

  @override
  String get tripCloseRateHint => 'Ristoranti provati e luoghi visitati';

  @override
  String get tripCloseFolder => 'Cartella dei ricordi';

  @override
  String get tripCloseFolderHint => 'Aggiungi il link alle foto condivise';

  @override
  String get tripCloseReport => 'Esporta il report';

  @override
  String get tripCloseReportHint => 'PDF di tutto il viaggio, da tenere';

  @override
  String get tripCloseFooter => 'Quando hai finito il viaggio passa in \"Archivio\" (sempre consultabile).';

  @override
  String get tripCloseArchive => 'Archivia il viaggio';

  @override
  String get tripCloseOpenHint => 'Quattro passi per archiviarlo';

  @override
  String get tripHomeDirections => 'Indicazioni';

  @override
  String tripHomeAtHome(String time) {
    return 'A casa $time';
  }

  @override
  String get tripHomeConvert => 'Converti';

  @override
  String get tripHomeEmergencies => 'Emergenze';

  @override
  String get tripHomeReadiness => 'Prontezza';

  @override
  String tripHomeReadyOf(int done, int total) {
    return '$done di $total';
  }

  @override
  String get tripHomePreparing => 'In preparazione';

  @override
  String get tripHomePhaseByDates => 'la fase cambia da sola con le date';

  @override
  String tripHomeDaysLeftLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni mancanti',
      one: 'giorno mancante',
    );
    return '$_temp0';
  }

  @override
  String get tripHomeBucketIdeas => 'idee in bucket';

  @override
  String get tripHomeReadyPercent => 'prontezza';

  @override
  String get tripHomeReadyStays => 'Un alloggio per ogni notte';

  @override
  String tripHomeReadyStaysMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notti senza alloggio',
      one: '1 notte senza alloggio',
    );
    return '$_temp0';
  }

  @override
  String get tripHomeReadyOutbound => 'Trasporto di andata';

  @override
  String get tripHomeReadyReturn => 'Trasporto di ritorno';

  @override
  String get tripHomeReadyPacking => 'Valigia completata';

  @override
  String get tripHomeReadyBudget => 'Budget personale impostato';

  @override
  String get tripHomeDeadlinesTitle => 'Prossime scadenze';

  @override
  String tripHomeBookBy(String day, String name) {
    return '$day · da prenotare: $name';
  }

  @override
  String tripHomeFreeCancel(String day, String name) {
    return '$day · cancellazione gratuita: $name';
  }

  @override
  String tripHomeCheckIn(String day, String name) {
    return '$day · apre il check-in online: $name';
  }

  @override
  String get tripHomePackingTitle => 'Valigia';

  @override
  String get tripHomeTodayTitle => 'Oggi';

  @override
  String get tripHomeTodayEmpty => 'Niente in programma per oggi.';

  @override
  String tripHomeTodayCheckIn(String name) {
    return 'Check-in: $name';
  }

  @override
  String tripHomeTodayCheckOut(String name) {
    return 'Check-out: $name';
  }

  @override
  String tripHomeNext(String time, String name) {
    return 'Prossimo alle $time: $name';
  }

  @override
  String get tripHomePlaceTitle => 'Sul posto';

  @override
  String tripHomeLocalTime(String time, String zone) {
    return 'Ora locale $time ($zone)';
  }

  @override
  String get tripHomeQuickTitle => 'Azioni rapide';

  @override
  String get tripHomeAddExpense => 'Aggiungi spesa';

  @override
  String get tripHomeAddNote => 'Aggiungi nota';

  @override
  String get tripHomeWeatherToday => 'Meteo di oggi';

  @override
  String tripHomeWeatherStart(String day) {
    return 'Meteo alla partenza ($day)';
  }

  @override
  String get tripHomeSpentTitle => 'Spese';

  @override
  String tripHomeSpentSoFar(String amount) {
    return 'Finora: $amount';
  }

  @override
  String tripHomeSpentToday(String amount) {
    return 'Oggi: $amount';
  }

  @override
  String get tripHomeDebtsTitle => 'Debiti aperti';

  @override
  String get tripHomeDebtsAfter => 'Conti da saldare';

  @override
  String get tripHomeDebtsNone => 'Nessun conto in sospeso.';

  @override
  String tripHomeYouOwe(String name) {
    return 'Devi a $name';
  }

  @override
  String tripHomeOwesYou(String name) {
    return '$name ti deve';
  }

  @override
  String get bucketLinkOpenFailed => 'Impossibile aprire il link. Puoi copiarlo e aprirlo nel browser.';

  @override
  String get bucketDeleteRequestBody => 'Stai per proporre l’eliminazione di questa idea. Non sarà rimossa subito: servirà la revisione dell\'Organizzatore.';

  @override
  String get bucketFindPlaceHint => 'Trova un luogo su Google Maps oppure inserisci i dati manualmente.';

  @override
  String get bucketCheckFields => 'Controlla campi obbligatori, durata e link (massimo 20 URL validi).';

  @override
  String get bucketNoDuplicateCreated => 'Non è stata creata una seconda idea. Puoi cambiare il nome o scegliere un luogo diverso.';

  @override
  String bucketProposedDeletions(int count) {
    return 'Idee con eliminazione proposta: $count';
  }

  @override
  String bucketDeleteForever(String name) {
    return 'L’idea \"$name\" e i suoi voti saranno eliminati per sempre.';
  }

  @override
  String bucketTotalLoaded(int total, int loaded) {
    return '$loaded di $total idee mostrate';
  }

  @override
  String get bucketLoadFailed => 'Errore nel caricamento. Riprova.';

  @override
  String get bucketCouldNotOpenGoogle => 'Impossibile aprire Google Maps.';

  @override
  String get bucketEditActivity => 'Modifica idea';

  @override
  String get bucketGroup => 'Gruppo';

  @override
  String get bucketVotes => 'voti';

  @override
  String bucketVotedOf(int count, int total) {
    return '$count di $total hanno votato';
  }

  @override
  String get bucketAllVoted => 'Tutti hanno votato';

  @override
  String bucketMissingVotes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mancano $count voti',
      one: 'Manca 1 voto',
    );
    return '$_temp0';
  }

  @override
  String get bucketOpenLink => 'Apri link';

  @override
  String get bucketTheLinkIsInvalid => 'Il link non è valido.';

  @override
  String get bucketCopyLink => 'Copia link';

  @override
  String get bucketYourPriority => 'La tua priorità';

  @override
  String get bucketNoVotes => 'Nessun voto';

  @override
  String get bucketAverage => 'Media';

  @override
  String get bucketEveryoneHasVoted => 'Tutti hanno votato';

  @override
  String get bucketWaitingForOtherTravelers => 'In attesa degli altri viaggiatori';

  @override
  String get bucketAddToItinerary => 'Aggiungi all\'itinerario';

  @override
  String get bucketRequestDeletion => 'Richiedere l’eliminazione?';

  @override
  String get bucketCancel => 'Annulla';

  @override
  String get bucketContinue => 'Continua';

  @override
  String get bucketConfirmTheRequest => 'Conferma la richiesta';

  @override
  String get bucketTypeDeleteToConfirm => 'Scrivi ELIMINA per confermare.';

  @override
  String get bucketDelete => 'ELIMINA';

  @override
  String get bucketSendRequest => 'Invia richiesta';

  @override
  String get bucketRequestSentTheActivity => 'Richiesta inviata. L’idea resta visibile in attesa di revisione.';

  @override
  String get bucketRequestFailedOrAlready => 'Richiesta non riuscita o già presente. Verifica le autorizzazioni.';

  @override
  String get bucketUnableToSaveThe => 'Impossibile salvare l’idea. Riprova.';

  @override
  String get bucketThisActivityAlreadyExists => 'Questa idea è già nella Bucket list.';

  @override
  String get bucketSignInToSave => 'Accedi al tuo account per salvare l’idea.';

  @override
  String get bucketYouDoNotHave => 'Non hai il permesso di creare questa idea.';

  @override
  String get bucketThisActivityNoLonger => 'L’idea non esiste più. Aggiorna la Bucket list.';

  @override
  String get bucketTheActivityWasChanged => 'L’idea è stata modificata altrove. Aggiorna la Bucket list.';

  @override
  String get bucketSomeProtectedActivityInformation => 'Alcuni dati protetti dell’idea non possono essere modificati.';

  @override
  String get bucketSearchUnavailablePleaseRetry => 'Ricerca non disponibile. Riprova.';

  @override
  String get bucketUnableToLoadThis => 'Impossibile caricare questo luogo.';

  @override
  String get bucketNewActivity => 'Nuova idea';

  @override
  String get bucketAddV2 => 'Aggiungi idea';

  @override
  String get bucketEmptyV2 => 'Nessuna idea per ora. Aggiungi la prima cosa che vorresti fare.';

  @override
  String get bucketMyVoteV2 => 'Il mio voto';

  @override
  String get bucketGroupPriorityV2 => 'Priorità del gruppo';

  @override
  String bucketPanelMyVote(String level) {
    return 'Il tuo voto: $level';
  }

  @override
  String bucketPanelGroup(String level) {
    return 'Priorità del gruppo: $level';
  }

  @override
  String sectionsSummaryBucketV2(int count, int members, int toVote) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count idee',
      one: '1 idea',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members viaggiatori',
      one: '1 viaggiatore',
    );
    return '$_temp0 · $_temp1 · $toVote da votare per te';
  }

  @override
  String get bucketFindAPlace => 'Cerca un luogo';

  @override
  String get bucketSearchPlaces => 'Cerca un luogo';

  @override
  String get bucketSearch => 'Cerca';

  @override
  String get bucketGoogleMapsPlaceLinked => 'Luogo Google Maps collegato';

  @override
  String get bucketRemovePlace => 'Rimuovi luogo';

  @override
  String get bucketOpenMap => 'Apri mappa';

  @override
  String get bucketActivityDetails => 'Dettagli dell’idea';

  @override
  String get bucketActivityName => 'Nome dell\'idea *';

  @override
  String get bucketCityArea => 'Città / area *';

  @override
  String get bucketCountry => 'Paese *';

  @override
  String get bucketCategory => 'Categoria';

  @override
  String get bucketCustomCategoryOptional => 'Categoria personalizzata (facoltativa)';

  @override
  String get bucketDurationInMinutesOptional => 'Durata in minuti (facoltativa)';

  @override
  String get bucketUsefulLinks => 'Link utili';

  @override
  String get bucketLink => 'Link';

  @override
  String get bucketRemoveLink => 'Rimuovi link';

  @override
  String get bucketAddALink => 'Aggiungi un link';

  @override
  String get bucketNotesAndInformation => 'Note personali e informazioni';

  @override
  String get bucketNotes => 'Note';

  @override
  String get bucketDelete2 => 'Elimina';

  @override
  String get bucketActivityAlreadyExists => 'Idea già presente';

  @override
  String get bucketContinueEditing => 'Continua a modificare';

  @override
  String get bucketOpenExistingActivity => 'Apri l\'idea che c\'è già';

  @override
  String get bucketSaving => 'Salvataggio...';

  @override
  String get bucketSave => 'Salva';

  @override
  String get bucketAttraction => 'Attrazione';

  @override
  String get bucketArea => 'Zona';

  @override
  String get bucketCity => 'Città';

  @override
  String get bucketExperience => 'Esperienza';

  @override
  String get bucketEvent => 'Evento';

  @override
  String get bucketOther => 'Altro';

  @override
  String get bucketRequestsToReview => 'Richieste da gestire';

  @override
  String get bucketDeletionRequests => 'Richieste di eliminazione';

  @override
  String get bucketNoReasonProvided => 'Nessuna motivazione';

  @override
  String get bucketReject => 'Rifiuta';

  @override
  String get bucketApprove => 'Approva';

  @override
  String get bucketDeletePermanently => 'Eliminare definitivamente?';

  @override
  String get bucketRejectTheRequest => 'Rifiutare la richiesta?';

  @override
  String get bucketTheActivityWillRemain => 'L’idea resterà nella Bucket list.';

  @override
  String get bucketDeletePermanently2 => 'Elimina definitivamente';

  @override
  String get bucketConfirmRejection => 'Conferma rifiuto';

  @override
  String get bucketActivityDeleted => 'Idea eliminata.';

  @override
  String get bucketRequestRejected => 'Richiesta rifiutata.';

  @override
  String get bucketOperationNotCompletedRefresh => 'Operazione non completata. Aggiorna e riprova.';

  @override
  String get bucketEdit => 'Modifica';

  @override
  String get bucketSearchActivityCityCategory => 'Cerca idea, città, categoria...';

  @override
  String get bucketLoadingActivities => 'Caricamento idee...';

  @override
  String get bucketAll => 'Tutte';

  @override
  String get bucketPriority => 'Priorità';

  @override
  String get bucketVotes2 => 'Votazioni';

  @override
  String get bucketComplete => 'Complete';

  @override
  String get bucketPending => 'In attesa';

  @override
  String get bucketMyVote => 'Il mio voto';

  @override
  String get bucketVoted => 'Già votate';

  @override
  String get bucketToVote => 'Da votare';

  @override
  String get bucketSort => 'Ordina';

  @override
  String get bucketGroupPriority => 'Priorità gruppo';

  @override
  String get bucketAverageVote => 'Media voti';

  @override
  String get bucketVoters => 'Votanti';

  @override
  String get bucketName => 'Nome';

  @override
  String get bucketCreationDate => 'Data creazione';

  @override
  String get bucketSortDirection => 'Direzione ordinamento';

  @override
  String get bucketAscending => 'Crescente ↑';

  @override
  String get bucketDescending => 'Decrescente ↓';

  @override
  String get bucketResetFiltersAndSorting => 'Resetta filtri e ordinamento';

  @override
  String get bucketRefresh => 'Aggiorna';

  @override
  String get bucketFiltersAndSorting => 'Filtri e ordinamento';

  @override
  String get bucketCards => 'Card';

  @override
  String get bucketList => 'Elenco';

  @override
  String get bucketDetails => 'Dettagli';

  @override
  String get bucketCountingActivities => 'Conteggio idee…';

  @override
  String get bucketFiltersApplyToLoaded => 'I filtri valgono per le idee già mostrate: scorri per vederne altre.';

  @override
  String get bucketNoResults => 'Nessun risultato.';

  @override
  String get bucketLoadMoreActivities => 'Carica altre idee';

  @override
  String get bucketThisGoogleMapsPlace => 'Questo luogo Google Maps è già nella Bucket List.';

  @override
  String get bucketAnActivityWithThe => 'Un’idea con lo stesso nome e città è già presente.';

  @override
  String get bucketVoteNotSavedPlease => 'Voto non salvato. Riprova.';

  @override
  String get sectionsContact => 'Contatta';

  @override
  String sectionsContactTitle(String name) {
    return 'Contatta $name';
  }

  @override
  String get sectionsExpense => 'Spesa';

  @override
  String get sectionsExpenseCreate => 'Crea spesa';

  @override
  String get sectionsExpenseLinkExisting => 'Collega spesa esistente';

  @override
  String get sectionsExpenseView => 'Vedi spesa';

  @override
  String get sectionsExpenseLinked => 'Spesa collegata.';

  @override
  String sectionsExpenseSplitCount(int count) {
    return 'divisa fra $count persone';
  }

  @override
  String get sectionsExpenseLinkError => 'Spesa creata, ma non collegata: collegala con «Collega spesa esistente».';

  @override
  String get sectionsExpensePickTitle => 'Scegli una spesa condivisa';

  @override
  String get sectionsExpensePickEmpty => 'Non ci sono spese condivise da collegare.';

  @override
  String get sectionsExpenseLoadError => 'Impossibile caricare le spese.';

  @override
  String get sectionsExpenseNotVisible => 'Spesa collegata non visibile per te.';

  @override
  String sectionsExpenseLinkedTitle(String title) {
    return 'Spesa: $title';
  }

  @override
  String get sectionsDateNone => 'nessuna data';

  @override
  String get sectionsTimeNone => 'nessun orario';

  @override
  String get sectionsClear => 'Togli';

  @override
  String get sectionsCost => 'Costo previsto';

  @override
  String get sectionsCostCurrency => 'Valuta';

  @override
  String get sectionsCostHint => 'Facoltativo: sarà l\'importo di partenza di «Crea spesa».';

  @override
  String sectionsCostEstimated(String amount) {
    return 'Costo previsto: $amount';
  }

  @override
  String get sectionsAll => 'Tutti';

  @override
  String get sectionsUpcoming => 'Prossimi';

  @override
  String get sectionsPast => 'Passati';

  @override
  String get sectionsSortFirst => 'Dal primo';

  @override
  String get sectionsSortLast => 'Dall\'ultimo';

  @override
  String get sectionsNoMatch => 'Nessun elemento con questi filtri.';

  @override
  String get sectionsStatusToBook => 'Da prenotare';

  @override
  String get sectionsStatusBooked => 'Prenotato';

  @override
  String get sectionsStatusCancelled => 'Annullato';

  @override
  String get sectionsBlockStatus => 'Stato';

  @override
  String get sectionsBlockNotes => 'Note';

  @override
  String get sectionsBlockCost => 'Costo';

  @override
  String get sectionsNotes => 'Note';

  @override
  String get sectionsLink => 'Link';

  @override
  String get sectionsBookingCode => 'Codice di prenotazione';

  @override
  String sectionsBookingCodeValue(String code) {
    return 'Codice: $code';
  }

  @override
  String get sectionsFormerMember => 'Ex viaggiatore';

  @override
  String sectionsErrRequired(String field) {
    return 'Compila il campo «$field».';
  }

  @override
  String sectionsErrTooLong(int max) {
    return 'Testo troppo lungo (massimo $max caratteri).';
  }

  @override
  String get sectionsErrLink => 'Il link deve iniziare con http:// o https:// e non contenere spazi.';

  @override
  String get sectionsErrCost => 'Costo previsto non valido: scrivi un importo maggiore di zero nel formato della valuta.';

  @override
  String get sectionsErrMembers => 'Al massimo 50 viaggiatori.';

  @override
  String get sectionsErrExpense => 'Spesa collegata non valida.';

  @override
  String get sectionsErrPlace => 'Luogo non valido.';

  @override
  String get transportAdd => 'Aggiungi trasporto';

  @override
  String get transportEmpty => 'Nessun trasporto ancora: aggiungi voli, treni, bus, traghetti, noleggi e transfer del viaggio.';

  @override
  String get transportEditorNewTitle => 'Nuovo trasporto';

  @override
  String get transportEditorEditTitle => 'Modifica trasporto';

  @override
  String get transportTypeFlight => 'Volo';

  @override
  String get transportTypeTrain => 'Treno';

  @override
  String get transportTypeBus => 'Bus';

  @override
  String get transportTypeFerry => 'Traghetto';

  @override
  String get transportTypeCarRental => 'Noleggio auto';

  @override
  String get transportTypeTransfer => 'Transfer';

  @override
  String get transportTypeOther => 'Altro';

  @override
  String get transportBlockType => 'Tipo e stato';

  @override
  String get transportBlockRoute => 'Da / a';

  @override
  String get transportBlockTimes => 'Partenza e arrivo';

  @override
  String get transportBlockService => 'Compagnia, posti e passeggeri';

  @override
  String get transportBlockBooking => 'Prenotazione';

  @override
  String get transportFrom => 'Da (luogo di partenza)';

  @override
  String get transportTo => 'A (luogo di arrivo)';

  @override
  String get transportDepartureDay => 'Giorno di partenza';

  @override
  String get transportDepartureTime => 'Ora di partenza';

  @override
  String get transportArrivalDay => 'Giorno di arrivo';

  @override
  String get transportArrivalTime => 'Ora di arrivo';

  @override
  String get transportTimeZone => 'Fuso orario';

  @override
  String get transportTimeZoneNone => 'Non indicato';

  @override
  String get transportCarrier => 'Compagnia';

  @override
  String get transportNumber => 'Numero (volo, treno…)';

  @override
  String get transportPassengers => 'Passeggeri';

  @override
  String get transportBookedVia => 'Prenotato su';

  @override
  String get transportBookingLink => 'Link della prenotazione';

  @override
  String transportDuration(String duration) {
    return 'Durata: $duration';
  }

  @override
  String transportSeatsValue(String seats) {
    return 'Posti: $seats';
  }

  @override
  String get transportStops => 'Scali';

  @override
  String get transportStopsNone => 'Nessuno scalo';

  @override
  String transportStopNumber(int number) {
    return 'Scalo $number';
  }

  @override
  String get transportStopPlace => 'Luogo dello scalo';

  @override
  String get transportStopAdd => 'Aggiungi scalo';

  @override
  String get transportStopRemove => 'Togli scalo';

  @override
  String transportStopsValue(String stops) {
    return 'Scali: $stops';
  }

  @override
  String transportBookedViaValue(String name) {
    return 'Prenotato su $name';
  }

  @override
  String transportPassengersValue(String names) {
    return 'Passeggeri: $names';
  }

  @override
  String transportWarningTight(int minutes, String first, String second) {
    return 'Coincidenza stretta: $minutes min tra «$first» e «$second».';
  }

  @override
  String transportWarningOverlap(String first, String second) {
    return '«$first» arriva dopo la partenza di «$second».';
  }

  @override
  String get transportWarningHint => 'Solo un avviso: controlla orari e fusi orari.';

  @override
  String get transportErrArrival => 'L\'arrivo non può essere prima della partenza.';

  @override
  String get transportErrTime => 'Orario non valido.';

  @override
  String get transportErrTimeZone => 'Fuso orario non valido.';

  @override
  String get reservationAdd => 'Aggiungi prenotazione';

  @override
  String get pasteTitle => 'Incolla una conferma';

  @override
  String get pasteButton => 'Incolla una conferma (testo)';

  @override
  String get pasteIntro => 'Incolla il testo della mail di conferma. Leggiamo date, orari e codici: tu controlli e salvi. Niente AI, niente invii esterni.';

  @override
  String get pasteField => 'Testo della conferma';

  @override
  String get pasteFound => 'Trovato:';

  @override
  String pasteFlights(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voli',
      one: '1 volo',
    );
    return '$_temp0';
  }

  @override
  String pasteCode(String code) {
    return 'codice $code';
  }

  @override
  String pasteGoesTo(String section) {
    return 'Va in $section.';
  }

  @override
  String get pasteNothing => 'Non trovo date, orari o codici: puoi compilare a mano.';

  @override
  String get pasteSave => 'Controlla e salva';

  @override
  String get pasteHikari => 'Ti spiego come si fa: cinque passi e hai finito.';

  @override
  String get pasteIntroV2 => 'Incolla la mail di conferma o carica il PDF. Leggiamo date, orari e codici: tu controlli e salvi. Niente AI, niente invii esterni.';

  @override
  String get pasteStep1 => 'Apri la mail di conferma (Booking, compagnia aerea, ecc.).';

  @override
  String get pasteStep2 => 'Seleziona tutto il testo della mail (computer: Ctrl+A; telefono: tieni premuto > Seleziona tutto).';

  @override
  String get pasteStep3 => 'Copia (Ctrl+C oppure Copia).';

  @override
  String get pasteStep4 => 'Torna qui e incolla nel riquadro (Ctrl+V, tieni premuto > Incolla, oppure il pulsante Incolla).';

  @override
  String get pasteStep5 => 'Tocca \"Controlla e salva\": vedi i campi trovati e li correggi prima di salvare.';

  @override
  String get pasteExampleTitle => 'Esempio di cosa leggiamo';

  @override
  String get pasteExample => 'Booking ref: XK7P2Q\nAY1772 VCE 10:40 → HEL 14:45\nAY61 HEL 17:25 → HND 08:45+1';

  @override
  String get pasteFromClipboard => 'Incolla';

  @override
  String get pasteClipboardEmpty => 'Il browser non mi fa leggere gli appunti: usa Ctrl+V o tieni premuto > Incolla.';

  @override
  String get pastePdf => 'Carica un PDF';

  @override
  String get pastePdfNothing => 'Non riesco a leggere il testo di questo PDF: aprilo, copia il testo e incollalo qui.';

  @override
  String get noteAutoBadge => 'Automatica';

  @override
  String get noteAutoTaxiTitle => 'Indirizzi per il taxi';

  @override
  String get noteAutoTaxiSource => 'Si aggiorna da sola · dagli Alloggi';

  @override
  String get noteAutoEmergencyTitle => 'Numeri di emergenza';

  @override
  String get noteAutoEmergencySource => 'Si aggiorna da sola · dal paese del viaggio';

  @override
  String get noteAddEmpty => 'Nota vuota';

  @override
  String get noteAddEmptyHint => 'Scrivi tu titolo e testo';

  @override
  String get noteAddTemplate => 'Da modello';

  @override
  String get noteAddTemplateHint => 'Info utili, frasi, contatti, cose da fare';

  @override
  String get sectionsViewLine => 'Linea';

  @override
  String transportLineStops(int count, String place) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count scali',
      one: '1 scalo a $place',
      zero: 'diretto',
    );
    return '$_temp0';
  }

  @override
  String transportLineCode(String code) {
    return 'Codice $code';
  }

  @override
  String get transportLineOutbound => 'Andata';

  @override
  String get transportLineReturn => 'Ritorno';

  @override
  String get pasteHintShort => 'Dalla mail: date, orari e codici, senza AI';

  @override
  String get reservationEmpty => 'Nessuna prenotazione ancora: aggiungi biglietti, ingressi, tour ed escursioni.';

  @override
  String get reservationEditorNewTitle => 'Nuova prenotazione';

  @override
  String get reservationEditorEditTitle => 'Modifica prenotazione';

  @override
  String get reservationCategoryTicket => 'Biglietto';

  @override
  String get reservationCategoryEntry => 'Ingresso';

  @override
  String get reservationCategoryTour => 'Tour';

  @override
  String get reservationCategoryExcursion => 'Escursione';

  @override
  String get reservationCategoryOther => 'Altro';

  @override
  String get reservationBlockMain => 'Nome, categoria e stato';

  @override
  String get reservationBlockWhenWhere => 'Quando e dove';

  @override
  String get reservationBlockBooking => 'Prenotazione e partecipanti';

  @override
  String get reservationName => 'Nome';

  @override
  String get reservationDay => 'Giorno';

  @override
  String get reservationTime => 'Ora';

  @override
  String get reservationPlace => 'Luogo';

  @override
  String get reservationLink => 'Link della prenotazione';

  @override
  String get reservationParticipants => 'Partecipanti';

  @override
  String get reservationPolicy => 'Regole di cancellazione';

  @override
  String reservationParticipantsValue(String names) {
    return 'Partecipanti: $names';
  }

  @override
  String reservationPolicyValue(String policy) {
    return 'Cancellazione: $policy';
  }

  @override
  String get restaurantAdd => 'Aggiungi ristorante';

  @override
  String get restaurantEmpty => 'Nessun ristorante ancora: aggiungi i posti dove mangiare e votali insieme.';

  @override
  String get restaurantEditorNewTitle => 'Nuovo ristorante';

  @override
  String get restaurantEditorEditTitle => 'Modifica ristorante';

  @override
  String get restaurantStatusToTry => 'Da provare';

  @override
  String get restaurantStatusBooked => 'Prenotato';

  @override
  String get restaurantStatusTried => 'Provato';

  @override
  String get restaurantBlockPlace => 'Ristorante';

  @override
  String get restaurantBlockKind => 'Stato, cucina e prezzo';

  @override
  String get restaurantBlockReservation => 'Prenotazione';

  @override
  String get restaurantName => 'Nome del ristorante';

  @override
  String get restaurantPhone => 'Telefono';

  @override
  String get restaurantWebsite => 'Sito';

  @override
  String get restaurantCuisine => 'Cucina (es. ramen, sushi)';

  @override
  String get restaurantParty => 'Persone';

  @override
  String restaurantPartyValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String restaurantVotesTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voti',
      one: '1 voto',
      zero: 'Nessun voto: scegli il tuo',
    );
    return '$_temp0';
  }

  @override
  String get restaurantSortVotes => 'Più votati';

  @override
  String get restaurantSortName => 'Per nome';

  @override
  String get restaurantSortDate => 'Per prenotazione';

  @override
  String get restaurantErrPhone => 'Telefono non valido: usa cifre, spazi e + ( ) . / -';

  @override
  String get restaurantErrParty => 'Persone: scrivi un numero da 1 a 100.';

  @override
  String get savedPlaceAdd => 'Salva un luogo';

  @override
  String get savedPlaceEmpty => 'Nessun luogo salvato: cercalo su Google o incolla un link di Google Maps.';

  @override
  String get savedPlaceEditorNewTitle => 'Nuovo luogo salvato';

  @override
  String get savedPlaceEditorEditTitle => 'Modifica luogo salvato';

  @override
  String get savedPlaceBlockPlace => 'Luogo';

  @override
  String get savedPlaceBlockCategory => 'Categoria e note';

  @override
  String get savedPlaceName => 'Nome del luogo';

  @override
  String get savedPlaceMapsLink => 'Link di Google Maps';

  @override
  String get savedPlaceMapsLinkHint => 'Facoltativo: incollando il link si ricavano nome e posizione quando ci sono.';

  @override
  String savedPlaceAddedBy(String name) {
    return 'Aggiunto da $name';
  }

  @override
  String get savedPlaceCategorySight => 'Da vedere';

  @override
  String get savedPlaceCategoryFood => 'Mangiare';

  @override
  String get savedPlaceCategoryShopping => 'Shopping';

  @override
  String get savedPlaceCategoryNature => 'Natura';

  @override
  String get savedPlaceCategoryNightlife => 'Vita notturna';

  @override
  String get savedPlaceCategoryOther => 'Altro';

  @override
  String get savedPlaceBlockVisit => 'Visita';

  @override
  String get savedPlacePriority => 'Priorità';

  @override
  String get savedPlaceVisited => 'Visitato';

  @override
  String get savedPlaceDay => 'Giorno previsto';

  @override
  String get savedPlaceArea => 'Zona';

  @override
  String get savedPlaceAreaHint => 'Quartiere o zona, per raggruppare i luoghi vicini.';

  @override
  String get savedPlaceMinutes => 'Tempo di visita (minuti)';

  @override
  String get savedPlaceEntryPrice => 'Prezzo d\'ingresso a persona';

  @override
  String get savedPlaceTickets => 'Link dei biglietti';

  @override
  String get savedPlaceErrMinutes => 'Tempo di visita: da 1 a 1440 minuti.';

  @override
  String get savedPlaceNoArea => 'Senza zona';

  @override
  String get savedPlaceNoDay => 'Senza giorno';

  @override
  String get savedPlaceFilterTodo => 'Da visitare';

  @override
  String get savedPlaceFilterDone => 'Visitati';

  @override
  String get savedPlaceSortPriority => 'Priorità';

  @override
  String get savedPlaceGroupArea => 'Per zona';

  @override
  String get savedPlaceGroupDay => 'Per giorno';

  @override
  String savedPlaceMinutesValue(String value) {
    return 'Visita: $value';
  }

  @override
  String savedPlaceEntryPriceValue(String value) {
    return 'Ingresso: $value a persona';
  }

  @override
  String savedPlaceMinutesShort(int count) {
    return '$count min';
  }

  @override
  String savedPlaceHoursShort(int count) {
    return '$count h';
  }

  @override
  String get noteAdd => 'Nuova nota';

  @override
  String get noteEmpty => 'Nessuna nota: scrivi appunti, checklist o le info utili del viaggio.';

  @override
  String get noteEditorNewTitle => 'Nuova nota';

  @override
  String get noteEditorEditTitle => 'Modifica nota';

  @override
  String get noteBlockText => 'Nota';

  @override
  String get noteBlockChecklist => 'Checklist';

  @override
  String get noteTitle => 'Titolo';

  @override
  String get noteBody => 'Testo';

  @override
  String get noteShared => 'Condivisa';

  @override
  String get notePrivate => 'Privata';

  @override
  String get notePinned => 'Fissata';

  @override
  String get notePrivateSwitch => 'Nota privata';

  @override
  String get notePrivateHint => 'La legge solo chi l\'ha scritta; gli altri viaggiatori non la vedono.';

  @override
  String get notePinnedSwitch => 'Fissa in alto';

  @override
  String get noteItemHint => 'Voce della checklist';

  @override
  String get noteItemAdd => 'Aggiungi voce';

  @override
  String noteChecklistProgress(int done, int total) {
    return '$done di $total fatte';
  }

  @override
  String get noteTemplateUseful => 'Usa il modello «Info utili»';

  @override
  String get noteTemplateUsefulTitle => 'Info utili';

  @override
  String get noteTemplateUsefulBody => 'Wi-Fi (nome rete): \nPassword Wi-Fi: \nIndirizzo dell\'alloggio: \nNumero di emergenza: 112\nAmbasciata o consolato: \nAssicurazione di viaggio: \nTaxi: ';

  @override
  String get noteErrChecklist => 'La checklist può avere al massimo 100 voci.';

  @override
  String get noteTemplatePhrases => 'Usa il modello «Frasi utili»';

  @override
  String get noteTemplatePhrasesTitle => 'Frasi utili';

  @override
  String get noteTemplatePhrasesBody => '# Frasi utili\n- Ciao / Buongiorno: \n- Grazie: \n- Scusi: \n- Quanto costa?: \n- Dov\'è il bagno?: \n- Il conto, per favore: \n- Sono allergico a: \n- Aiuto!: ';

  @override
  String get noteTemplateContacts => 'Usa il modello «Contatti»';

  @override
  String get noteTemplateContactsTitle => 'Contatti';

  @override
  String get noteTemplateContactsBody => '# Contatti\n- Emergenze: 112\n- Ambasciata o consolato: \n- Alloggio: \n- Assicurazione di viaggio: \n- Compagnia aerea: \n- Taxi: \n- Contatto a casa: ';

  @override
  String get noteFormatTitle => 'Titolo (riga che inizia con #)';

  @override
  String get noteFormatList => 'Elenco puntato';

  @override
  String get noteFormatBold => 'Grassetto';

  @override
  String get noteBlockLink => 'Collegata a';

  @override
  String get noteLinkNone => 'Nessun elemento collegato';

  @override
  String get noteLinkPick => 'Collega';

  @override
  String get noteLinkRemove => 'Togli il collegamento';

  @override
  String get noteLinkEmpty => 'Nessun alloggio, trasporto, prenotazione, ristorante o luogo nel viaggio.';

  @override
  String noteLinkedTo(String name, String section) {
    return 'Collegata a $name ($section)';
  }

  @override
  String get shoppingTabItems => 'Acquisti';

  @override
  String get shoppingTabPacking => 'Valigia';

  @override
  String get shoppingAdd => 'Aggiungi acquisto';

  @override
  String get shoppingEmpty => 'Niente da comprare per ora: aggiungi regali, souvenir e cose che servono.';

  @override
  String get shoppingEditorNewTitle => 'Nuovo acquisto';

  @override
  String get shoppingEditorEditTitle => 'Modifica acquisto';

  @override
  String get shoppingBlockItem => 'Cosa e per chi';

  @override
  String get shoppingName => 'Cosa';

  @override
  String get shoppingFor => 'Per chi';

  @override
  String shoppingForValue(String name) {
    return 'Per $name';
  }

  @override
  String get shoppingForText => 'Per chi (scritto da te)';

  @override
  String get shoppingForTextHint => 'Anche qualcuno che non viaggia, es. «Nonna».';

  @override
  String get shoppingPriority => 'Priorità';

  @override
  String shoppingBoughtBy(String name) {
    return 'Comprato da $name';
  }

  @override
  String get shoppingWhere => 'Dove (negozio o zona)';

  @override
  String get shoppingBought => 'Comprato';

  @override
  String get shoppingToBuy => 'Da comprare';

  @override
  String get shoppingBudget => 'Budget stimato';

  @override
  String get shoppingPrice => 'Prezzo reale';

  @override
  String shoppingBudgetValue(String amount) {
    return 'Budget stimato: $amount';
  }

  @override
  String shoppingPriceValue(String amount) {
    return 'Prezzo reale: $amount';
  }

  @override
  String get packingAdd => 'Aggiungi alla valigia';

  @override
  String get packingEmpty => 'La lista valigia è vuota: aggiungi cosa portare, per persona o per tutti.';

  @override
  String get packingEditorNewTitle => 'Nuova voce della valigia';

  @override
  String get packingEditorEditTitle => 'Modifica voce della valigia';

  @override
  String get packingBlockItem => 'Cosa portare';

  @override
  String get packingFor => 'Per chi (nessuno = per tutti)';

  @override
  String get packingForEveryone => 'Per tutti';

  @override
  String get packingQuantity => 'Quantità';

  @override
  String get packingPacked => 'In valigia';

  @override
  String get packingToPack => 'Da mettere';

  @override
  String get packingErrQuantity => 'Quantità: scrivi un numero da 1 a 99.';

  @override
  String get memoryAdd => 'Nuovo ricordo';

  @override
  String get memoryEmpty => 'Nessun ricordo ancora: scrivi il diario di ogni giorno o collega l\'album delle foto.';

  @override
  String get memoryEditorNewTitle => 'Nuovo ricordo';

  @override
  String get memoryEditorEditTitle => 'Modifica ricordo';

  @override
  String get memoryBlockKind => 'Tipo di ricordo';

  @override
  String get memoryDiary => 'Diario del giorno';

  @override
  String get memoryAlbum => 'Album';

  @override
  String get memoryViewDiary => 'Diario';

  @override
  String get memoryViewPhotos => 'Foto';

  @override
  String get memoryOpenDrive => 'Apri la cartella Drive';

  @override
  String get memoryEveningKicker => 'Durante il viaggio · ogni sera';

  @override
  String get memoryEveningTitle => 'Ricordo di oggi';

  @override
  String memoryEveningDay(int day, String date) {
    return 'Giorno $day · $date';
  }

  @override
  String get memoryEveningQuestion => 'Com\'è andata oggi?';

  @override
  String memoryEveningCount(int count, int max) {
    return '$count di $max caratteri';
  }

  @override
  String get memoryEveningRating => 'Voto della giornata';

  @override
  String get memoryEveningPhotos => 'Aggiungi foto (vanno nel Drive)';

  @override
  String get memoryEveningSave => 'Salva il ricordo';

  @override
  String get memoryDay => 'Giorno';

  @override
  String get memoryRating => 'Com\'è andata la giornata';

  @override
  String get memoryMoment => 'Il momento del giorno (una frase)';

  @override
  String get memoryText => 'Diario';

  @override
  String get memoryAlbumName => 'Nome dell\'album';

  @override
  String get memoryAlbumLink => 'Link all\'album';

  @override
  String get memoryAlbumHint => 'Le foto restano nel tuo servizio (Google Foto, iCloud…): qui si salva solo il link.';

  @override
  String get memoryOpenAlbum => 'Apri l\'album';

  @override
  String memoryWrittenBy(String name) {
    return 'Scritto da $name';
  }

  @override
  String get memoryErrDate => 'Scegli il giorno del diario.';

  @override
  String get budgetExportTitle => 'Esporta spese';

  @override
  String get budgetExportCsv => 'CSV per Excel';

  @override
  String get budgetExportPdf => 'PDF (stampa o salva come PDF)';

  @override
  String get budgetExportError => 'Esportazione non riuscita. Se si apre una nuova scheda, consenti i pop-up per questo sito.';

  @override
  String get budgetExportExpenseColumns => 'Data|Spesa|Categoria|Stato|Tipo|Totale|Valuta|Pagato da|Quote|Note';

  @override
  String get budgetExportRefundColumns => 'Rimborso della spesa|Da|A|Importo|Valuta|Stato';

  @override
  String get budgetExportTotalColumns => 'Valuta|Totale delle spese';

  @override
  String get budgetExportPersonColumns => 'Persona|Valuta|Quota|Pagato';

  @override
  String get budgetExportPlanned => 'Prevista';

  @override
  String get budgetExportOutstanding => 'Da pagare';

  @override
  String get budgetExportPaid => 'Pagata';

  @override
  String get budgetExportCancelled => 'Annullata';

  @override
  String get budgetExportPersonal => 'Personale';

  @override
  String get budgetExportShared => 'Condivisa';

  @override
  String get budgetExportPending => 'In attesa';

  @override
  String get budgetExportConfirmed => 'Confermato';

  @override
  String get budgetExportRejected => 'Rifiutato';

  @override
  String get budgetExportWrittenOff => 'Chiuso';

  @override
  String get uiEdit => 'Modifica';

  @override
  String get uiCancel => 'Annulla';

  @override
  String formatZone(String offset) {
    return 'fuso $offset';
  }

  @override
  String get glossBucketList => 'Bucket list';

  @override
  String get glossAudit => 'Registro modifiche';

  @override
  String get glossDebtsAndRefunds => 'Conti e rimborsi';

  @override
  String get glossDebtsTitle => 'Conti aperti';

  @override
  String get glossCfrWhy => 'Solo l’ispirazione per il Registro modifiche, non una norma per noi.';

  @override
  String get glossBucketExists => 'Questa idea è già nella Bucket list.';

  @override
  String get glossBucketGone => 'L’idea non esiste più. Aggiorna la Bucket list.';

  @override
  String get glossBucketChanged => 'L’idea è stata modificata altrove. Aggiorna la Bucket list.';

  @override
  String get glossBucketRemain => 'L’idea resterà nella Bucket list.';

  @override
  String get glossBucketPlaceExists => 'Questo luogo Google Maps è già nella Bucket list.';

  @override
  String get uiConfirmAgain => 'Sei sicuro? Questa azione non si può annullare.';

  @override
  String get uiConfirmYes => 'Sì, conferma';

  @override
  String get filtersTitle => 'Filtri';

  @override
  String filtersActive(int count) {
    return 'Filtri ($count)';
  }

  @override
  String filtersActiveDot(int count) {
    return 'Filtri · $count';
  }

  @override
  String filtersShown(int shown, int total) {
    return '$shown di $total';
  }

  @override
  String get filtersClear => 'Azzera filtri';

  @override
  String get filtersDone => 'Fatto';

  @override
  String get filtersSort => 'Ordine';

  @override
  String get sectionsFilterWhen => 'Periodo';

  @override
  String get sectionsFilterCategory => 'Categoria';

  @override
  String get sectionsFilterType => 'Tipo';

  @override
  String get restaurantFilterPrice => 'Fascia di prezzo';

  @override
  String get noteFilterVisibility => 'Visibilità';

  @override
  String get allergenGluten => 'Glutine';

  @override
  String get allergenCrustaceans => 'Crostacei';

  @override
  String get allergenEggs => 'Uova';

  @override
  String get allergenFish => 'Pesce';

  @override
  String get allergenPeanuts => 'Arachidi';

  @override
  String get allergenSoy => 'Soia';

  @override
  String get allergenMilk => 'Latte';

  @override
  String get allergenNuts => 'Frutta a guscio';

  @override
  String get allergenCelery => 'Sedano';

  @override
  String get allergenMustard => 'Senape';

  @override
  String get allergenSesame => 'Sesamo';

  @override
  String get allergenSulphites => 'Solfiti';

  @override
  String get allergenLupin => 'Lupini';

  @override
  String get allergenMolluscs => 'Molluschi';

  @override
  String get dietVegetarian => 'Vegetariano';

  @override
  String get dietVegan => 'Vegano';

  @override
  String get dietHalal => 'Halal';

  @override
  String get dietKosher => 'Kosher';

  @override
  String get dietGlutenFree => 'Senza glutine';

  @override
  String get restaurantBlockFood => 'Allergeni e dieta';

  @override
  String get restaurantAllergensHint => 'Allergeni da segnalare al ristorante (non si salvano allergie delle persone).';

  @override
  String get restaurantAllergenNotes => 'Nota sugli allergeni';

  @override
  String get restaurantDiets => 'Dieta';

  @override
  String restaurantAllergensValue(String list) {
    return 'Da segnalare: $list';
  }

  @override
  String get restaurantFilterAllergens => 'Allergeni da segnalare';

  @override
  String get restaurantFilterYes => 'Sì';

  @override
  String get restaurantFilterNo => 'No';

  @override
  String get restaurantTriedRating => 'Il voto di chi l\'ha provato';

  @override
  String get restaurantTriedNote => 'Com\'è stato';

  @override
  String get restaurantErrRating => 'Voto: da 1 a 5 stelle.';

  @override
  String get sectionsHours => 'Orari e prezzi';

  @override
  String get sectionsHoursNone => 'Google non ha orari per questo luogo.';

  @override
  String get sectionsHoursError => 'Non riesco a leggere gli orari ora. Riprova più tardi.';

  @override
  String get sectionsHoursSource => 'Orari e prezzi di Google, letti ora e non salvati: verificali sul sito del luogo.';

  @override
  String sectionsClosedDay(String date) {
    return 'Attenzione: il $date risulta chiuso.';
  }

  @override
  String sectionsClosedTime(String date, String time) {
    return 'Attenzione: il $date alle $time risulta chiuso.';
  }

  @override
  String sectionsGooglePrice(String range) {
    return 'Prezzo indicativo su Google: $range';
  }

  @override
  String sectionsGooglePriceConverted(String range) {
    return 'Circa $range al cambio di oggi';
  }

  @override
  String get placesPhotoOpen => 'Apri le foto';

  @override
  String get placesPhotoShow => 'Mostra foto';

  @override
  String get placesGoogleMark => 'Google Maps';

  @override
  String get tripMoreChecklists => 'Checklist';

  @override
  String get tripMoreChecklistsSubtitle => 'Valigia, documenti e cose da non dimenticare';

  @override
  String get checklistTitle => 'Checklist';

  @override
  String get checklistAdd => 'Nuova checklist';

  @override
  String get checklistEmpty => 'Nessuna checklist: parti da un modello pronto come la Valigia.';

  @override
  String get checklistTplPacking => 'Valigia';

  @override
  String get checklistTplDocuments => 'Documenti';

  @override
  String get checklistTplBeforeTrip => 'Prima di partire';

  @override
  String get checklistTplLeavingHome => 'Prima di uscire di casa';

  @override
  String get checklistTplHealth => 'Farmaci e igiene';

  @override
  String get checklistTplElectronics => 'Elettronica';

  @override
  String get checklistTplEmpty => 'Vuota';

  @override
  String get checklistCatClothes => 'Vestiti';

  @override
  String get checklistCatBathroom => 'Bagno';

  @override
  String get checklistCatAccessories => 'Accessori';

  @override
  String get checklistCatDocuments => 'Documenti';

  @override
  String get checklistCatTodo => 'Da fare';

  @override
  String get checklistCatHome => 'Casa';

  @override
  String get checklistCatMedicines => 'Farmaci';

  @override
  String get checklistCatHygiene => 'Igiene';

  @override
  String get checklistCatElectronics => 'Elettronica';

  @override
  String get checklistCatGeneral => 'Generale';

  @override
  String get checklistItemsClothes => 'Magliette|Pantaloni|Intimo|Calze|Pigiama|Felpa o maglione|Giacca|Scarpe comode';

  @override
  String get checklistItemsBathroom => 'Spazzolino e dentifricio|Deodorante|Shampoo|Crema solare|Pettine';

  @override
  String get checklistItemsAccessories => 'Occhiali da sole|Borraccia|Zaino da giorno|Ombrello';

  @override
  String get checklistItemsDocuments => 'Carta d\'identità o passaporto|Patente|Tessera sanitaria|Biglietti|Prenotazioni|Assicurazione di viaggio|Carte di pagamento|Contanti';

  @override
  String get checklistItemsBeforeTrip => 'Check-in online|Controllare la scadenza dei documenti|Avvisare la banca|Scaricare le mappe|Cambiare un po\' di valuta|Preparare la valigia|Salvare le prenotazioni';

  @override
  String get checklistItemsLeavingHome => 'Chiudere il gas|Spegnere le luci|Staccare le prese|Chiudere le finestre|Buttare la spazzatura|Annaffiare le piante|Chiudere a chiave';

  @override
  String get checklistItemsMedicines => 'Farmaci abituali|Antidolorifico|Cerotti|Disinfettante|Antistaminico';

  @override
  String get checklistItemsHygiene => 'Gel per le mani|Fazzoletti|Assorbenti';

  @override
  String get checklistItemsElectronics => 'Caricatore del telefono|Power bank|Adattatore per le prese|Cuffie|Cavi|Fotocamera';

  @override
  String get checklistTplAfterTrip => 'Dopo il viaggio';

  @override
  String get checklistItemsAfterTrip => 'Scaricare le foto nella cartella del viaggio|Saldare i conti|Lavare i vestiti|Scrivere i ricordi|Restituire quello che è stato prestato';

  @override
  String get checklistTplReturnPacking => 'Valigia del ritorno';

  @override
  String get checklistPhaseBefore => 'Prima';

  @override
  String get checklistPhaseAfter => 'Dopo';

  @override
  String get checklistBeforeColumn => 'Prima';

  @override
  String get checklistReturnColumn => 'Ritorno';

  @override
  String checklistMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ne mancano $count',
      one: 'Ne manca 1',
    );
    return '$_temp0';
  }

  @override
  String get checklistBoughtTitle => 'Comprati in viaggio · da Shopping';

  @override
  String get checklistReturnHint => 'Al ritorno ti mostro cosa avevi portato (colonna Prima) e ci aggiungo quello che hai comprato in viaggio.';

  @override
  String get checklistEditTitle => 'Modifica checklist';

  @override
  String get checklistTemplate => 'Parti da un modello';

  @override
  String get checklistBlockList => 'Lista';

  @override
  String get checklistPrivate => 'Lista personale';

  @override
  String get checklistPrivateHint => 'La vede solo chi l\'ha creata.';

  @override
  String get checklistPersonal => 'Personale';

  @override
  String checklistDoneOf(int done, int total) {
    return '$done su $total';
  }

  @override
  String checklistProgress(int done, int total, int percent) {
    return '$done su $total · $percent%';
  }

  @override
  String get checklistImport => 'Importa la lista valigia';

  @override
  String checklistImportText(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In Shopping ci sono $count voci della vecchia lista valigia: importale qui come checklist.',
      one: 'In Shopping c\'è 1 voce della vecchia lista valigia: importala qui come checklist.',
    );
    return '$_temp0';
  }

  @override
  String get checklistImported => 'Lista valigia importata nelle checklist.';

  @override
  String get checklistQuantityHint => 'n.';

  @override
  String get checklistDeleteEntry => 'Eliminare la voce?';

  @override
  String get checklistEntry => 'Voce';

  @override
  String get checklistAssignee => 'Assegnata a';

  @override
  String get checklistAddEntry => 'Aggiungi una voce';

  @override
  String get checklistAddCategory => 'Aggiungi una categoria';

  @override
  String get checklistTodo => 'Da fare';

  @override
  String get checklistDone => 'Fatte';

  @override
  String get checklistReset => 'Azzera le spunte';

  @override
  String get checklistDuplicate => 'Duplica la lista';

  @override
  String get checklistDuplicated => 'Lista duplicata.';

  @override
  String checklistCopyOf(String title) {
    return '$title (copia)';
  }

  @override
  String get checklistPrint => 'Stampa';

  @override
  String get checklistExport => 'Esporta CSV';

  @override
  String get checklistCsvColumns => 'Categoria|Voce|Quantità|Persona|Fatta';

  @override
  String get transportBlockExtras => 'Posti, check-in e noleggio';

  @override
  String get transportSeatLetter => 'Lettera o carrozza';

  @override
  String get transportSeatNumber => 'Posto';

  @override
  String get transportCheckInHours => 'Check-in online: ore prima della partenza';

  @override
  String get transportCheckInHoursFlight => 'Check-in online: ore prima (vuoto = 24)';

  @override
  String get transportCheckInLink => 'Link del check-in';

  @override
  String get transportAirportMinutes => 'Arrivare prima: minuti';

  @override
  String get transportAirportMinutesFlight => 'Arrivare in aeroporto: minuti prima (vuoto = 120)';

  @override
  String get transportFuel => 'Carburante (es. pieno-pieno)';

  @override
  String get transportDeductible => 'Franchigia';

  @override
  String transportLayover(String duration) {
    return 'Scalo di $duration';
  }

  @override
  String transportLayoverAt(String duration, String place) {
    return 'Scalo di $duration a $place';
  }

  @override
  String transportCheckInOpensIn(String duration) {
    return 'Check-in apre tra $duration';
  }

  @override
  String transportCheckInOpensOn(String date) {
    return 'Check-in aperto dal giorno $date';
  }

  @override
  String get transportCheckInOpen => 'Check-in online aperto';

  @override
  String transportAirportBy(String time) {
    return 'Arriva in aeroporto entro le $time';
  }

  @override
  String transportFuelValue(String value) {
    return 'Carburante: $value';
  }

  @override
  String transportDeductibleValue(String value) {
    return 'Franchigia: $value';
  }

  @override
  String get transportFlightStatus => 'Stato del volo';

  @override
  String get transportErrExtras => 'Controlla posti, ore del check-in (0-168) e minuti (0-600).';

  @override
  String get reservationBlockTickets => 'Biglietti';

  @override
  String get reservationBookBy => 'Da prenotare entro il';

  @override
  String get reservationHolder => 'Intestatario';

  @override
  String get reservationTickets => 'Numero di biglietti';

  @override
  String get reservationTicketCode => 'Codice del biglietto';

  @override
  String get reservationTicketCodeHint => 'Testo o codice del biglietto: si mostra come codice QR. Nessun file viene caricato.';

  @override
  String get reservationShowTicket => 'Mostra biglietto';

  @override
  String reservationBookByValue(String date) {
    return 'Da prenotare entro il $date';
  }

  @override
  String reservationHolderValue(String name) {
    return 'Intestatario: $name';
  }

  @override
  String reservationTicketsValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biglietti',
      one: '1 biglietto',
    );
    return '$_temp0';
  }

  @override
  String get reservationErrTickets => 'Biglietti: scrivi un numero da 1 a 99.';

  @override
  String get staysExpenseCreate => 'Crea spesa';

  @override
  String get staysExpenseLinkExisting => 'Collega spesa esistente';

  @override
  String staysExpenseLinkedTitle(String title) {
    return 'Spesa collegata: $title';
  }

  @override
  String get staysExpenseView => 'Vedi spesa';

  @override
  String get staysExpenseNotVisible => 'Spesa collegata (non visibile per te o eliminata).';

  @override
  String get staysExpenseLinked => 'Spesa collegata all\'alloggio.';

  @override
  String get staysExpenseLinkError => 'La spesa è stata creata ma non è stata collegata all\'alloggio. Usa \"Collega spesa esistente\" per collegarla.';

  @override
  String get staysExpensePickTitle => 'Scegli una spesa condivisa';

  @override
  String get staysExpensePickEmpty => 'Nessuna spesa condivisa disponibile.';

  @override
  String get staysExpenseLoadError => 'Impossibile caricare le spese.';

  @override
  String get createTripDatesV2 => 'Date del viaggio';

  @override
  String get createTripDatesPickV2 => 'Scegli partenza e ritorno';

  @override
  String get createTripMissingName => 'Manca il nome del viaggio.';

  @override
  String get createTripMissingDates => 'Mancano le date di partenza e ritorno.';

  @override
  String get createTripMissingDestination => 'Manca la destinazione.';

  @override
  String get createTripMissingCurrency => 'Manca la valuta.';

  @override
  String get createTripSearchPlace => 'Cerca una città o un paese';

  @override
  String get createTripManualHikari => 'Google non risponde in questo momento. Scrivi la destinazione a mano: il viaggio si crea lo stesso.';

  @override
  String get createTripManualField => 'Scrivi la destinazione a mano';

  @override
  String get createTripManualUse => 'Usa questa destinazione';

  @override
  String get createTripManualOpen => 'Non la trovi? Scrivila a mano';

  @override
  String get createTripChangePlace => 'Cambia';

  @override
  String get createTripReadyHikari => 'Il viaggio è pronto! Da qui puoi invitare i compagni o aggiungere il primo alloggio.';

  @override
  String get pasteHintShortV2 => 'Dalla mail: date, orari e codici';

  @override
  String get createTripStorageSectionV2 => 'Archivio del viaggio';

  @override
  String get createTripStorageSubtitleV2 => 'Per ora si collega Google Drive.';

  @override
  String get mapProblemHikariV2 => 'La mappa ora non si apre. Il resto del viaggio funziona e Indicazioni apre comunque Google Maps.';

  @override
  String get auditFieldZoneV2 => 'Zona';

  @override
  String get auditFieldQuantityV2 => 'Quantità';

  @override
  String get auditFieldCategoryV2 => 'Tipo';

  @override
  String get auditFieldPlaceV2 => 'Luogo';

  @override
  String get auditFieldPhoneV2 => 'Telefono';

  @override
  String get auditFieldLinkV2 => 'Sito';

  @override
  String get auditFieldDescriptionV2 => 'Descrizione';

  @override
  String get auditFieldDayV2 => 'Giorno';

  @override
  String get auditFieldRatingV2 => 'Voto';

  @override
  String get auditFieldNumberV2 => 'Numero';

  @override
  String get sectionsExpenseLinkedShort => 'Spesa collegata';

  @override
  String get itineraryOutsideTripDates => 'Fuori dalle date del viaggio';

  @override
  String transportCheckInOpensOnV2(String date) {
    return 'Il check-in apre il $date';
  }

  @override
  String get auditFieldPaidByV2 => 'Pagato da';

  @override
  String get auditFieldAssignedV2 => 'Affidato a';

  @override
  String get auditNobodyV2 => 'nessuno';

  @override
  String get auditBoughtV2 => 'Segnato come comprato';

  @override
  String get auditNotBoughtV2 => 'Tolto il segno di comprato';

  @override
  String get auditDoneV2 => 'Segnato come fatto';

  @override
  String get auditNotDoneV2 => 'Tolto il segno di fatto';

  @override
  String get auditVisitedV2 => 'Segnato come visitato';

  @override
  String get auditNotVisitedV2 => 'Tolto il segno di visitato';

  @override
  String get auditChangedV2 => 'cambiato';

  @override
  String get auditRemovedV2 => 'tolto';

  @override
  String auditChangeSetV2(String field, String value) {
    return '$field: $value';
  }

  @override
  String auditChangeFromToV2(String field, String before, String after) {
    return '$field: da $before a $after';
  }

  @override
  String get auditRevertedV2 => 'Cambiato e subito rimesso com\'era.';

  @override
  String get auditOtherDetailsV2 => 'Cambiati altri dettagli.';

  @override
  String auditKindV2(String section) {
    String _temp0 = intl.Intl.selectLogic(
      section,
      {
        'transports': 'il trasporto',
        'reservations': 'la prenotazione',
        'restaurants': 'il ristorante',
        'savedPlaces': 'il luogo',
        'notes': 'la nota',
        'shoppingItems': 'l\'acquisto',
        'checklists': 'la checklist',
        'memories': 'il ricordo',
        'itinerary': 'la tappa',
        'other': 'l\'elemento',
      },
    );
    return '$_temp0';
  }

  @override
  String auditSentenceV2(String action, String name, String kind, String item) {
    String _temp0 = intl.Intl.selectLogic(
      action,
      {
        'create': '$name ha aggiunto $kind «$item»',
        'delete': '$name ha eliminato $kind «$item»',
        'other': '$name ha modificato $kind «$item»',
      },
    );
    return '$_temp0';
  }

  @override
  String get auditIntroV2 => 'Note e checklist private non compaiono mai.';

  @override
  String get staysStepDatesV2 => 'Date';

  @override
  String get staysStepTypeV2 => 'Tipo e stato';

  @override
  String get staysMissingPlaceV2 => 'Manca il nome dell\'alloggio.';

  @override
  String get staysStepsHikariV2 => 'Cerca il posto su Google oppure scrivi solo il nome: il resto lo aggiungi quando vuoi.';

  @override
  String get staysArriveV2 => 'Arrivo';

  @override
  String get staysLeaveV2 => 'Partenza';

  @override
  String get staysTimeAddV2 => 'Aggiungi l\'ora';

  @override
  String get noteEmptyAutoV2 => 'Qui sopra ci sono le note pronte del viaggio. Le note che scrivi tu compaiono qui.';

  @override
  String get speseEvenGroupV2 => 'Tra voi siete in pari';

  @override
  String get b6OutstandingSuppliersV2 => 'Ai fornitori restano da pagare';

  @override
  String sectionsSummaryShoppingV2(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cose',
      one: '1 cosa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      other,
      locale: localeName,
      other: '$other comprate',
      one: '1 comprata',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String sectionsSummaryBucketH(int count, int members) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count idee',
      one: '1 idea',
    );
    String _temp1 = intl.Intl.pluralLogic(
      members,
      locale: localeName,
      other: '$members viaggiatori',
      one: '1 viaggiatore',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String sectionsBookedThroughH(String name) {
    return 'Tramite $name';
  }

  @override
  String get tripCoverEndedJ => 'Concluso';

  @override
  String get mapEmptyHikariJ => 'Sulla mappa non c\'è ancora nessun luogo. Aggiungi un alloggio, un ristorante o un posto da vedere e compare qui.';

  @override
  String transportZoneAheadK(String value) {
    return '$value avanti';
  }

  @override
  String transportZoneBehindK(String value) {
    return '$value indietro';
  }

  @override
  String transportZoneHoursK(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours ore',
      one: '1 ora',
    );
    return '$_temp0';
  }

  @override
  String get itineraryFieldTimeK => 'Ora (facoltativa)';

  @override
  String get itineraryFieldEndTimeK => 'Fine (facoltativa)';

  @override
  String itineraryDayNumberK2(int number) {
    return 'Giorno $number';
  }

  @override
  String itineraryMapDayCountK2(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tappe',
      one: '1 tappa',
      zero: 'nessuna tappa',
    );
    return '$_temp0';
  }

  @override
  String speseOutsideDatesA(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spese sono fuori dalle date del viaggio: contano lo stesso nei totali.',
      one: '1 spesa è fuori dalle date del viaggio: conta lo stesso nei totali.',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideA(String what) {
    return 'Con le nuove date restano fuori $what. Non si perde niente: puoi spostarle quando vuoi.';
  }

  @override
  String tripDatesOutsideStopsA(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tappe',
      one: '1 tappa',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideExpensesA(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spese',
      one: '1 spesa',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideAndA(String a, String b) {
    return '$a e $b';
  }

  @override
  String get tripDatesOutsideTitleA => 'Qualcosa resta fuori dalle date';

  @override
  String get tripDatesOutsideSaveA => 'Salva le date';

  @override
  String get tripNotFoundTitleB => 'Questo viaggio non esiste più';

  @override
  String get tripNotFoundBodyB => 'Forse è stato cancellato, oppure non fai più parte del gruppo.';

  @override
  String get tripNotFoundBackB => 'Torna ai viaggi';

  @override
  String get mapEmptyAddC => 'Aggiungi un posto';

  @override
  String get tripHomeBucketIdeasG => 'idee salvate';

  @override
  String itineraryPartStopG(String place) {
    return 'Scalo: $place';
  }

  @override
  String itineraryEmptyDaysShortG(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni ancora liberi',
      one: '1 giorno ancora libero',
    );
    return '$_temp0';
  }

  @override
  String get tripsEmptyGroupG => 'Nessun viaggio in questo gruppo.';

  @override
  String get tripsEmptyGroupAllG => 'Mostra tutti';

  @override
  String get mapZoomInL => 'Avvicina';

  @override
  String get mapZoomOutL => 'Allontana';

  @override
  String sectionsLinkNthL(String n) {
    String _temp0 = intl.Intl.selectLogic(
      n,
      {
        '1': 'primo link',
        '2': 'secondo link',
        '3': 'terzo link',
        '4': 'quarto link',
        'other': 'altro link',
      },
    );
    return '$_temp0';
  }

  @override
  String get tripRolesTitle => 'Ruoli e privilegi';

  @override
  String get tripRolesSubtitle => 'Cosa può fare ognuno nel viaggio';

  @override
  String get tripRolesOrganizer => 'Organizzatore';

  @override
  String get tripRolesEditor => 'Può modificare';

  @override
  String get tripRolesViewer => 'Solo lettura';

  @override
  String get tripRolesOneOrganizer => 'Il viaggio ha sempre un solo organizzatore. Può passare il ruolo a un altro prima di uscire.';

  @override
  String get tripRolesActView => 'Vedere tutto il viaggio';

  @override
  String get tripRolesActAddEdit => 'Aggiungere e modificare voci';

  @override
  String get tripRolesActDeleteOwn => 'Eliminare le proprie voci';

  @override
  String get tripRolesActDeleteOthers => 'Eliminare voci degli altri';

  @override
  String get tripRolesActAddExpense => 'Aggiungere spese';

  @override
  String get tripRolesActDecide => 'Decidere le modifiche alle spese';

  @override
  String get tripRolesActInvite => 'Invitare persone';

  @override
  String get tripRolesActRoles => 'Cambiare i ruoli';

  @override
  String get tripRolesActSettings => 'Impostazioni del viaggio';

  @override
  String get tripRolesActClose => 'Chiudere o eliminare il viaggio';

  @override
  String get tripRolesActExport => 'Esportare il report';

  @override
  String get tripRolesYes => 'Sì';

  @override
  String get tripRolesNo => 'No';

  @override
  String get tripRolesOpen => 'Ruoli e privilegi';

  @override
  String tripRolesChooseTitle(String name) {
    return 'Ruolo di $name';
  }

  @override
  String get tripRolesChanged => 'Ruolo cambiato.';

  @override
  String get tripRolesPass => 'Passa il ruolo di Organizzatore';

  @override
  String tripRolesPassConfirm(String name) {
    return '$name diventerà Organizzatore e tu potrai modificare. Continuare?';
  }

  @override
  String tripRolesPassed(String name) {
    return 'Ora l\'Organizzatore è $name.';
  }

  @override
  String get tripRolesError => 'Non è stato possibile cambiare il ruolo. Riprova.';

  @override
  String get driveUploadAdd => 'Aggiungi un file (foto o PDF)';

  @override
  String get driveUploadBusy => 'Caricamento nel Drive…';

  @override
  String get driveUploadDone => 'File caricato nella cartella Drive del viaggio.';

  @override
  String get driveUploadFailedTitle => 'Caricamento non riuscito';

  @override
  String get driveUploadFailedBody => 'Il file non è arrivato nel Drive. Puoi riprovare, oppure incollare il link del file a mano: il resto si salva comunque.';

  @override
  String get driveUploadRetry => 'Riprova';

  @override
  String get driveUploadPasteLink => 'Incolla un link';

  @override
  String get driveUploadLinkOnce => 'Collega la cartella una volta: in Impostazioni › Cartella Drive scegli la cartella con Google Drive. Da lì in poi i file si caricano da qui; intanto incolla il link.';

  @override
  String get driveUploadKeepsFiles => 'Se hai caricato file nella cartella Drive, restano lì: l’app non li cancella.';

  @override
  String get readableLinksOpen => 'Inviti e link';

  @override
  String get readableLinksSubtitle => 'Link di invito e link di sola lettura';

  @override
  String get readableLinksInviteTitle => 'Link di invito';

  @override
  String get readableLinksInviteHint => 'Chi apre il link chiede di entrare. Decidi tu se approvarlo.';

  @override
  String get readableLinksCopy => 'Copia';

  @override
  String get readableLinksCopied => 'Link copiato.';

  @override
  String get readableLinksApprove => 'Approva';

  @override
  String get readableLinksReject => 'Rifiuta';

  @override
  String get readableLinksViewTitle => 'Link di sola lettura';

  @override
  String get readableLinksViewHint => 'Si apre senza account. Spese e note non ci sono mai.';

  @override
  String get readableLinksPartItinerary => 'Itinerario';

  @override
  String get readableLinksPartStays => 'Alloggi e trasporti';

  @override
  String get readableLinksPartBucket => 'Bucket list';

  @override
  String get readableLinksPartCodes => 'Codici di prenotazione';

  @override
  String get readableLinksCreateView => 'Crea il link';

  @override
  String get readableLinksNewView => 'Nuovo link con queste parti';

  @override
  String get readableLinksDisable => 'Disattiva link';

  @override
  String get readableLinksOffTitle => 'Disattivare il link?';

  @override
  String get readableLinksOffBody => 'Chi ha questo link non potrà più usarlo.';

  @override
  String get readableLinksError => 'Non è stato possibile completare. Riprova.';

  @override
  String get readableInviteTitle => 'Invito al viaggio';

  @override
  String get readableInviteBody => 'Chiedi di entrare: l’organizzatore riceve la richiesta e ti approva.';

  @override
  String get readableInviteAsk => 'Chiedi di entrare';

  @override
  String get readableInviteLogin => 'Accedi per chiedere di entrare';

  @override
  String readableInviteSent(String name) {
    return 'Richiesta inviata per «$name». Quando l’organizzatore ti approva, il viaggio compare tra i tuoi.';
  }

  @override
  String get readableInviteNotFound => 'Questo invito non esiste o non è più attivo.';

  @override
  String get readableInviteAlready => 'Fai già parte di questo viaggio.';

  @override
  String get readableInviteTooMany => 'Troppi tentativi. Riprova tra un’ora.';

  @override
  String get tripViewTitle => 'Viaggio in sola lettura';

  @override
  String get tripViewNotFound => 'Questo link non esiste o è stato disattivato.';

  @override
  String get tripViewEmpty => 'Niente da mostrare.';

  @override
  String get tripSettingsDrive => 'Cartella Drive';

  @override
  String get tripSettingsDriveShort => 'Apri, collega o cambia la cartella del viaggio';

  @override
  String get exportPartBucket => 'Attività da fare, con la città';

  @override
  String get exportPartChecklists => 'Liste condivise, con le voci già fatte';

  @override
  String get exportPartNotes => 'Note condivise (quelle private no)';

  @override
  String get exportPdfBucketTitle => 'Bucket list';

  @override
  String get noteAutoTaxiJapanese => 'この住所までお願いします。\n(Kono jūsho made onegaishimasu: mi porti a questo indirizzo, per favore)';

  @override
  String get noteAutoPhrasesJpTitle => 'Frasi utili in giapponese';

  @override
  String get noteAutoPhrasesJpBody => 'こんにちは (Konnichiwa): Ciao, buongiorno\nありがとうございます (Arigatō gozaimasu): Grazie\nすみません (Sumimasen): Scusi / Mi scusi\nいくらですか？ (Ikura desu ka?): Quanto costa?\nトイレはどこですか？ (Toire wa doko desu ka?): Dov’è il bagno?\nお会計お願いします (Okaikei onegaishimasu): Il conto, per favore\n英語のメニューはありますか？ (Eigo no menyū wa arimasu ka?): Avete il menù in inglese?\n助けてください！ (Tasukete kudasai!): Aiuto!';

  @override
  String get noteAutoPhrasesJpSource => 'Si vede nei viaggi in Giappone · scritte a mano';

  @override
  String get checklistEmpty210 => 'Nessuna checklist: tocca + e scegli un modello pronto, come la Valigia.';

  @override
  String get bucketAdd210 => 'Aggiungi idea';

  @override
  String transportAirportBy210(String time) {
    return 'Essere in aeroporto entro le $time';
  }

  @override
  String sectionsSummaryShopping210(int count, int other) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count acquisti',
      one: '1 acquisto',
    );
    String _temp1 = intl.Intl.pluralLogic(
      other,
      locale: localeName,
      other: '$other comprati',
      one: '1 comprato',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get itineraryBlockWhatQ => 'Cosa fai?';

  @override
  String get itineraryBlockWhenQ => 'Quando?';

  @override
  String get itineraryBlockWhereQ => 'Dove?';

  @override
  String get sectionsBlockCostQ => 'Quanto costa, circa?';

  @override
  String get sectionsBlockStatusQ => 'A che punto sei?';

  @override
  String get transportBlockTypeQ => 'Come viaggi?';

  @override
  String get transportBlockRouteQ => 'Da dove a dove?';

  @override
  String get transportBlockTimesQ => 'Quando parti e quando arrivi?';

  @override
  String get transportBlockServiceQ => 'Con chi viaggi?';

  @override
  String get transportBlockBookingQ => 'Hai già prenotato?';

  @override
  String get reservationBlockMainQ => 'Cosa hai prenotato?';

  @override
  String get reservationBlockWhenWhereQ => 'Quando e dove?';

  @override
  String get reservationBlockBookingQ => 'Chi viene, e con quale codice?';

  @override
  String get restaurantBlockPlaceQ => 'Cerca il ristorante';

  @override
  String get restaurantBlockKindQ => 'Che posto è?';

  @override
  String get restaurantBlockReservationQ => 'Hai già prenotato?';

  @override
  String get savedPlaceBlockPlaceQ => 'Cerca il luogo';

  @override
  String get savedPlaceBlockCategoryQ => 'Che posto è?';

  @override
  String get savedPlaceBlockVisitQ => 'Quando ci vai?';

  @override
  String get shoppingBlockItemQ => 'Cosa compri, e per chi?';

  @override
  String get packingBlockItemQ => 'Cosa porti?';

  @override
  String get memoryBlockKindQ => 'Che ricordo è?';

  @override
  String get noteBlockTextQ => 'Cosa vuoi scrivere?';

  @override
  String get checklistBlockListQ => 'Che lista è?';

  @override
  String get readableLinksWhatShows => 'Cosa si vede';

  @override
  String get budgetReceiptTitle => 'Ricevuta';

  @override
  String get budgetReceiptNote => 'La ricevuta non cambia gli importi: non serve l’approvazione di nessuno.';

  @override
  String get budgetReceiptSaveLink => 'Salva il link';

  @override
  String get budgetReceiptOpen => 'Apri';

  @override
  String get budgetReceiptRemove => 'Togli';

  @override
  String get budgetReceiptRemoveTitle => 'Togliere la ricevuta?';

  @override
  String get budgetReceiptRemoveBody => 'La spesa non cambia. Il file resta nella cartella Drive: l’app toglie solo il link.';

  @override
  String get budgetReceiptSaved => 'Ricevuta salvata';

  @override
  String get budgetReceiptRemoved => 'Ricevuta tolta';

  @override
  String get budgetReceiptFailed => 'Non sono riuscito a salvare la ricevuta. Riprova.';

  @override
  String get budgetReceiptInvalid => 'Serve un link che inizia con https://';

  @override
  String budgetHistReceiptAdded(String actor) {
    return '$actor ha aggiunto la ricevuta';
  }

  @override
  String budgetHistReceiptRemoved(String actor) {
    return '$actor ha tolto la ricevuta';
  }

  @override
  String get drivePickIntroTitle => 'Scegli la cartella del viaggio';

  @override
  String drivePickIntroBody(String folder) {
    return 'Solo la prima volta: in Google Drive seleziona «$folder» e, se le vedi, Spese, Ricordi e Prenotazioni. Così l’app può metterci i tuoi file.';
  }

  @override
  String get drivePickIntroGo => 'Scegli';

  @override
  String get drivePickTitle => 'Scegli la cartella del viaggio (solo la prima volta)';

  @override
  String get driveWrongFolderTitle => 'Non è la cartella del viaggio';

  @override
  String driveWrongFolderBody(String folder) {
    return 'Scegli «$folder», la cartella che l’Organizzatore ha condiviso con te. Se non la vedi, chiedigli di condividerla.';
  }

  @override
  String get driveChooseAgain => 'Scegli di nuovo';

  @override
  String get driveConnectButton => 'Collega la cartella (una volta)';

  @override
  String get driveConnectDone => 'Cartella collegata: da ora i file si caricano da qui.';

  @override
  String get driveConnectFailed => 'Non sono riuscito a collegare la cartella. Riprova, oppure incolla un link.';

  @override
  String get driveShareTitle => 'Condividi la cartella';

  @override
  String get driveShareSubtitle => 'Si apre Drive: tocca Condividi e dai agli altri viaggiatori il ruolo Editor.';

  @override
  String get driveShareEmails => 'In Drive chi condivide una cartella vede l’email degli altri. L’app non cambia i permessi da sola e non mostra email.';

  @override
  String get driveShareFailed => 'Non sono riuscito a preparare la cartella. Riprova.';

  @override
  String get privacyLinksTitle => 'Link, tentativi e file su Drive';

  @override
  String get privacyLinksSubtitle => 'Cosa si salva con gli inviti, i link di sola lettura e i file caricati.';

  @override
  String get privacyLinksInviteTitle => 'Link di invito, richieste di entrare e link di sola lettura';

  @override
  String get privacyLinksInvite => 'L\'Organizzatore di un viaggio può creare un link di invito facile da leggere (per esempio /invito/giappone-2027-volpe-blu). Chi lo apre deve accedere con un account con email verificata e può chiedere di entrare. Salviamo il link (viaggio, chi l\'ha creato, quando, se è attivo) e la richiesta (viaggio, identificativo di chi chiede, link usato, quando). L\'Organizzatore vede solo lo username di chi chiede e decide se farlo entrare. Il link non scade: l\'Organizzatore può rigenerarlo (il vecchio smette di funzionare) o revocarlo.';

  @override
  String get privacyLinksView => 'L\'Organizzatore può creare anche un link di sola lettura (per esempio /vedi/giappone-2027-luna-verde-42), che si apre senza account. Chi lo apre vede solo nome, destinazione e date del viaggio e le parti scelte dall\'Organizzatore: itinerario, alloggi e trasporti, bucket list e, solo se l\'Organizzatore li accende, i codici di prenotazione. Non vede mai spese, note, checklist, ricordi, codici della porta, Wi-Fi, ospiti, nomi, username o email dei viaggiatori. L\'Organizzatore può disattivare il link in ogni momento.';

  @override
  String get privacyLinksAttemptsTitle => 'Contatore dei tentativi sbagliati';

  @override
  String get privacyLinksAttempts => 'Per impedire a qualcuno di indovinare i link provandone tanti, contiamo i tentativi sbagliati: dopo 10 tentativi in un\'ora ci si ferma per il resto dell\'ora. Non salviamo il tuo identificativo né il tuo indirizzo IP, ma solo un\'impronta (hash SHA-256) di uno dei due, da cui non si può risalire al valore, insieme al numero di tentativi e all\'ora del primo. Questi dati si cancellano da soli: scadono 24 ore dopo l\'ultimo tentativo sbagliato e Firestore li elimina di solito entro le 24 ore successive.';

  @override
  String get privacyLinksDriveTitle => 'File caricati su Google Drive';

  @override
  String get privacyLinksDrive => 'Quando usi \"Aggiungi un file\" (per esempio la ricevuta di una spesa), il file va dal tuo browser direttamente a Google Drive, nella cartella del viaggio: non passa dai server di Amaterasu né da Firebase. L\'app chiede a Google solo il permesso di vedere i file e le cartelle che crea o che scegli tu (drive.file) e salva solo il link al file e gli id delle cartelle del viaggio. Chi condivide la cartella in Drive lo fa da Google Drive, dove i partecipanti possono vedere le email degli altri: l\'app non cambia i permessi e non mostra email.';

  @override
  String get speseStepWho => 'Chi ha pagato?';

  @override
  String get speseStepSplit => 'Come si divide?';

  @override
  String get speseKind => 'Tipo';

  @override
  String get speseStatus => 'Stato';

  @override
  String get speseReceiptLink => 'Link della ricevuta';

  @override
  String get speseReceiptHelp => 'Facoltativo: il link al file nella cartella Drive del viaggio.';

  @override
  String tripPrivacyInviteLinkTap(String status) {
    return 'Stato: $status. Tocca per creare, copiare, rigenerare o revocare il link.';
  }

  @override
  String get tripRolesAboutOrganizer => 'Organizzatore: fa tutto, anche invitare persone, cambiare i ruoli, le impostazioni, chiudere o eliminare il viaggio. È uno solo.';

  @override
  String get tripRolesAboutEditor => 'Può modificare: vede tutto, aggiunge e modifica voci, elimina le proprie e aggiunge spese.';

  @override
  String get tripRolesAboutViewer => 'Solo lettura: vede tutto il viaggio e può esportare il report, ma non cambia niente.';

  @override
  String get budgetRevisionInfoAlone => 'La modifica riguarda solo te: diventa effettiva quando la approvi.';

  @override
  String get bucketStepWhere => 'Dove si trova?';

  @override
  String get bucketStepWhat => 'Che cos\'è?';

  @override
  String get pageNotFoundTitle => 'Questa pagina non esiste';

  @override
  String get pageNotFoundBody => 'L\'indirizzo è sbagliato o la pagina è stata spostata. Torna ai tuoi viaggi da qui.';

  @override
  String get tripDriveFolderSubtitle => 'Dove finiscono i file del viaggio';

  @override
  String get tripDriveFolderNone => 'Nessuna cartella scelta';

  @override
  String get tripDriveFolderOk => 'Collegata e controllata';

  @override
  String get tripDriveFolderChecking => 'Controllo in corso…';

  @override
  String get tripDriveFolderUnchecked => 'Collegata, non ancora controllata';

  @override
  String get tripDriveFolderNeedsPermission => 'Google chiede di nuovo il permesso: tocca \"Ricollega Google Drive\" e accedi con l’account della cartella.';

  @override
  String get tripDriveFolderNoAccess => 'Questo account Google non apre la cartella';

  @override
  String get tripDriveFolderNotFound => 'Cartella eliminata o non trovata';

  @override
  String get tripDriveFolderNoSpace => 'Lo spazio su Google Drive è finito';

  @override
  String get tripDriveFolderOffline => 'Non controllata: manca la rete';

  @override
  String get tripDriveFolderError => 'Controllo non riuscito';

  @override
  String get tripDriveFolderUnsupported => 'Questa cartella non è su Google Drive: scegline una su Google Drive.';

  @override
  String get tripDriveFolderOpen => 'Apri la cartella';

  @override
  String get tripDriveFolderReconnect => 'Ricollega Google Drive';

  @override
  String get tripDriveFolderChoose => 'Scegli con Google Drive';

  @override
  String get tripDriveFolderCheck => 'Controlla';

  @override
  String get tripDriveFolderCheckHint => 'Guarda se la cartella si apre ancora';

  @override
  String get tripDriveFolderChange => 'Cambia cartella';

  @override
  String get tripDriveFolderChangeHint => 'Scegline un’altra con Google Drive';

  @override
  String get tripDriveFolderChecked => 'Cartella controllata: tutto a posto.';

  @override
  String get tripDriveFolderReconnected => 'Google Drive ricollegato: la cartella si apre.';

  @override
  String get tripDriveFolderReconnectNoAccess => 'Google Drive è collegato, ma questo account non apre la cartella del viaggio.';

  @override
  String get tripDriveFolderChangeTitle => 'Cambiare cartella?';

  @override
  String get tripDriveFolderChangeBody => 'Ne colleghiamo una nuova. I file nella cartella di adesso restano dove sono: non li spostiamo e non li cancelliamo.';

  @override
  String get tripDriveFolderChanged => 'Nuova cartella collegata.';

  @override
  String get tripDriveFolderYoursTitle => 'La cartella resta tua';

  @override
  String get tripDriveFolderYoursBody => 'L’app tiene solo il collegamento: i file restano nel tuo Google Drive e vediamo solo la cartella che scegli.';

  @override
  String get tripDriveFolderReadOnly => 'Puoi vedere la cartella, ma non cambiarla.';

  @override
  String get tripInviteOldActive => 'C’è ancora un vecchio link di invito attivo.';

  @override
  String get tripInviteOldOff => 'Spegni il vecchio link';

  @override
  String get tripInviteOldOffDone => 'Vecchio link spento.';

  @override
  String tripJoinAsks(String username) {
    return '@$username chiede di entrare';
  }

  @override
  String get tripJoinRequestSent => 'Richiesta mandata. Quando l’Organizzatore ti approva, il viaggio compare tra i tuoi.';

  @override
  String driveUploadOnSave(String name) {
    return '$name · si carica quando salvi';
  }

  @override
  String get driveUploadRemove => 'Togli';

  @override
  String get driveSavingUpload => 'Caricamento nel Drive…';

  @override
  String get driveSaveUploadFailedTitle => 'Il file non è arrivato nel Drive';

  @override
  String get driveSaveUploadFailedBody => 'Puoi riprovare, salvare la scheda senza il file o tornare alla scheda.';

  @override
  String get driveSaveWithoutFile => 'Salva senza file';

  @override
  String get driveSaveBackToForm => 'Torna alla scheda';

  @override
  String get driveSaveFailedTitle => 'La scheda non si è salvata';

  @override
  String get driveSaveFailedBody => 'Il file è già nel Drive: Riprova salva con lo stesso file. Se chiudi la scheda, il file caricato adesso va nel cestino del Drive.';

  @override
  String get driveSaveClose => 'Chiudi la scheda';

  @override
  String get driveRenameKept => 'Salvato. Il file su Drive tiene il nome di prima.';

  @override
  String get itineraryTimeBad => 'Scrivi l\'ora come 21:30.';

  @override
  String get itineraryEndBeforeStart => 'La fine è prima dell\'inizio.';

  @override
  String get itineraryEndWithoutStart => 'Scrivi anche l\'ora di inizio.';

  @override
  String get tripInformationOtherCity => 'Altra città';

  @override
  String tripInformationRemoveCityTitle(Object city) {
    return 'Togliere $city?';
  }

  @override
  String get tripInformationRemoveCityBody => 'Le voci del viaggio in questa città restano.';

  @override
  String get memoryLinkAlbum => 'Collega un album';

  @override
  String get memoryPhotosEmpty => 'Nessun album ancora. Tocca \"Collega un album\" e incolla il link di Google Foto, iCloud o di un altro sito: qui si salva solo il link.';

  @override
  String get driveUseFolder => 'Usa la cartella del Drive';

  @override
  String get driveUseFolderShareLine => 'Gli altri la aprono solo se la cartella è condivisa con loro.';

  @override
  String get driveUseFolderTitle => 'Cartella Drive';

  @override
  String get driveUseFolderNoneOwner => 'Questo viaggio non ha ancora una cartella Drive.';

  @override
  String get driveUseFolderNoneOther => 'Chiedi all\'Organizzatore di collegare la cartella Drive.';

  @override
  String get driveUseFolderConnect => 'Collega la cartella';

  @override
  String get driveUseFolderPopupClosed => 'La finestra di Google si è chiusa o il browser l\'ha bloccata. Se il browser blocca i popup, consentili per questo sito e riprova.';

  @override
  String get driveUseFolderAdded => 'Link della cartella aggiunto.';

  @override
  String get driveUseFolderAlready => 'Questa cartella è già tra i link.';

  @override
  String get driveUseFolderFull => 'Non c\'è più posto per un altro link.';

  @override
  String driveFolderLinkName(String name) {
    return 'Cartella Drive · $name';
  }

  @override
  String get driveFolderLinkPlain => 'Cartella Drive';

  @override
  String get memoryAlbumDefaultName => 'Foto del viaggio';

  @override
  String get checklistDragHandle => 'Tieni premuto e trascina per spostare';

  @override
  String get itineraryReorderFew => 'Riordina sposta le voci senza orario: ne servono almeno due. Quelle con l\'orario restano in ordine di ora.';

  @override
  String get tripInviteNotCopied => 'Link creato, ma non copiato. Tocca Copia di nuovo.';

  @override
  String get itineraryShareCopied => 'Questo browser non condivide: il programma del giorno è stato copiato, incollalo dove vuoi.';

  @override
  String get itineraryShareFailed => 'Non è stato possibile né condividere né copiare il programma.';

  @override
  String speseSplitPercentLeft(String percent) {
    return 'Per arrivare a 100% manca: $percent%';
  }

  @override
  String get speseSplitPercentDone => 'Totale 100%: torna.';

  @override
  String speseSplitPercentOver(String percent) {
    return 'Supera 100% di: $percent%';
  }

  @override
  String get budgetRevisionBadTotal => 'Il totale non è un importo valido.';

  @override
  String budgetRevisionBadAmount(String name) {
    return 'L\'importo di $name non è valido.';
  }

  @override
  String budgetRevisionOverTotal(String name, String total) {
    return 'L\'importo di $name supera il totale $total.';
  }

  @override
  String budgetRevisionSharesOff(String shares, String total) {
    return 'Le quote fanno $shares, ma il totale è $total.';
  }

  @override
  String budgetRevisionPaidOver(String paid, String total) {
    return 'Chi ha pagato fa $paid, più del totale $total.';
  }

  @override
  String get budgetRevisionPlannedPaid => 'Lo stato è «Prevista»: nessuno deve aver già pagato. Metti 0 in chi ha pagato o cambia lo stato.';

  @override
  String budgetRevisionOutstandingFull(String total) {
    return 'Lo stato è «Da saldare»: chi ha pagato deve fare meno di $total.';
  }

  @override
  String budgetRevisionPaidShort(String paid, String total) {
    return 'Lo stato è «Saldata»: chi ha pagato fa $paid, ma deve fare $total.';
  }

  @override
  String tripDatesOutsideStays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alloggi',
      one: '1 alloggio',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideTransports(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trasporti',
      one: '1 trasporto',
    );
    return '$_temp0';
  }

  @override
  String tripDatesOutsideBookings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count prenotazioni',
      one: '1 prenotazione',
    );
    return '$_temp0';
  }

  @override
  String get tripDatesShiftTitle => 'Si sposta anche il ritorno';

  @override
  String tripDatesShiftBody(String date, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
    );
    return 'La partenza va dopo il vecchio ritorno: il ritorno passa al $date, così il viaggio resta di $_temp0.';
  }

  @override
  String get itineraryDayStillEmpty => 'Giornata ancora vuota. Aggiungi con il +.';

  @override
  String sectionsSummaryNotesAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count note',
      one: '1 nota',
    );
    return '$_temp0';
  }

  @override
  String get noteAddTemplateHintV2 => 'Info utili, frasi, contatti';

  @override
  String get faqA5V2 => 'Invita solo l\'organizzatore. Nel viaggio apri Altro > Viaggiatori e tocca \"Invita viaggiatore\", poi condividi il link. Chi lo apre chiede di entrare: l\'organizzatore accetta la richiesta in Viaggiatori. Puoi spegnere il link o crearne uno nuovo.';

  @override
  String get faqA6V2 => 'Dipende dal ruolo. L\'organizzatore può fare tutto; \"Può modificare\" aggiunge e cambia le voci; \"Solo lettura\" guarda soltanto. I ruoli li vedi in Altro > Viaggiatori > Ruoli e privilegi. Solo l\'organizzatore elimina il viaggio.';

  @override
  String get faqA7V2 => 'In Altro > Viaggiatori tocca il tuo nome e poi \"Lascia il viaggio\". L\'organizzatore prima passa il ruolo a un altro, oppure elimina il viaggio.';

  @override
  String get faqA10V2 => 'In Spese tocca \"Conti\": vedi chi deve a chi. Quando un rimborso è fatto, anche fuori dall\'app, chi ha dato i soldi tocca \"Ho pagato\" e chi li ha ricevuti tocca \"Confermo\".';

  @override
  String get faqA14V2 => 'In Impostazioni > Privacy e legale > Esportazione dei dati: ricevi un solo file con il tuo profilo e i dati dei tuoi viaggi.';

  @override
  String get searchFilterSection => 'Sezione';

  @override
  String get searchFilterAll => 'Tutte';

  @override
  String get tripHomeMemoriesHint => 'Rileggi il diario e apri gli album del viaggio.';

  @override
  String get tripHomeExportHint => 'Il PDF del viaggio, da tenere o da condividere.';

  @override
  String get staysTypeToChoose => 'Da scegliere';

  @override
  String get speseNotPaidYet => 'Non ancora pagata';

  @override
  String get b6MineTitle => 'Le mie spese';

  @override
  String b6AmountsIn(String symbol) {
    return 'Importi in $symbol';
  }

  @override
  String get itineraryEditTitle => 'Modifica voce';

  @override
  String get itineraryBlockActualReal => 'Com\'è andata davvero';

  @override
  String get itineraryTimePick => 'Scegli l\'ora';

  @override
  String get itineraryEmptyStateNamed => 'L\'itinerario lo costruisci tu: aggiungi le voci che vuoi, una alla volta, con \"Aggiungi voce\" o dalle card delle sezioni.';

  @override
  String get transportSharedExpense => 'Spesa unica per andata e ritorno';

  @override
  String get destinationPickerMapLabelK => 'Mappa del mondo';

  @override
  String get destinationPickerConfirmK => 'Conferma';

  @override
  String get tripSettingsPrivacyShortK => 'Accesso, link di invito, cartella Drive';

  @override
  String get tripPrivacyExternalArchiveK => 'Cartella Drive';

  @override
  String get tripPrivacyExternalArchiveNoneK => 'Nessuna cartella Drive è collegata a questo viaggio.';

  @override
  String get itineraryMapDayNone => 'Nessun luogo in questo giorno';
}
