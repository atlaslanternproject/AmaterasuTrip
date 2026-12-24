// Blocco H: nomi fissi delle sottocartelle nel Drive del viaggio. Restano
// uguali in ogni lingua dell'app, così non nascono mai cartelle doppie
// (una "Spese" e una "Expenses").

/// Trip folder / Spese.
const List<String> driveExpensesPath = ['Spese'];

/// Trip folder / Prenotazioni (bookings and tickets).
const List<String> driveBookingsPath = ['Prenotazioni'];

/// Trip folder / Ricordi / AAAA-MM-GG.
List<String> driveMemoriesPath(String day) => ['Ricordi', day];
