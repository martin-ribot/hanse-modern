# Changes from MLModern

Hanse Modern 1.204 is an OpenType conversion of the Type 1 fonts of MLModern 1.2 (Math: Latin Modern Math 1.959 with MLModern outlines), modified as listed here. Lengths are in thousandths of an em. "Roman" covers all 34 Roman fonts unless noted; accented letters and matching Greek capitals follow their base letters. Everything taken from New Computer Modern is as it appears in version 7.1.1, released under the GUST Font License.

## Whole family

- Renamed from MLModern to Hanse Modern, with its own version number.
- Capital ẞ (U+1E9E) added in the text fonts, based on New Computer Modern; in the italics, slanted 14 degrees like the other capitals.
- Combining ogonek and mark positioning (`ccmp`, `mark`) added. Combining accents are placed over each letter and kept clear of tall letters, small capitals and the bar of Ø; i and j lose their dot under a combining accent also where no ready-made letter existed, as in j̄ or i̊. The combining dot below (U+0323) is placed under each letter and below its descender.
- Descenders set to one depth: 225 for p and q, 232 for g, j and y; ¿ and ¡ lowered to match (not in the caps fonts, Sans Demi Cond, Sans Quot, or the math italic of subscripts and superscripts).
- Ŧ ŧ added to Roman, Mono and Math; Ŧ redrawn in the Sans.
- Bar of ø shortened (not in the caps fonts).
- Macron made as wide as the dieresis in Roman, Mono and Math, and shortened in the Sans; letters with stacked accents added.
- Hyphen centred in its width, with more white around it in the Roman, Sans, Mono Prop and Math; only centred in Italic, Bold Italic, Unsl and Caps (not in the fixed-width Mono).
- En dash and em dash given white on both sides, at least 15 in the Roman, Mono Prop and Math and 10 in the Sans; two equal dashes in a row joined by kerning (not in the fixed-width Mono).
- Outlines cleaned: overlaps merged, degenerate contours and pinholes removed.

## Text fonts (Roman, Sans, Mono)

- Unicode values added for 41 to 46 existing glyphs, such as ² ³ ¹, Ț ț, ‰ and combining accents.
- Features added: `lnum`, `zero`, `frac`, `locl` (Romanian); `tnum` and completed `onum` and `pnum` where they apply.
- Bar of the slashed zero kept inside the figure; slashed old-style zero added.
- Proportional and old-style figures set closer (not in the fixed-width Mono).
- Kerning extended to accented letters outside the T1 encoding, and added between letters and punctuation (not in the fixed-width Mono).
- Hyphen, en dash and em dash set closer to letters with a stem and to A, and the dashes also to T, V, W and Y (not in the fixed-width Mono).
- Middle dot (·) made as wide as the period (Dunh had it already), and set closer between two l or two L, as in Catalan l·l, also in small capitals (not in the fixed-width Mono).
- Capitals opened before an accented i or j where the accent touched them or nearly did (not in the Mono).

## Roman

- Word space reduced to 80%.
- Italic capitals moved left to align with the upright ones (Italic and Bold Italic).
- Bold narrowed to 1.06 times the width of the regular (it was about 1.15); Bold Italic to 1.087 times the italic (it was about 1.16).
- Bold, Slant Bold and Bold Italic: stems made heavier within the same advances. Dot below (ọ, ụ, ṣ and others) lowered to the line of the descenders. White speck between the horn and the letter closed in ư and Ư (in Bold Italic, only Ư).
- æ and ǽ redrawn with a two-storey a in Italic, Bold Italic and Unsl.
- S and Z widened. Upper serifs of E, F, Œ and Æ and serifs of T shortened. Ǝ redrawn as the mirror image of E.
- Side bearings reduced: b (except in Caps), t (Regular, Bold, Slant and Dunh), u and U (Regular and Bold).
- Middle arm of E, F, Æ, Œ and Ǝ lengthened in Bold, Slant Bold, Bold Italic and Demi, also in the small capitals.
- E, Æ and Œ given more space on the right (not in Italic or Unsl).
- Touching pairs separated, such as f + h and q + j. Kerning with j revised.
- Demi: letters set 14 farther apart; t, u and j spaced as in the Bold.
- s given more space on the left and r slightly less on the right (not in Italic, Unsl or Caps; r not in Roman 5 Regular, 5 Bold and 7 Bold).
- Kerning of a, e, f and o with lowercase letters revised in the upright and slanted fonts; kerning of lowercase letters, and of capitals with lowercase, revised and completed in Italic, Bold Italic and Unsl.
- F set closer to i and í (not in Caps), and also to ì in Italic, Bold Italic and Unsl.
- Kerning of diagonals, K, X and T with round letters tightened (not in Italic or Unsl).
- Cedilla replaced with one based on TeX Gyre Schola.
- Small capitals (`smcp`, `c2sc`) added: from Roman Caps 10 in Roman and Slant 10, 12 and 17; from New Computer Modern in Bold, Italic, Bold Italic and Slant Bold 10.
- ß in small capitals is a small capital ẞ instead of SS, also in Roman Caps.
- Small-cap accents corrected; dieresis corrected in the bold and small caps; Ǖ ǖ added.

## Sans

- Outlines replaced with those of Latin Modern Sans, which are lighter. They were then thickened to match the Roman: stems by 5 to 7 in Sans 8, 9, 10 and 12, and by 4 (capitals 11 to 12) in Sans 10 Bold, with their obliques.
- Signs such as + − = < > | # ¶ and the bar of % thickened to the stroke of the Roman in Sans 8 to 17 (regular weight).
- Word space reduced to 75%. Oblique styles moved left by 44.
- Bold and Quotation Bold narrowed to 1.06 times the width of the regular (it was about 1.10).
- S, Z, C and G widened, T narrowed.
- Descenders also lengthened in Sans Demi Cond, by 11 to 17, and slightly in the regular weight of Sans Quot, which keep their short proportions.
- Capitals set closer in Sans 10 Bold, Demi Cond and Quot Bold; round capitals set closer in all Sans Quot fonts.
- Kerning of V, and of L with round capitals, revised.
- Side bearings of A, J, K, T, U and Z reduced; also those of B and P (except in Sans Quot), C and G (regular weight of Sans 8 to 17), and V, X and Y (Bold, Demi Cond and Quot).
- Extended Latin added, based on New Computer Modern Sans.
- Small capitals (`smcp`, `c2sc`) added in Sans 8 to 17, with accented letters, a small capital ẞ for ß, and kerning.
- Cedilla replaced with one based on TeX Gyre Heros.

## Mono

- Outlines replaced with those of Latin Modern Mono, which are lighter.
- O, Q and G widened within the same advance in the fixed-width fonts.
- Mono Prop: word space reduced to 80%, letters set 14 closer on each side, b and t set closer, S and Z widened.
- Letter *a* moved right by 12 in Mono Lt Cond.
- æ and ǽ redrawn with a two-storey a in Mono 10 Italic.
- Hook above (ả, ỏ and others) kept clear of the letter.
- Mono Caps: ß is a small capital ẞ in one cell instead of SS; marks of ĥ, ḥ and ḧ moved to the middle of the letter.
- Cedilla replaced with one based on TeX Gyre Cursor.

## Math

- The 2,981 glyphs that still had the thin strokes of Latin Modern Math brought to the weight of MLModern, using MLModern 2.0a; ≊ ≌ ⪉ ⪊ redrawn without the stray hairline they have there.
- Upright letters given the changes made in the Roman: b, r, s, t, u, U, S, Z, E, F, T, Œ, Æ, descenders, ø, ¿, ¡ and cedillas.
- Math italic S and Z widened in proportion to E, as in the Roman.
- Letters and signs that came from the 10 pt design redrawn from the Roman of each size.
- Math 5, 6, 7, 8, 9, 10 and 12 Bold added, with the same characters as the Regular:
  - Italic and Greek letters and basic symbols from the bold math fonts of MLModern (5, 7 and 10 pt), narrowed like the Roman Bold and Bold Italic: letters 1.09 times the width of the Regular, symbols 1.05 to 1.08. The weight of 6, 8 and 9 was adjusted to fit between them; 12 is based on the 10 pt design.
  - Upright letters, figures and text signs from the Roman Bold, with its lowered dot below; the stems of the other letters thickened to match.
  - All other symbols, large operators, delimiters and extensible pieces thickened to match, along with fraction and radical rules.
- Bold letters and digits of the Regular (`\symbf`, `\symbfit`) taken from the Bold of the same size.
- Assembled delimiters ([ ] { } ( ) ⌈ ⌉ ⌊ ⌋) corrected, so that their pieces join without gaps and reach the requested height.
- Double-struck letters, digits and signs (72) replaced with ones with serifs in all Math fonts, Regular and Bold, with versions for subscripts and superscripts. They are based on New Computer Modern Math (its stylistic set `ss03`), adapted to the widths, stems and serifs of each size; ⅀ and ℼ redrawn from Σ and π. The geometric ones of Latin Modern Math are kept in `ss01`.
- Math accents of the upright capitals moved to the position they have in the Roman.
- Math circumflex lowered by 72; flattened accents (`flac`) used from a height of 600.
