#!/usr/bin/env node
/*
 * build_glyphs.js — BUILD-TIME ONLY. Never shipped inside the .rbz.
 *
 * Converts a Nunito TTF into the compact glyph-outline JSON that HtuScalePlusPlus's
 * viewport text renderer consumes. This exists because View#draw_text in the
 * SketchUp Ruby API cannot rotate text and never could, so dimension labels that
 * align to an axis's screen direction must be drawn as filled vector outlines.
 *
 * WHY NOT the classic three.js / typeface.js schema: its `q` command puts the
 * DESTINATION point first and the CONTROL point second — the opposite of SVG and
 * of HTML canvas. That inversion is a real trap (it is the reason the reference
 * product's font files are so easy to misparse). We control both producer and
 * consumer, so we emit opentype.js's own command vocabulary directly and skip the
 * legacy packing entirely.
 *
 * USAGE
 *   cd tools && npm install && node build_glyphs.js
 *
 * INPUT   tools/fonts/Nunito-Bold.ttf   (SIL OFL 1.1)
 *
 *         GETTING A REAL STATIC BOLD IS FIDDLIER THAN IT LOOKS. Three traps, all
 *         hit during initial setup:
 *
 *         1. github.com/google/fonts/ofl/nunito/static/Nunito-Bold.ttf is GONE
 *            (404) — Nunito is shipped as a variable font now.
 *         2. Nunito[wght].ttf, the variable file, parses in opentype.js as its
 *            DEFAULT instance, which reports itself as "Nunito ExtraLight". Far too
 *            light to read as a dimension label over a model. opentype.js 1.3.4
 *            cannot instance a variable font at wght=700.
 *         3. Asking fonts.googleapis.com with an old-IE user agent yields an EOT
 *            file, which opentype.js rejects outright.
 *
 *         What actually works — an Android 4 user agent makes Google serve plain
 *         TrueType:
 *
 *           UA="Mozilla/5.0 (Linux; U; Android 4.0.3; en-us) AppleWebKit/534.30 \
 *           (KHTML, like Gecko) Version/4.0 Mobile Safari/534.30"
 *           url=$(curl -fsSL -A "$UA" \
 *             "https://fonts.googleapis.com/css2?family=Nunito:wght@700" \
 *             | grep -o 'https://[^)]*')
 *           curl -fsSL -A "$UA" -o tools/fonts/Nunito-Bold.ttf "$url"
 *
 *         Verify before trusting it: the assertion below refuses to build unless
 *         the font reports subfamily Bold, precisely so trap 2 cannot ship.
 *
 *         The OFL explicitly permits embedding and redistributing a derived subset
 *         inside commercial software. Keep OFL.txt beside the TTF and ship it in
 *         the extension's assets/glyphs/ directory.
 *
 * OUTPUT  src/htu_scale++/assets/glyphs/nunito-bold.json
 */

'use strict';

const fs = require('fs');
const path = require('path');
const opentype = require('opentype.js');

const FONT_IN = process.env.GLYPH_FONT ||
  path.join(__dirname, 'fonts', 'Nunito-Bold.ttf');

// GLYPH_OUT lets `rake glyphs:verify` regenerate into a temp directory and
// byte-compare against the committed asset, which is the only way to prove the
// committed JSON actually corresponds to the pinned TTF.
const JSON_OUT = process.env.GLYPH_OUT ||
  path.join(__dirname, '..', 'src', 'htu_scale++', 'assets', 'glyphs', 'nunito-bold.json');

/*
 * The character subset.
 *
 * Digits, both letter cases, and the punctuation that SketchUp's four LengthFormat
 * modes can emit. The apostrophe and quote are mandatory: architectural format
 * renders feet and inches as 4' 6". The solidus is mandatory for fractional format
 * (3 1/2"). Uppercase is included even though dimension strings never need it,
 * because the same renderer draws toolbar tooltips, and a missing-glyph bug at
 * runtime is far more expensive than the ~9 KB the extra outlines cost.
 */
const CHARSET = [
  ' ',
  '0123456789',
  'abcdefghijklmnopqrstuvwxyz',
  'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
  '\'"',            // feet / inch marks
  '()[]{}',         // grouping
  '+-*/=',          // arithmetic and ratio
  '.,:;',           // separators
  '?!#%',           // misc labels
  '×°'    // multiplication sign, degree
].join('');

/* Font units are integers at unitsPerEm resolution. At the 10-40px sizes we draw,
 * sub-unit precision is invisible, and rounding roughly halves the JSON. */
const round = (n) => Math.round(n);

/*
 * opentype.js emits degenerate segments — the very first commands of Nunito's '0'
 * are ["M",300,-8] immediately followed by ["L",300,-8], a zero-length lineTo. Left
 * in, every one of those becomes a duplicate vertex that the Ruby tessellator has to
 * detect and discard on every frame. Strip them once here instead.
 */
function encodeCommands(pathObj) {
  const out = [];
  let cx = null;
  let cy = null;

  for (const c of pathObj.commands) {
    switch (c.type) {
      case 'M':
        out.push(['M', round(c.x), round(c.y)]);
        cx = round(c.x); cy = round(c.y);
        break;

      case 'L': {
        const x = round(c.x);
        const y = round(c.y);
        if (x === cx && y === cy) break; // zero-length: drop
        out.push(['L', x, y]);
        cx = x; cy = y;
        break;
      }

      case 'Q': {
        const x = round(c.x);
        const y = round(c.y);
        const x1 = round(c.x1);
        const y1 = round(c.y1);
        // A quadratic whose control point and endpoint all coincide with the
        // current point encloses no area and contributes nothing.
        if (x === cx && y === cy && x1 === cx && y1 === cy) break;
        out.push(['Q', x1, y1, x, y]);
        cx = x; cy = y;
        break;
      }

      case 'C': {
        const x = round(c.x);
        const y = round(c.y);
        out.push(['C', round(c.x1), round(c.y1), round(c.x2), round(c.y2), x, y]);
        cx = x; cy = y;
        break;
      }

      case 'Z':
        out.push(['Z']);
        cx = null; cy = null;
        break;

      default:
        throw new Error(`Unhandled opentype command type: ${c.type}`);
    }
  }
  return out;
}

function main() {
  if (!fs.existsSync(FONT_IN)) {
    console.error(`\nFont not found: ${FONT_IN}`);
    console.error('Download Nunito from https://fonts.google.com/specimen/Nunito');
    console.error('and place Nunito-Bold.ttf (plus OFL.txt) in tools/fonts/.\n');
    process.exit(1);
  }

  const font = opentype.loadSync(FONT_IN);
  const os2 = (font.tables && font.tables.os2) || {};

  const family = font.names.fontFamily ? font.names.fontFamily.en : '';
  const subfamily = font.names.fontSubfamily ? font.names.fontSubfamily.en : '';

  /*
   * Guard against trap 2 in the header: a variable Nunito parses as its default
   * instance and identifies as "Nunito ExtraLight" / "Regular". Shipping that
   * silently produces hairline dimension text that is unreadable over a model, and
   * nothing downstream would ever tell you. Fail loudly instead.
   */
  const looksBold = /bold/i.test(subfamily) ||
                    (os2.usWeightClass && os2.usWeightClass >= 600);
  if (!looksBold) {
    console.error(`\nRefusing to build: "${family} / ${subfamily}" is not a Bold weight`);
    console.error(`  usWeightClass = ${os2.usWeightClass}`);
    console.error('  See the header of this file for how to fetch a real static Bold.\n');
    process.exit(1);
  }

  const glyphs = {};
  const missing = [];
  const empty = [];

  for (const ch of CHARSET) {
    const glyph = font.charToGlyph(ch);

    // charToGlyph falls back to .notdef (index 0) for anything absent.
    if (!glyph || glyph.index === 0) {
      missing.push(ch);
      continue;
    }

    // glyph.path is in raw font units with Y pointing UP, which is what we want.
    // glyph.getPath(x, y, size) would scale and flip Y for us — we deliberately
    // avoid it so the asset stays resolution-independent and the Ruby side owns
    // the transform.
    const cmds = encodeCommands(glyph.path);

    // Space legitimately has no outline; anything else that is empty is a bug.
    if (cmds.length === 0 && ch !== ' ') empty.push(ch);

    glyphs[ch] = { adv: round(glyph.advanceWidth), cmds };
  }

  if (missing.length) {
    console.error(`\nFont lacks glyphs for: ${JSON.stringify(missing.join(''))}`);
    process.exit(1);
  }
  if (empty.length) {
    console.error(`\nEmpty outlines for: ${JSON.stringify(empty.join(''))}`);
    process.exit(1);
  }

  const asset = {
    family: font.names.fontFamily ? font.names.fontFamily.en : 'Nunito',
    subfamily: font.names.fontSubfamily ? font.names.fontSubfamily.en : 'Bold',
    license: 'SIL Open Font License 1.1',
    unitsPerEm: font.unitsPerEm,
    ascender: round(font.ascender),
    descender: round(font.descender),
    capHeight: os2.sCapHeight ? round(os2.sCapHeight) : null,
    xHeight: os2.sxHeight ? round(os2.sxHeight) : null,
    glyphs
  };

  fs.mkdirSync(path.dirname(JSON_OUT), { recursive: true });
  fs.writeFileSync(JSON_OUT, JSON.stringify(asset));

  const kb = (fs.statSync(JSON_OUT).size / 1024).toFixed(1);
  const cmdCount = Object.values(glyphs).reduce((n, g) => n + g.cmds.length, 0);
  console.log(`\nWrote ${JSON_OUT}`);
  console.log(`  ${Object.keys(glyphs).length} glyphs, ${cmdCount} commands, ${kb} KB`);
  console.log(`  unitsPerEm=${asset.unitsPerEm} ascender=${asset.ascender} ` +
              `descender=${asset.descender} capHeight=${asset.capHeight}\n`);
}

main();
