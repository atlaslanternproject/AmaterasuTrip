// Scelta di un file (foto o PDF) dal dispositivo, letto nel browser per
// caricarlo nella cartella Drive del viaggio. Sul web usa
// web/amaterasu_files.js; altrove non è disponibile.

export 'amaterasu_pick_file_stub.dart'
    if (dart.library.js_interop) 'amaterasu_pick_file_web.dart';
