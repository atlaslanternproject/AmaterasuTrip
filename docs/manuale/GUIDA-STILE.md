# Guida di stile - Amaterasu Trip

Come devono apparire e come si costruiscono le schermate. Le regole
sull'aspetto delle nuove parti sono in docs/design/DIRETTIVE-UI.md;
qui ci sono i token del tema e i componenti da riusare (regola 1 di
CLAUDE.md: prima si cerca, poi si riusa in modo identico).

Tema scuro, toni caldi (nero-bruno, crema, arancio/rosso).
Ricavato da lib/core/theme e dai colori usati davvero nelle
schermate.

Tema (lib/core/theme/):
- app_theme.dart: Material 3, scuro, colore base primary.
- AmaterasuColors: background #1A0B08, backgroundSecondary
  #3A120D, primary #E5482E, card bianco 5%, border bianco
  15%, success #3DBE6C, error #E25555.
- AmaterasuSpacing: xs 4, sm 8, md 16, lg 24, xl 32, xxl 48.
- AmaterasuRadius: sm 8, md 14, lg 24.

Tavolozza delle schermate (token in AmaterasuColors, stessi
valori che prima erano scritti a mano):
- Testi: textPrimary crema #F2E7D5, textSecondary #B7A99B,
  textMuted #9E9287 (più varianti textCream, textWarm…)
- Sfondi: surfaceDeep #100C0A, surface #1A1512,
  surfaceWarm #1A1310, surfaceRaised #241A16, surfaceCard…
- Bordi: borderWarm #3A2A20, borderAccent #5A3023,
  borderStrong #49352A
- Accenti: accentBudget #D96C32 (budget e viaggi),
  accentSettings #E28A32 (impostazioni), accentGold
  #E3A66C, accentFlame #E86A3A, accentOrange #E17A43
Le nuove schermate devono usare questi token.

Font: nessun font personalizzato, si usa quello di sistema
di Material. Solo il titolo della panoramica viaggio usa
'serif'. Le dimensioni più usate sono 12, 13, 14 e 15 per
il testo, 16-18 per i titoli di sezione e 20-24 per i
titoli grandi.

Forme: angoli arrotondati da 12 a 20 (i più usati 12, 14,
16, 18). Bottone principale alto 56.

Componenti riutilizzabili:
- lib/core/widgets/: AmaterasuBackground (sfondo sfumato),
  AmaterasuCard, AmaterasuButton (anche .large), AmaterasuTextField,
  AmaterasuPasswordField, AmaterasuDivider,
  AmaterasuSettingsCard (card espandibile per impostazioni),
  dialogo modifiche non salvate, AmaterasuBottomBar,
  AmaterasuGlobalShell, bottoni Google e Discord.
- lib/core/links/: AmaterasuWebLink (validazione link come
  la bucket list, indirizzo Google Maps), AmaterasuLinkOpener
  (nuova scheda, "Copia link" se non si apre, Google Maps con
  errore), AmaterasuLinkChip, AmaterasuLinksField (campo
  "Link utili" come la bucket list). Da usare per ogni nuovo link;
  la bucket list ha ancora la sua copia (TODO(audit)).
- lib/core/changelog/: novità per versione dal file
  assets/changelog/changelog.json (it/en), "Cosa c'è di nuovo" una
  volta sola dopo un aggiornamento (AmaterasuWhatsNewGate sulla shell
  globale), elenco versioni (AmaterasuWhatsNew.showAll). A ogni
  rilascio: voce nuova in cima e bash tool/check_changelog.sh X.Y.Z.
- lib/core/places/ (modulo Luogo condiviso): ricerca
  Google (AmaterasuPlaceSearchField, amaterasuPlaceSearchProvider),
  contatti e foto con cache di sessione (amaterasuPlaceInfoProvider,
  web/amaterasu_place_info.js), carosello foto, pop-up
  "Contatta", riempimento automatico di telefono e sito,
  controllo telefono/email. Da usare in ogni sezione con
  luoghi; la bucket list ha ancora i suoi (TODO(audit)).
- Workspace del viaggio
  (lib/features/trips/presentation/pages/workspace/widgets/):
  TripWorkspaceShell, TripWorkspaceBottomBar e
  TripPlaceholderPage (pagina segnaposto per le sezioni
  non ancora sviluppate). TripWorkspaceHeader e
  TripWorkspaceCard esistono ma oggi nessuna pagina li usa.
- lib/features/trips/presentation/widgets/: TripCard,
  TripSectionTitle (titolo con icona e colore di accento),
  foglio per scegliere la copertina.
- Sezioni del viaggio (lib/features/trips/sections/,
  modulo comune delle nuove sezioni): TripSectionStore
  (Firestore in trips/{tripId}/{collezione}, campi vuoti tolti
  in modifica), TripSectionCodec, TripSectionFields (limiti
  come le regole), TripSectionPlace (luogo con prefisso),
  TripBookingStatus; viste TripSectionCard /
  TripSectionCompactCard / TripSectionDetailsRow costruite da
  un TripSectionEntry, TripSectionList, TripSectionScaffold,
  TripSectionToolbar (filtri e vista ricordata con
  TripSectionViewMemory), titoli di gruppo (groupOf),
  "Orari e prezzi" (TripSectionHoursButton), "Link utili"
  (TripSectionLinks, campo usefulLinks, TripSectionLinksBlock;
  regola sectionLinks), categorie personalizzate
  (TripSectionCategories, TripSectionCategoriesBlock, raccolta
  sectionCategories; regola sectionCategories), spesa collegata
  (TripSectionExpenseTarget, footer e pulsante), conferma di
  eliminazione, editor (TripSectionEditorFrame, blocchi,
  giorno/ora, scelte, viaggiatori, costo, luogo). Nelle regole
  le funzioni section* valgono solo per i nuovi blocchi; test
  in rules-tests/sections. Nuove sezioni: usare questo modulo.
  Limite delle regole: al massimo 1000 operazioni per controllo;
  nei blocchi con molti campi: controlli leggeri per primi, testi
  in linea, campi rari raggruppati in una mappa (es. extras dei
  trasporti).
- Budget (lib/features/trips/budget/presentation/):
  BudgetDialogChrome (stile dei dialoghi), BudgetMoneyInput
  (inserimento importi), BudgetTravelerAvatar, budgetL10n
  (testi del budget nella lingua scelta).

Cose da sapere sullo stile:
- I colori usati almeno 3 volte sono token; i colori usati
  1-2 volte restano scritti nel file che li usa.
- Gli import vanno scritti con il nome vero del file, tutto
  minuscolo (amaterasu_colors.dart): su macOS e Linux le
  maiuscole contano.


## Popup e avvisi comuni
- lib/core/widgets/dialogs/: confirmAmaterasuAction (conferma, con doppio
  passaggio per le azioni distruttive), showAmaterasuSheet (pannello dal
  basso, finestra centrale su schermo largo), dialogo delle modifiche non
  salvate. Mai showDialog o SnackBar scritti a mano in una schermata nuova.
- 2.0.1: showAmaterasuChoiceSheet per le scelte (al centro con le novità
  accese), showAmaterasuMessage per gli avvisi brevi.
- AmaterasuBlockStack (lib/core/widgets/layout/): colonna di campi o card
  con lo spazio standard tra due vicini; niente SizedBox a mano.
- TripSectionListRow (lib/features/trips/sections/widgets/): la riga
  della vista Elenco, uguale in tutte le sezioni. AmaterasuPageMenu
  (lib/core/widgets/layout/): menu ⋮ degli strumenti della pagina.
- AmaterasuSettingsTile (lib/core/widgets/settings/): l'unica card delle
  impostazioni (freccia, interruttore, solo testo, spenta, rossa).

## Errori, interruttori e mascotte
- AmaterasuErrorBox (lib/core/widgets/feedback/): riquadro di errore unico
  con perché, cosa fare, codice tecnico piccolo e "Riprova".
- lib/core/config/amaterasu_flags.dart: interruttori delle funzioni in
  attesa di ok (spenti).
- AmaterasuMascot e AmaterasuSpeechBubble (lib/core/widgets/mascot/):
  Hikari, solo con l'interruttore acceso; espressioni e abbinamenti solo
  in hikari_mood.dart. Al massimo una Hikari per schermata.

## Test guardiani
I test guardiani in test/ controllano che i file nuovi rispettino la
guida: popup comuni, testi solo in lib/l10n, intestazione in italiano,
colori solo dai token, tooltip su ogni IconButton. Ogni test ha una
lista di eccezioni per i file vecchi, da svuotare piano piano.
