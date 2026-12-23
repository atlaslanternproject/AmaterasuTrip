// Versione per piattaforme senza browser: scaricare e stampare non sono
// disponibili (l'app si usa dal web).

/// Saves [text] as a file named [name]; false when not possible.
bool amaterasuDownloadText(String name, String mime, String text) => false;

/// Opens [html] in a new tab and starts printing; false when not possible.
bool amaterasuPrintHtml(String html) => false;

/// Reads the text of a PDF picked by the user; not available here.
Future<String?> amaterasuPickPdfText() async => null;
