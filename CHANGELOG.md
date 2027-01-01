# Changelog

Changes in each version of Hanse Modern, newest first. Lengths are in thousandths of an em. For the full list of differences from MLModern, see [CHANGES.md](CHANGES.md).

## 1.204 – 2027-01-01

- **Middle dot and Catalan *l·l*.** The middle dot (·) had the width of a math sign, 777 in Roman 10, and words such as *fal·lera* fell apart. It is now as wide as the period in the Roman, the Sans and Mono Prop. Between two *l* or two *L*, also in small capitals, it is closer still, with no feature to turn on. Dunh, whose dot was already narrow, only gets the closer *l·l*. Lines with middle dots, as in *N·m* or *Hamburg · Lübeck*, may break differently.

## 1.203 – 2026-12-29

- **Hyphen beside stems.** The hyphen is now closer to the letters with a stem, on both sides, in the Roman, the Sans and Mono Prop. In the italics this changes fewer letters. Lines with hyphens may break differently.
- **Dashes beside letters.** The same for the en dash and the em dash (– —), as in *e–b*, *n—o* or *Madrid–Paris*. They are also closer to *A*, *T*, *V*, *W* and *Y*, as in *—Ana—* or *Paris–Vienna*. *A* is closer to the hyphen too, and so is *W* before it in Sans Quotation. Two equal dashes in a row still make one line. Lines with dashes may break differently.
- **F before i.** The *i* stood apart from the *F*, as in *Final*, while the *r* of *Frente* was close to it. *Fi* and *Fí* are now closer in all the Roman except the Caps.
- **Middle arm of E and F.** In the bolds of the Roman and the Math and in Roman Demi, the middle arm was shorter for its letter than in the regular fonts. It now has the same proportion to the top arm as in the regular of the same size. The same in the accented letters, *Æ*, *Œ*, *Ǝ*, the small capitals and the bold letters of the regular Math.

## 1.202 – 2026-12-28

- **Typst library.** A bug was fixed where the small space after text emphasized with `_..._` could keep Typst from settling the layout, with the warning "document did not converge within five attempts", in documents with margin notes. The library does not add this space before a comma, a period or an ellipsis, as in `_word_,`. It now also leaves it out if you type a space before the sign, as in `_word_ …`.

The fonts change only in their version number.

## 1.201 – 2026-12-28

- **Hyphen.** The hyphen is centred in its width and has more white around it in the Roman, the Sans, Mono Prop and the Math. It sat to the left, almost touching the letter before it, as in *YouTube-Link*. In the italics, Unsl and Caps it is only centred. In the Math, the hyphens of superscripts and subscripts change in the same way. *T*, *V*, *W* and *Y* keep the white they had beside it. Lines with hyphens may break differently.
- **Dashes.** The en dash and the em dash (– —) have white on both sides, at least 15 in the Roman, Mono Prop and the Math and 10 in the Sans. They almost touched the letters, as in *Madrid–Paris*. Two equal dashes in a row still make one line, now by kerning, and also do so in the italics, Unsl, Caps and the small sizes, where they were apart. Lines with dashes may break differently.

## 1.200 – 2026-12-27

- **ß in small capitals.** *ß* is now a small capital *ẞ* instead of SS, in all the fonts with small capitals. In the Sans and Roman, a capital *ẞ* turned into a small capital (`c2sc`) also takes this form. German text in small capitals may break into lines differently.
- **Dot below.** The combining dot below (U+0323) is placed under each letter, as in *ẉ* or *ḳ*, in all fonts.
- **Letters with horn.** In the fixed-width Mono, a bug was fixed that made the horn of *Ơ* separate from the *O*. The same in the small capital *ơ* of Mono Caps 10. In the bolds of the Roman and the Math, a small white speck between the horn and the letter in *ư* and *Ư* was closed.
- **Cleaner outlines.** *S* and *Z* in the Roman, Mono Prop and Math, *S*, *Z*, *C* and *G* in the Sans, and *O*, *Q* and *G* in the Mono no longer show small nicks and uneven edges at large sizes.

Smaller corrections: accents of the Vietnamese small capitals with horn, such as *ớ* and *ử*, raised clear of the letter in Roman and Slant 10, 12 and 17, Roman Caps 10 and, for the hook, Mono Caps 10; marks of *ĥ*, *ḥ* and *ḧ* in Mono Caps 10 moved to the middle of the letter; and capital *ẞ* of the italics now slants at the correct angle.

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
