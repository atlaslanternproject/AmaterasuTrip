// Rete del browser per l'app (decisione 11): dice se c'è la rete e avvisa
// quando va e torna (eventi "online" / "offline" della finestra).
(() => {
  globalThis.amaterasuIsOnline = () => navigator.onLine !== false;
  globalThis.amaterasuOnOnlineChange = (callback) => {
    window.addEventListener('online', () => callback(true));
    window.addEventListener('offline', () => callback(false));
  };
})();
