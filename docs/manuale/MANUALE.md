# Manuale di lavoro - Amaterasu Trip

Il punto di partenza per chi lavora sul progetto. Le regole fisse sono in
CLAUDE.md; qui c'è il "come si fa", passo per passo.

## Dove trovare cosa
| Cosa | Dove |
|---|---|
| Regole fisse e decisioni | CLAUDE.md |
| Aspetto, token e componenti | docs/manuale/GUIDA-STILE.md, docs/design/DIRETTIVE-UI.md |
| Cosa è fatto e cosa manca | docs/manuale/STATO-DEL-PROGETTO.md |
| Ultimi passi e valutazioni (regola 1) | docs/PROGRESS-sezioni.md |
| Storia vecchia dei passi | docs/archivio/ |
| Costi, API esterne, audit | docs/audit/ |
| Avvio, struttura, test, pubblicazione | README.md |

## Come si lavora a un passo
1. Si parte da un branch nuovo (mai da main direttamente).
2. Regola 1: prima di toccare qualcosa si cerca se esiste già e si scrivono
   3 righe di valutazione in docs/PROGRESS-sezioni.md.
3. Modifiche piccole, un compito per file, file sotto le 200 righe.
4. Testi nuovi in lib/l10n/app_it.arb e app_en.arb, poi
   `flutter gen-l10n`.
5. Controllo completo: `bash tool/check_all.sh` (analisi, test Flutter,
   traduzioni, functions, test delle regole e del budget con gli emulatori).
6. Versione in pubspec.yaml e voce delle Novità it/en in
   assets/changelog/changelog.json, poi `bash tool/check_changelog.sh X.Y.Z`.
7. Commit sul branch. Unione su main, push e deploy solo con l'ok del
   proprietario.

## Versioni
1.MINORE.CORREZIONE+BUILD. Funzioni nuove: MINORE +1 e CORREZIONE 0.
Pulizie e correzioni: CORREZIONE +1. BUILD +1 sempre. Mai 2.0.0 senza
l'ok esplicito del proprietario.

## Novità nascoste
Le novità visibili agli utenti nascono spente dietro un interruttore in
lib/core/config/amaterasu_flags.dart: si accendono solo quando il
proprietario lo decide, così nessuno vede lavori a metà.

## Regole di Firestore e Storage
Si cambiano solo spiegando prima l'impatto e sempre con i test in
rules-tests/. Un limite da ricordare: al massimo 1000 operazioni per
controllo, quindi nei blocchi con molti campi i controlli leggeri vanno
per primi e i campi rari stanno in una mappa.

## Sicurezza
Il repository è pubblico (anche docs/ è visibile): niente chiavi segrete,
.env o credenziali nel codice o nei documenti. Le chiavi pubbliche per
natura (Firebase web, chiave del sito reCAPTCHA) stanno nel codice con un
commento che lo spiega. docs/v2.0.0/ resta fuori da Git.

## AtlasLantern
La cartella Desktop\AtlasLantern_v2 si usa SOLO in lettura, come esempio:
le soluzioni si riscrivono qui con nomi e token Amaterasu, senza copiare
chiavi o configurazioni.
