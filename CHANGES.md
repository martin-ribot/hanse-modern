# Changes from MLModern

Hanse Modern 1.001 is an OpenType conversion of the Type 1 fonts of MLModern 1.2 (Math: Latin Modern Math 1.959 with MLModern outlines), modified as listed here. Lengths are in thousandths of an em. "Roman" covers all 34 Roman fonts unless noted; accented letters and matching Greek capitals follow their base letters.

## Whole family

- Renamed from MLModern to Hanse Modern, with its own version number.
- Capital ẞ (U+1E9E) added in the text fonts, based on New Computer Modern. In Roman and Slant 10, 12 and 17 Regular, Caps and Dunh, it is based on the ẞ of NewCM10-Regular, whose outline is identical to the one in New Computer Modern 7.1.1, released under the GUST Font License.
- Combining ogonek and mark positioning (`ccmp`, `mark`) added.
- Ŧ ŧ added to Roman, Mono and Math; Ŧ redrawn in the Sans.
- Bar of ø shortened (not in the caps fonts).
- Macron made as wide as the dieresis in Roman, Mono and Math; letters with stacked accents added.
- Outlines cleaned: overlaps merged, degenerate contours and pinholes removed.

## Text fonts (Roman, Sans, Mono)

- Unicode values added for 41 to 46 existing glyphs, such as ² ³ ¹, Ț ț, ‰ and combining accents.
- Features added: `lnum`, `zero`, `frac`, `locl` (Romanian); `tnum` and completed `onum` and `pnum` where they apply.
- Bar of the slashed zero kept inside the figure; slashed old-style zero added.
- Proportional and old-style figures set closer (not in the fixed-width Mono).
- Kerning extended to accented letters outside the T1 encoding (not in the fixed-width Mono).

## Roman

- Word space reduced to 80%.
- Italic capitals moved left to align with the upright ones (Italic and Bold Italic).
- Bold narrowed to 1.06 times the width of the regular (it was about 1.15); Bold Italic to 1.087 times the italic (it was about 1.16).
- Descenders of p q g j y lengthened by 4 to 33; ¿ and ¡ lowered to match (not in the caps fonts).
- S and Z widened. Upper serifs of E and F and serifs of T shortened.
- Side bearings reduced: b (except in Caps), t (Regular, Bold, Slant and Dunh), u and U (Regular and Bold).
- E, Æ and Œ given more space on the right (not in Italic or Unsl).
- Touching pairs separated, such as f + h and q + j. Kerning with j revised in Regular and Bold.
- Kerning of diagonals, K, X and T with round letters tightened (not in Italic or Unsl).
- Cedilla replaced with one based on TeX Gyre Schola.
- Small capitals (`smcp`, `c2sc`) added: from Roman Caps 10 in Roman and Slant 10, 12 and 17; from New Computer Modern in Bold, Italic, Bold Italic and Slant Bold 10.
- Small-cap accents corrected; dieresis corrected in the bold and small caps; Ǖ ǖ added.

## Sans

- Outlines replaced with those of Latin Modern Sans, which are lighter.
- Word space reduced to 75%. Oblique styles moved left by 44.
- Bold and Quotation Bold narrowed to 1.06 times the width of the regular (it was about 1.10).
- S, Z, C and G widened, T narrowed.
- Side bearings of A, J, K, T, U and Z reduced; also those of B and P (except in Sans Quot), C and G (regular weight of Sans 8 to 17), and V, X and Y (Bold, Demi Cond and Quot).
- Descenders lengthened; ¿ and ¡ lowered.
- Extended Latin added, based on New Computer Modern Sans.
- Small capitals (`smcp`, `c2sc`) added in Sans 8 to 17, with accented letters and kerning.
- Cedilla replaced with one based on TeX Gyre Heros.

## Mono

- Outlines replaced with those of Latin Modern Mono, which are lighter.
- O, Q and G widened within the same advance in the fixed-width fonts.
- Mono Prop: word space reduced to 80%, letters set 14 closer on each side, b and t set closer, S and Z widened.
- Letter a moved right by 12 in Mono Lt Cond.
- Cedilla replaced with one based on TeX Gyre Cursor.

## Math

- The 2,981 glyphs that still had the thin strokes of Latin Modern Math brought to the weight of MLModern, using MLModern 2.0a; ≊ ≌ ⪉ ⪊ redrawn without the stray hairline they have there.
- Upright letters given the changes made in the Roman: b, t, u, U, S, Z, E, F, T, descenders, ø, ¿, ¡ and cedillas.
- Letters and signs that came from the 10 pt design redrawn from the Roman of each size.
- Math 5, 6, 7, 8, 9, 10 and 12 Bold added, with the same characters as the Regular:
  - Italic and Greek letters and basic symbols from the bold math fonts of MLModern (5, 7 and 10 pt), narrowed like the Roman Bold and Bold Italic: letters 1.09 times the width of the Regular, symbols 1.05 to 1.08. The weight of 6, 8 and 9 was adjusted to fit between them; 12 is based on the 10 pt design.
  - Upright letters, figures and text signs from the Roman Bold.
  - All other symbols, large operators, delimiters and extensible pieces thickened to match, along with fraction and radical rules.
- Double-struck letters, digits and signs (72) replaced with ones with serifs in all Math fonts, Regular and Bold, with versions for subscripts and superscripts. They are based on New Computer Modern Math (its stylistic set `ss03`), adapted to the widths, stems and serifs of each size; ⅀ and ℼ redrawn from Σ and π. The geometric ones of Latin Modern Math are kept in `ss01`.
- Math accents of the upright capitals moved to the position they have in the Roman.
- Math circumflex lowered by 72; flattened accents (`flac`) used from a height of 600.
