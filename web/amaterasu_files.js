// Amaterasu Trip: scarica un file di testo (es. CSV) e apre una pagina da
// stampare o salvare come PDF (esportazione delle spese); legge il testo
// di un PDF solo nel browser (Incolla una conferma).
(function () {
  window.amaterasuDownloadText = function (name, mime, text) {
    const blob = new Blob([text], {type: mime});
    const url = URL.createObjectURL(blob);
    const link = document.createElement('a');
    link.href = url;
    link.download = name;
    document.body.appendChild(link);
    link.click();
    link.remove();
    setTimeout(function () { URL.revokeObjectURL(url); }, 1000);
  };

  window.amaterasuPrintHtml = function (html) {
    const page = window.open('', '_blank');
    if (!page) return false;
    page.document.open();
    page.document.write(html);
    page.document.close();
    page.focus();
    setTimeout(function () { page.print(); }, 300);
    return true;
  };

  // Incolla una conferma > Carica un PDF: legge il testo di un PDF SOLO nel
  // browser (nessun invio, nessuna libreria esterna). Apre i flussi
  // compressi con DecompressionStream e prende le stringhe dei comandi di
  // testo (Tj, TJ, ', "). Funziona con i PDF semplici; se non trova niente
  // restituisce '' e l'app chiede di copiare il testo a mano.
  async function inflate(bytes) {
    const stream = new Blob([bytes]).stream()
      .pipeThrough(new DecompressionStream('deflate'));
    return new Uint8Array(await new Response(stream).arrayBuffer());
  }

  function latin(bytes) {
    let s = '';
    for (let i = 0; i < bytes.length; i += 8192) {
      s += String.fromCharCode.apply(null, bytes.subarray(i, i + 8192));
    }
    return s;
  }

  function literal(src, start) {
    let depth = 1, out = '', i = start;
    while (i < src.length && depth > 0) {
      const c = src[i];
      if (c === '\\') {
        const n = src[i + 1];
        const map = {n: '\n', r: '\r', t: '\t', b: '', f: '', '(': '(', ')': ')', '\\': '\\'};
        if (n in map) { out += map[n]; i += 2; continue; }
        const oct = /^[0-7]{1,3}/.exec(src.slice(i + 1, i + 4));
        if (oct) { out += String.fromCharCode(parseInt(oct[0], 8)); i += 1 + oct[0].length; continue; }
        i += 2; continue;
      }
      if (c === '(') depth++;
      if (c === ')') { depth--; if (depth === 0) break; }
      out += c; i++;
    }
    return [out, i + 1];
  }

  function textOf(content) {
    if (content.indexOf('BT') < 0) return '';
    let out = '', i = 0;
    while (i < content.length) {
      const c = content[i];
      if (c === '(') { const r = literal(content, i + 1); out += r[0]; i = r[1]; continue; }
      if (c === 'E' && content[i + 1] === 'T') { out += '\n'; i += 2; continue; }
      if ((c === 'T' && (content[i + 1] === 'd' || content[i + 1] === 'D' || content[i + 1] === '*')) || c === '\'') { out += '\n'; }
      i++;
    }
    return out;
  }

  window.amaterasuPickPdfText = function () {
    return new Promise(function (resolve) {
      const input = document.createElement('input');
      input.type = 'file';
      input.accept = 'application/pdf,.pdf';
      input.onchange = async function () {
        const file = input.files && input.files[0];
        if (!file || file.size > 10 * 1024 * 1024) { resolve(null); return; }
        try {
          const raw = new Uint8Array(await file.arrayBuffer());
          const src = latin(raw);
          const re = /stream\r?\n/g;
          let m, text = '';
          while ((m = re.exec(src)) !== null) {
            const begin = m.index + m[0].length;
            const end = src.indexOf('endstream', begin);
            if (end < 0) break;
            const head = src.slice(Math.max(0, m.index - 300), m.index);
            let body = raw.subarray(begin, end);
            if (head.indexOf('/FlateDecode') >= 0) {
              try { body = await inflate(body); } catch (e) { continue; }
            } else if (/\/Filter/.test(head)) { continue; }
            text += textOf(latin(body));
            re.lastIndex = end;
          }
          resolve(text.replace(/[ \t]+\n/g, '\n').replace(/\n{3,}/g, '\n\n').trim());
        } catch (e) { resolve(''); }
      };
      input.oncancel = function () { resolve(null); };
      input.click();
    });
  };

  // Blocco H (2.1.0): sceglie una foto o un PDF e ne restituisce nome, tipo
  // e byte, per caricarlo nella cartella Drive del viaggio. Null se annullato
  // o troppo grande.
  window.amaterasuPickFile = function (accept, maxBytes) {
    return new Promise(function (resolve) {
      const input = document.createElement("input");
      input.type = "file";
      input.accept = accept;
      input.onchange = async function () {
        const file = input.files && input.files[0];
        if (!file || file.size > maxBytes) { resolve(null); return; }
        try {
          const bytes = new Uint8Array(await file.arrayBuffer());
          resolve({ name: file.name, type: file.type || "application/octet-stream", bytes: bytes });
        } catch (e) { resolve(null); }
      };
      input.oncancel = function () { resolve(null); };
      input.click();
    });
  };
})();
