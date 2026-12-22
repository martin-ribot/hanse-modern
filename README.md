# Hanse Modern

Hanse Modern is an OpenType family in the Computer Modern tradition, for text and mathematics. It is based on [MLModern](https://ctan.org/pkg/mlmodern), Daniel Benjamin Miller's sturdier version of Latin Modern, with revised spacing, kerning and letterforms, and more characters and OpenType features.

![Specimen of Hanse Modern](images/specimen.png)

## What is different

- **Spacing.** Narrower word spaces; italic capitals that no longer look indented at the start of a line; kerning revised in the Roman and extended to accented letters.
- **Weight.** The Sans and Mono are lighter, so that they match the Roman. The bold is no longer extended: it runs about 6% wider than the regular instead of 15%.
- **Letterforms.** Longer descenders, wider *S* and *Z*, shorter serifs on *E*, *F* and *T*, new cedillas, and a real capital ẞ.
- **Features.** Small capitals, tabular and proportional figures, lining and old-style figures, slashed zero, fractions, Romanian forms and mark positioning. Not every font has every feature.
- **Math.** All symbols share the weight of the letters.

[CHANGES.md](CHANGES.md) has the full list.

## Fonts

The 81 fonts are in [`fonts/`](fonts). The number in each name is the optical size in points.

| Family | Sizes | Styles |
| --- | --- | --- |
| Roman | 5, 6, 7, 8, 9, 10, 12, 17 | Regular; Bold (5–10, 12); Italic (7–10, 12); Bold Italic (10) |
| Roman Slant | 8, 9, 10, 12, 17 | Regular; Bold (10) |
| Roman Caps, Demi, Dunh | 10 | Regular, Oblique |
| Roman Unsl | 10 | Regular (upright italic) |
| Sans | 8, 9, 10, 12, 17 | Regular, Oblique; Bold, Bold Oblique (10) |
| Sans Quot | 8 | Regular, Oblique, Bold, Bold Oblique |
| Sans Demi Cond | 10 | Regular, Oblique |
| Mono | 8, 9, 10, 12 | Regular; Italic (10) |
| Mono Slant, Mono Caps | 10 | Regular; Oblique (Caps) |
| Mono Lt, Mono Lt Cond | 10 | Regular, Oblique; Bold, Bold Oblique (Lt) |
| Mono Prop, Mono Prop Lt | 10 | Regular, Oblique; Bold, Bold Oblique (Prop Lt) |
| Math | 5, 6, 7, 8, 9, 10, 12, 17 | Regular |

`Hanse Modern Math`, without a number, is the 10 pt design.

Small capitals (`smcp`, `c2sc`) are available in Roman 10 (all styles), 12 and 17 Regular, Roman Slant 10, 12 and 17, and all sizes of Sans.

## Installation

Download the fonts and install the `.otf` files as usual on your system. On Linux, copy them to `~/.local/share/fonts` and run `fc-cache -f`.

## Usage

Each optical size is a separate family.

Typst:

```typst
#set text(font: "Hanse Modern Roman 10")
#show math.equation: set text(font: "Hanse Modern Math")
#show raw: set text(font: "Hanse Modern Mono 10")
```

LuaLaTeX or XeLaTeX:

```latex
\usepackage{unicode-math}
\setmainfont{HanseModernRoman10}[
  Extension = .otf, UprightFont = *-Regular, BoldFont = *-Bold,
  ItalicFont = *-Italic, BoldItalicFont = *-BoldItalic]
\setmathfont{HanseModernMath-Regular.otf}
```

## License and credits

Hanse Modern is distributed under the [LaTeX Project Public License 1.3c](LICENSE.txt) or later. The Math fonts and the shapes listed below also derive from works under the [GUST Font License](GUST-FONT-LICENSE.txt), which is based on the LPPL.

- MLModern 1.2 and 2.0a, by Daniel Benjamin Miller
- Latin Modern and Latin Modern Math, by B. Jackowski, J. M. Nowacki, P. Strzelczyk and P. Pianowski
- New Computer Modern, by Antonis Tsolomitis: capital ẞ, extended Latin in the Sans, some small capitals
- TeX Gyre Schola, Heros and Cursor, by B. Jackowski and J. M. Nowacki: cedillas

This is a modified version, not an official release of any of these fonts, and their authors do not support it. Please report problems here. The original MLModern is available from [CTAN](https://ctan.org/pkg/mlmodern).
