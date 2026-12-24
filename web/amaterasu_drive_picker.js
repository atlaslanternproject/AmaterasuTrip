// Giro 12, blocco B (2.1.0): Google Picker con il solo permesso drive.file.
// Mostra le cartelle indicate (la cartella del viaggio e le sue
// sottocartelle) e restituisce gli id scelti: così l'app può caricare i
// file in quelle cartelle anche per chi non le ha create. Nessun altro
// permesso, nessuna email letta.
(() => {
  let loader = null;

  function ensurePicker() {
    if (globalThis.google?.picker) return Promise.resolve();
    if (loader) return loader;
    loader = new Promise((resolve, reject) => {
      const done = () => globalThis.gapi.load('picker', {
        callback: () => resolve(),
        onerror: () => reject(new Error('Google Picker unavailable.')),
      });
      if (globalThis.gapi?.load) {
        done();
        return;
      }
      const script = document.createElement('script');
      script.src = 'https://apis.google.com/js/api.js';
      script.async = true;
      script.onload = done;
      script.onerror = () => reject(new Error('Unable to load Google Picker.'));
      document.head.appendChild(script);
    }).catch(error => {
      loader = null;
      throw error;
    });
    return loader;
  }

  // Resolves with the chosen folder ids ([] when the person closes it).
  globalThis.amaterasuDrivePick = async (token, apiKey, appId, fileIds, title) => {
    await ensurePicker();
    const picker = globalThis.google.picker;
    return new Promise((resolve, reject) => {
      const view = new picker.DocsView(picker.ViewId.FOLDERS)
        .setIncludeFolders(true)
        .setSelectFolderEnabled(true)
        .setMode(picker.DocsViewMode.LIST);
      const ids = String(fileIds || '').trim();
      if (ids) view.setFileIds(ids);
      const builder = new picker.PickerBuilder()
        .addView(view)
        .setOAuthToken(String(token))
        .setDeveloperKey(String(apiKey))
        .setAppId(String(appId))
        .setTitle(String(title || ''))
        .setCallback(data => {
          const action = data[picker.Response.ACTION];
          if (action === picker.Action.PICKED) {
            const docs = data[picker.Response.DOCUMENTS] || [];
            resolve(docs.map(doc => String(doc[picker.Document.ID])));
          } else if (action === picker.Action.CANCEL) {
            resolve([]);
          } else if (action === picker.Action.ERROR) {
            reject(new Error('Google Picker error.'));
          }
        });
      // Several folders in one go (the trip folder and its subfolders).
      if (picker.Feature?.MULTISELECT_ENABLED) {
        builder.enableFeature(picker.Feature.MULTISELECT_ENABLED);
      }
      builder.build().setVisible(true);
    });
  };
})();
