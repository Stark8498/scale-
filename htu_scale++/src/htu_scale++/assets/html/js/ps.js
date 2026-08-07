/* HtuScalePlusPlus dialog runtime — the whole JS↔Ruby layer, in one file.
 *
 * ES2017 CEILING. No optional chaining, no nullish coalescing, no Array#at, no
 * structuredClone, no top-level await. SU2023 ships a CEF several Chromium
 * releases behind current, there is no reliable way to ask it what it supports,
 * and a syntax error in this file is not a degraded dialog — it is a blank
 * white window with no console anyone will open. `rake verify` greps for each
 * of those constructs and fails the build (PLAN §6.2).
 *
 * TWO THINGS CROSS. `PS.call(name, args)` returns a Promise; `PS.on(channel, fn)`
 * receives a push. Nothing else talks to Ruby. Every call carries a `__rid` and
 * Ruby echoes it back, so two calls to the same callback cannot swap replies —
 * which the older correlate-by-name scheme could do the moment a user clicked
 * twice.
 *
 * IT DEGRADES. If `window.sketchup` is missing entirely the promise rejects
 * rather than hanging, so a page opened in a plain browser during development
 * shows its empty state instead of a spinner that never stops.
 */
(function (w) {
  'use strict';

  var handlers = {};
  var waiting = {};
  var nextRid = 1;

  function push(channel, payload) {
    var list = handlers[channel] || [];
    for (var i = 0; i < list.length; i++) {
      try {
        list[i](payload);
      } catch (e) {
        if (w.console && w.console.error) { w.console.error(channel, e); }
      }
    }
  }

  function on(channel, fn) {
    if (!handlers[channel]) { handlers[channel] = []; }
    handlers[channel].push(fn);
  }

  function reply(rid, payload) {
    var pending = waiting[rid];
    if (!pending) { return; }
    delete waiting[rid];
    pending(payload || {});
  }

  function call(name, args) {
    var payload = args || {};
    var rid = String(nextRid++);
    payload.__rid = rid;
    return new Promise(function (resolve, reject) {
      if (!w.sketchup || typeof w.sketchup[name] !== 'function') {
        reject(new Error('no host callback: ' + name));
        return;
      }
      waiting[rid] = resolve;
      // A callback that never replies would leave a resolver in `waiting`
      // forever and a button disabled with it. Ten seconds is far longer than
      // any of these take and far shorter than a user's patience.
      w.setTimeout(function () {
        if (waiting[rid]) {
          delete waiting[rid];
          reject(new Error('timed out: ' + name));
        }
      }, 10000);
      try {
        w.sketchup[name](payload);
      } catch (e) {
        delete waiting[rid];
        reject(e);
      }
    });
  }

  /* ---------------------------------------------------------------- helpers */

  function el(tag, className, text) {
    var node = w.document.createElement(tag);
    if (className) { node.className = className; }
    if (text !== undefined && text !== null) { node.textContent = String(text); }
    return node;
  }

  function clear(node) {
    while (node.firstChild) { node.removeChild(node.firstChild); }
  }

  function byId(id) { return w.document.getElementById(id); }

  var toastTimer = null;

  function toast(message, level) {
    var node = byId('toast');
    if (!node) { return; }
    node.textContent = message;
    node.className = 'show' + (level ? ' ' + level : '');
    if (toastTimer) { w.clearTimeout(toastTimer); }
    toastTimer = w.setTimeout(function () { node.className = ''; }, 2600);
  }

  function fail(error) {
    toast(String(error && error.message ? error.message : error), 'error');
  }

  w.PS = {
    push: push,
    on: on,
    reply: reply,
    call: call,
    el: el,
    clear: clear,
    byId: byId,
    toast: toast,
    fail: fail
  };
}(window));
