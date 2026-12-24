// Avvio di Flutter (correzione 2.1.1): come quello di serie ma senza il
// service worker di Flutter (deprecato: si registrava sullo stesso spazio
// di amaterasu_sw.js, i due si scavalcavano e il browser segnava errore).
{{flutter_js}}
{{flutter_build_config}}

_flutter.loader.load();
