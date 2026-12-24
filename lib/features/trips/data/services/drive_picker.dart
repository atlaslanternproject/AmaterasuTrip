// Giro 12, blocco B: Google Picker (solo sul Web) per scegliere la cartella
// del viaggio con il permesso drive.file. Altrove non c'è.

export 'drive_picker_stub.dart'
    if (dart.library.js_interop) 'drive_picker_web.dart';
