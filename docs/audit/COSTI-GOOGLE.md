# Audit dei costi Google (Giro 4, 30/11/2026)

Solo analisi del codice, nessuna chiamata reale. A novembre il 100 % della
spesa (4,66 EUR) è stato **Place Photos**. Quote già impostate in Google
Cloud: GetPhotoMediaRequest 30 al giorno e 1 al minuto.

## 1. Dove l'app chiama Google (prima della 1.79.0)

| Chiamata (SKU) | File | Quando scatta | Campi | Sessione / cache / pausa |
|---|---|---|---|---|
| Maps JavaScript (Dynamic Maps) | web/google_maps_loader.js, lib/core/maps/google_maps_loader.dart, trip_map_canvas.dart, destination_world_map.dart | caricamento della libreria una volta; una mappa per ogni pagina che la mostra (Mappa, vista Mappa dell'Itinerario, scelta della destinazione) | - | libreria caricata una sola volta per sessione |
| Places Autocomplete (Autocomplete Requests) | web/amaterasu_maps_bridge.js `amaterasuPlacesSearch` | campo luogo comune (pulsante Cerca/Invio), editor della bucket list (pulsante), pagina della destinazione (mentre si scrive, pausa 350 ms) | suggerimenti | token di sessione sì; minimo 2 caratteri |
| Place Details (**Pro** per via di displayName) | maps_bridge `amaterasuPlaceDetails` | scelta finale di un suggerimento | id, displayName, formattedAddress, location, addressComponents | chiude la sessione (le richieste di Autocomplete della sessione non si pagano) |
| Place Details Enterprise (contatti, orari, prezzo) | web/amaterasu_place_info.js `amaterasuPlaceInfoContacts` | scelta del luogo negli editor che compilano telefono e sito; "Contatta" e "Orari e prezzi" su richiesta | telefono, sito, orari, fascia di prezzo | cache di sessione per luogo |
| Place Details solo foto (IDs only, senza costo) | amaterasu_place_info.js (dalla 1.94.0 anche per la bucket list, che prima aveva amaterasu_bucket_photos.js) | prima di ogni foto | photos | - |
| **Place Photos** (GetPhotoMedia) | AmaterasuPlacePhotoCarousel (card di alloggi e sezioni), BucketPlacePhoto (card della bucket list) | **in automatico quando la card appare**; visore fino a 5 foto | 1 immagine per foto mostrata | URL in memoria per sessione; dopo un errore si riprovava alla riapertura |
| Geocoding (reverse) | maps_bridge `amaterasuReverseGeocode` | tocco sulla mappa della destinazione | indirizzo | solo al tocco |

## 2. Uso tipico (prima)

- Aprire la **Mappa con 54 luoghi**: 1 mappa, 0 foto, 0 Places (i dati sono già nel database).
- Aprire la **bucket list** e scorrerla: 1 foto per ogni card che appare (fino a 54).
- Aprire gli **alloggi** (6) o una sezione con foto: 1 foto per card; il visore fino a 4 in più per luogo.
- **Creare un luogo**: 1-3 richieste di Autocomplete (pulsante), 1 Place Details Pro, + 1 Enterprise se l'editor compila telefono e sito.
- Aprire una voce della bucket list: la foto era già stata chiesta dalla card.

Con una quota di 30 foto al giorno e 1 al minuto, la sola apertura della
bucket list la esauriva.

## 3. Cosa cambia nella 1.79.0

- **Una sola foto per luogo, solo al tocco** di "Mostra foto" (card di alloggi, sezioni e bucket list); all'apertura di liste, Mappa e Itinerario nessuna foto. Il visore mostra la stessa foto con il suo autore.
- **Al massimo 8 foto per sessione**, ricordate in memoria (un'altra card dello stesso luogo le riusa, mai salvate).
- **Quota esaurita o errore**: al primo errore (429 o immagine non caricata) le foto si fermano per tutta la sessione, si vede l'icona del luogo e non si riprova (AmaterasuPhotoBudget).
- **Autocomplete**: minimo 3 caratteri ovunque; la pagina della destinazione aspetta 600 ms di pausa; gli altri campi cercano solo con il pulsante. Token di sessione invariato.
- **Place Details solo alla scelta finale e senza displayName** quando il nome arriva dal suggerimento: la richiesta passa da Pro a Essentials.
- Bucket list (modulo approvato): cambia solo quando parte la richiesta della foto (al tocco), aspetto e dati invariati; minimo 3 caratteri nella sua ricerca.

## 4. Stima del risparmio

- **Place Photos** (100 % della spesa di novembre): una sessione tipica (bucket list scorsa, alloggi e una sezione) passava da 30-60 foto a 0-8, cioè **-85/-100 %**; con le quote impostate la spesa resta dentro la soglia gratuita.
- **Place Details**: da Pro a Essentials per ogni luogo scelto (listino indicativo circa 17 → 5 USD ogni 1000), circa **-70 %** su questa voce.
- Autocomplete: meno richieste a vuoto (1-2 caratteri) nella pagina della destinazione.

## 5. Non fatto, con motivo

- **Una sola mappa per sessione, condivisa tra Mappa e Itinerario**: la libreria si carica già una volta sola; ogni pagina crea però la sua mappa (Dynamic Maps, 10.000 caricamenti gratuiti al mese). Tenere viva la stessa mappa tra due pagine diverse richiederebbe di cambiare la navigazione: il costo attuale è zero entro la soglia, quindi non conviene.
- **clickableIcons false**: il pacchetto Flutter delle mappe non ha questa opzione; si ottiene lo stesso effetto con lo stile più pulito che nasconde le icone dei luoghi di Google (prossimo rilascio del Giro 4, solo estetica).
