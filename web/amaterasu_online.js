// Rete del browser per l'app (decisione 11): dice se c'è la rete e avvisa
// quando va e torna (eventi "online" / "offline" della finestra). Dal
// blocco F anche lo spazio occupato sul dispositivo e la ricarica.
(() => {
  globalThis.amaterasuIsOnline = () => navigator.onLine !== false;
  globalThis.amaterasuOnOnlineChange = (callback) => {
    window.addEventListener('online', () => callback(true));
    window.addEventListener('offline', () => callback(false));
  };
  // Byte usati da questo sito (stima del browser); -1 se non si sa.
  globalThis.amaterasuStorageUsed = async () => {
    try {
      const e = await navigator.storage.estimate();
      return typeof e.usage === 'number' ? e.usage : -1;
    } catch (_) {
      return -1;
    }
  };
  globalThis.amaterasuReload = () => window.location.reload();
})();
