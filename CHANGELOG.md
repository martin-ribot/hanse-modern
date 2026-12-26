# Changelog

Changes in each version of Hanse Modern, newest first. Lengths are in thousandths of an em. For the full list of differences from MLModern, see [CHANGES.md](CHANGES.md).

## 1.100 – 2026-12-26

- **Kerning.** Many pairs of lowercase letters revised in the Roman, upright and italic, such as *oa*, *eo*, *fa* and *rn*. Kerning added between letters and punctuation in the Roman, the Sans and Mono Prop. Capitals no longer run into accented letters such as *ï* and *ī*.
- **Bold.** Stems 8 units heavier in the Roman Bold, Slant Bold, Bold Italic and Math Bold, and 4 in Sans 10 Bold. The capitals of the bold Sans are set closer.
- **Sans.** Sans 8, 9, 10 and 12 are slightly heavier, to match the Roman beside them. Signs such as + = < > are thicker in Sans 8 to 17, and the macron is shorter in all the Sans.
- **Descenders.** The same depth in all fonts except Sans Demi Cond and Sans Quot.
- **Italics.** *æ* redrawn with a two-storey *a* in the italics of the Roman, Mono 10 Italic and Roman Unsl.
- **Double-struck letters.** ℝ, ℕ and the others now have serifs. The geometric ones are in the stylistic set `ss01`, and the included libraries for Typst and LaTeX set them with the new option `geometric-bb`.
- **Math.** A bug was fixed where tall brackets and braces showed gaps. Italic *S* and *Z* are wider. The bold letters of the regular Math now come from the Math Bold of the same size.
- **Typst library.** A small space after text emphasized with `_..._` keeps the slanted last letter from running into what follows; `italic-correction: false` turns it off. The options `raw-font`, `raw-size`, `math-font`, `strong-delta`, `synthetic-scripts` and `families` were removed; use Typst's normal set and show rules instead.

Smaller corrections: combining accents and some accented letters placed over the middle of the letter and clear of it, above all in the Sans, the obliques and the bolds; improved spacing of *s* and *r* in the Roman, of *j* and *u* in Slant and Dunh, and of all the letters in Roman Demi; short top serif in *Œ* and *Æ*, and *Ǝ* redrawn to match *E*; small capitals of the Sans thickened to match the lowercase; letters of Latin Extended-B in the Sans obliques moved to their place; math accents and upright *E*, *s* and *r* of the Math placed and spaced as in the Roman; and small flaws in the outlines of *g*, *y*, *f*, *?* and other characters were corrected.

## 1.001 – 2026-12-22

- Math Bold added in 5, 6, 7, 8, 9, 10 and 12 pt, with the same characters as the regular Math.
- Stray hairline removed from ≊ ≌ ⪉ ⪊ in the regular Math fonts.
- Libraries for LaTeX and Typst added, which choose the optical size from the text size.

## 1.000 – 2026-12-22

- First release: 81 fonts (Roman, Sans, Mono and Math), based on MLModern 1.2.
