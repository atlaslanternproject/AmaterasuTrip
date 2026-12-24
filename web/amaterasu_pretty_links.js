// Link leggibili senza # (correzione 2.1.1): l'app usa gli indirizzi con
// #, quindi /vedi/<nome> e /invito/<nome> vengono portati a /#/vedi/<nome>
// e /#/invito/<nome> prima che l'app parta. Il resto del sito non cambia.
(function () {
  function amaterasuHashTarget(pathname, search, hash) {
    if (hash && hash.length > 1) return null;
    var match = /^\/(vedi|invito)\/([^/]+)\/?$/.exec(pathname || "");
    if (!match) return null;
    return "/#/" + match[1] + "/" + match[2] + (search || "");
  }

  if (typeof module !== "undefined" && module.exports) {
    module.exports = {amaterasuHashTarget: amaterasuHashTarget};
    return;
  }

  var target = amaterasuHashTarget(
    window.location.pathname,
    window.location.search,
    window.location.hash,
  );
  if (target) window.history.replaceState(null, "", target);
})();
