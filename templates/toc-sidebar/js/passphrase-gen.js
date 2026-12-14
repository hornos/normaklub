/* Offline Hungarian xkcd/Diceware-style passphrase generator for Normaklub.
 * Uses window.crypto.getRandomValues() with rejection sampling (no modulo bias).
 */
(function (root) {
  'use strict';

  var ACCENT_MAP = {
    'á': 'a', 'é': 'e', 'í': 'i', 'ó': 'o', 'ö': 'o', 'ő': 'o', 'ú': 'u', 'ü': 'u', 'ű': 'u',
    'Á': 'A', 'É': 'E', 'Í': 'I', 'Ó': 'O', 'Ö': 'O', 'Ő': 'O', 'Ú': 'U', 'Ü': 'U', 'Ű': 'U'
  };

  function stripAccents(str) {
    return String(str).replace(/[áéíóöőúüűÁÉÍÓÖŐÚÜŰ]/g, function (ch) {
      return ACCENT_MAP[ch] || ch;
    });
  }

  function capitalizeFirst(word) {
    if (!word) return word;
    return word.charAt(0).toUpperCase() + word.slice(1);
  }

  function getCrypto() {
    var c = (typeof window !== 'undefined' && (window.crypto || window.msCrypto)) ||
            (typeof globalThis !== 'undefined' && globalThis.crypto);
    if (c && typeof c.getRandomValues === 'function') return c;
    return null;
  }

  /** Uniform integer in [0, max) using rejection sampling. */
  function randomInt(max, cryptoObj) {
    var c = cryptoObj || getCrypto();
    if (!c) throw new Error('Cryptographic RNG unavailable');
    if (!(max > 0 && max <= 0x100000000)) throw new Error('Invalid range');
    var buf = new Uint32Array(1);
    var limit = Math.floor(0x100000000 / max) * max;
    var val;
    do {
      c.getRandomValues(buf);
      val = buf[0];
    } while (val >= limit);
    return val % max;
  }

  function pickWords(wordList, count, cryptoObj) {
    var out = [];
    for (var i = 0; i < count; i++) {
      out.push(wordList[randomInt(wordList.length, cryptoObj)]);
    }
    return out;
  }

  function formatPassphrase(words, opts) {
    var o = opts || {};
    var keepAccents = o.accents !== false;
    var capitalize = !!o.capitalize;
    var sep = typeof o.separator === 'string' ? o.separator : '-';
    var digit = typeof o.digit === 'number' ? String(o.digit) : '';

    var transformed = words.map(function (w) {
      var s = keepAccents ? w : stripAccents(w);
      return capitalize ? capitalizeFirst(s) : s;
    });

    var joined = transformed.join(sep);
    if (digit !== '') {
      joined += (sep ? sep : '') + digit;
    }
    return joined;
  }

  function entropyBits(wordListLength, wordCount, hasDigit) {
    var bits = wordCount * (Math.log(wordListLength) / Math.LN2);
    if (hasDigit) bits += Math.log(10) / Math.LN2;
    return Math.round(bits * 10) / 10;
  }

  function generatePassphrase(wordList, opts, cryptoObj) {
    var o = opts || {};
    var count = Math.max(3, Math.min(10, parseInt(o.wordCount, 10) || 6));
    var words = pickWords(wordList, count, cryptoObj);
    var digit = o.addDigit ? randomInt(10, cryptoObj) : undefined;
    var text = formatPassphrase(words, {
      accents: o.accents,
      capitalize: o.capitalize,
      separator: o.separator,
      digit: digit
    });
    return {
      words: words,
      digit: digit,
      passphrase: text,
      bits: entropyBits(wordList.length, count, !!o.addDigit)
    };
  }

  // Export for testing / reuse
  var api = {
    stripAccents: stripAccents,
    capitalizeFirst: capitalizeFirst,
    randomInt: randomInt,
    pickWords: pickWords,
    formatPassphrase: formatPassphrase,
    entropyBits: entropyBits,
    generatePassphrase: generatePassphrase
  };
  if (typeof module !== 'undefined' && module.exports) {
    module.exports = api;
  }
  if (root) {
    root.NormaklubPwGen = api;
  }

  function copyToClipboard(text, onDone) {
    if (navigator.clipboard && typeof navigator.clipboard.writeText === 'function') {
      navigator.clipboard.writeText(text).then(function () { onDone(true); }, function () {
        fallbackCopy(text, onDone);
      });
    } else {
      fallbackCopy(text, onDone);
    }
  }

  function fallbackCopy(text, onDone) {
    try {
      var ta = document.createElement('textarea');
      ta.value = text;
      ta.setAttribute('readonly', '');
      ta.style.position = 'fixed';
      ta.style.opacity = '0';
      document.body.appendChild(ta);
      ta.select();
      var ok = document.execCommand('copy');
      document.body.removeChild(ta);
      onDone(!!ok);
    } catch (e) {
      onDone(false);
    }
  }

  function mount() {
    if (typeof document === 'undefined') return;
    var host = document.getElementById('passphrase-generator');
    if (!host || host.dataset.mounted) return;
    host.dataset.mounted = 'true';

    var wordList = root && root.NORMAKLUB_HU_WORDS;
    if (!wordList || !wordList.length) {
      host.textContent = 'A magyar szójegyzék nem töltődött be.';
      return;
    }
    if (!getCrypto()) {
      host.textContent = 'A böngésződ nem támogatja a biztonságos véletlenszám-generálást (Web Crypto API).';
      return;
    }

    host.className = 'pwgen-box';
    host.innerHTML =
      '<div class="pwgen-header">' +
        '<strong>Magyar jelmondat-generátor</strong>' +
        '<span class="pwgen-badge" id="pwgen-entropy"></span>' +
      '</div>' +
      '<div class="pwgen-output-row">' +
        '<output id="pwgen-output" class="pwgen-output" aria-live="polite"></output>' +
        '<div class="pwgen-actions">' +
          '<button type="button" id="pwgen-new" class="pwgen-btn pwgen-btn-primary">Új jelmondat</button>' +
          '<button type="button" id="pwgen-copy" class="pwgen-btn">Másolás</button>' +
        '</div>' +
      '</div>' +
      '<div class="pwgen-controls">' +
        '<label class="pwgen-field">' +
          '<span>Szavak száma</span>' +
          '<select id="pwgen-count">' +
            '<option value="4" selected>4 szó</option>' +
            '<option value="5">5 szó</option>' +
            '<option value="6">6 szó (ajánlott)</option>' +
            '<option value="7">7 szó</option>' +
            '<option value="8">8 szó</option>' +
          '</select>' +
        '</label>' +
        '<label class="pwgen-field">' +
          '<span>Elválasztó</span>' +
          '<select id="pwgen-sep">' +
            '<option value="-">Kötőjel (-)</option>' +
            '<option value=" ">Szóköz</option>' +
            '<option value=".">Pont (.)</option>' +
            '<option value="_">Aláhúzás (_)</option>' +
            '<option value="" selected>Nincs</option>' +
          '</select>' +
        '</label>' +
        '<label class="pwgen-check">' +
          '<input type="checkbox" id="pwgen-accents" checked>' +
          '<span>Ékezetek használata (kikapcsolva: á→a, í→i, ő→o, ű→u)</span>' +
        '</label>' +
        '<label class="pwgen-check">' +
          '<input type="checkbox" id="pwgen-cap" checked>' +
          '<span>Nagy kezdőbetűk</span>' +
        '</label>' +
        '<label class="pwgen-check">' +
          '<input type="checkbox" id="pwgen-digit">' +
          '<span>Véletlen szám hozzáadása</span>' +
        '</label>' +
      '</div>' +
      '<p class="pwgen-note">Helyben, a böngésződben generál (' + wordList.length + ' szavas magyar szójegyzék, <code>crypto.getRandomValues</code>) – semmi nem hagyja el az eszközödet.</p>';

    var outEl = document.getElementById('pwgen-output');
    var entEl = document.getElementById('pwgen-entropy');
    var countEl = document.getElementById('pwgen-count');
    var sepEl = document.getElementById('pwgen-sep');
    var accEl = document.getElementById('pwgen-accents');
    var capEl = document.getElementById('pwgen-cap');
    var digEl = document.getElementById('pwgen-digit');
    var newBtn = document.getElementById('pwgen-new');
    var copyBtn = document.getElementById('pwgen-copy');

    var currentWords = [];
    var currentDigit;

    function render() {
      var addDigit = digEl.checked;
      if (addDigit && typeof currentDigit !== 'number') {
        currentDigit = randomInt(10);
      }
      var text = formatPassphrase(currentWords, {
        accents: accEl.checked,
        capitalize: capEl.checked,
        separator: sepEl.value,
        digit: addDigit ? currentDigit : undefined
      });
      var bits = entropyBits(wordList.length, currentWords.length, addDigit);
      var label = bits >= 65 ? 'Nagyon erős' : (bits >= 55 ? 'Erős' : 'Közepes');
      outEl.textContent = text;
      entEl.textContent = bits + ' bit entrópia · ' + label;
    }

    function regenerate() {
      var count = parseInt(countEl.value, 10) || 6;
      currentWords = pickWords(wordList, count);
      currentDigit = digEl.checked ? randomInt(10) : undefined;
      render();
    }

    newBtn.addEventListener('click', regenerate);
    countEl.addEventListener('change', regenerate);
    sepEl.addEventListener('change', render);
    accEl.addEventListener('change', render);
    capEl.addEventListener('change', render);
    digEl.addEventListener('change', render);

    copyBtn.addEventListener('click', function () {
      var val = outEl.textContent || '';
      if (!val) return;
      copyToClipboard(val, function (ok) {
        copyBtn.textContent = ok ? 'Másolva!' : 'Nem sikerült';
        setTimeout(function () { copyBtn.textContent = 'Másolás'; }, 1600);
      });
    });

    regenerate();
  }

  if (typeof document !== 'undefined') {
    if (document.readyState === 'loading') {
      document.addEventListener('DOMContentLoaded', mount);
    } else {
      mount();
    }
  }
})(typeof window !== 'undefined' ? window : globalThis);
