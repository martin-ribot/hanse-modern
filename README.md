# Hanse Modern

Hanse Modern is an OpenType family in the Computer Modern tradition, for text and mathematics. It is based on [MLModern](https://ctan.org/pkg/mlmodern), Daniel Benjamin Miller's sturdier version of Latin Modern, with revised spacing, kerning and letterforms, and more characters and OpenType features.

![Specimen of Hanse Modern](images/specimen.png)

## What is different

- **Spacing.** Narrower word spaces; italic capitals that no longer look indented at the start of a line; kerning revised in the Roman and the Sans, and extended to accented letters and punctuation.
- **Weight.** The Sans and Mono are lighter, so that they match the Roman. The bold is no longer extended: it runs about 6% wider than the regular instead of 15%.
- **Letterforms.** Longer descenders, wider *S* and *Z*, shorter serifs on *E*, *F* and *T*, new cedillas, and a real capital ẞ.
- **Features.** Small capitals, tabular and proportional figures, lining and old-style figures, slashed zero, fractions, Romanian forms and mark positioning. Not every font has every feature.
- **Math.** All symbols share the weight of the letters, and there is a complete bold, with large operators and delimiters.

[CHANGES.md](CHANGES.md) lists all the differences from MLModern; [CHANGELOG.md](CHANGELOG.md) lists what changed in each version of Hanse Modern.

## Fonts

The 88 fonts are in [`fonts/`](fonts). The number in each name is the optical size in points.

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
| Math | 5, 6, 7, 8, 9, 10, 12, 17 | Regular; Bold (5–10, 12) |

Small capitals (`smcp`, `c2sc`) are available in Roman 10 (all styles), 12 and 17 Regular, Roman Slant 10, 12 and 17, and all sizes of Sans.

## Installation

Download the fonts and install the `.otf` files as usual on your system. On Linux, copy them to `~/.local/share/fonts` and run `fc-cache -f`.

## Usage

Each optical size is a separate family. These two libraries choose the right one for each text size, in text and math.

### Typst

Copy [`typst/hanse-modern.typ`](typst/hanse-modern.typ) next to your document:

```typst
#import "hanse-modern.typ" as hm
#show: hm.hanse-modern
```

Double-struck letters such as ℝ have serifs; for the geometric ones, without serifs, use `#show: hm.hanse-modern.with(geometric-bb: true)`. To set text in the Sans, use `#set text(font: hm.sans)`. For bold equations, use `#show math.equation: set text(weight: "bold")`. Other settings, such as the font for code, are changed with Typst's normal rules.

After text emphasized with `_..._`, the library adds a small space, so that the slanted last letter does not run into what follows, as `\textit` does in LaTeX. To turn it off, use `#show: hm.hanse-modern.with(italic-correction: false)`.

### LaTeX

The package works with LuaLaTeX and XeLaTeX. Install it in your personal TeX folder, which this command shows (often `~/texmf`):

```sh
kpsewhich -var-value=TEXMFHOME
```

Inside that folder, copy:

- the `.otf` files to `fonts/opentype/hanse-modern/`
- [`latex/hanse-modern.sty`](latex/hanse-modern.sty) to `tex/latex/hanse-modern/`

Then, in your document:

```latex
\usepackage{hanse-modern}
```

If you prefer not to install anything, copy `hanse-modern.sty` next to your document and give the folder of the fonts, with the final slash:

```latex
\usepackage[path=/path/to/fonts/]{hanse-modern}
```

The options `nomath`, `variablett` and `lighttt` work as in the `mlmodern` package. `\boldmath` sets whole formulas in bold; `\symbf` and `\symbfit` give single bold letters. Double-struck letters (`\mathbb`) have serifs; the option `geometric-bb` gives the geometric ones, without serifs.

### Other programs

The geometric double-struck letters are in the stylistic set `ss01`.

Choose the family closest to your text size, such as Hanse Modern Roman 10 for body text and Hanse Modern Roman 17 for titles.

## License and credits

Hanse Modern is distributed under the [LaTeX Project Public License 1.3c](LICENSE.txt) or later. The Math fonts and the shapes listed below also derive from works under the [GUST Font License](GUST-FONT-LICENSE.txt), which is based on the LPPL.

- MLModern 1.2 and 2.0a, by Daniel Benjamin Miller
- Latin Modern and Latin Modern Math, by B. Jackowski, J. M. Nowacki, P. Strzelczyk and P. Pianowski
- New Computer Modern 7.1.1, by Antonis Tsolomitis: capital ẞ, extended Latin in the Sans, some small capitals, double-struck letters
- TeX Gyre Schola, Heros and Cursor, by B. Jackowski and J. M. Nowacki: cedillas

This is a modified version, not an official release of any of these fonts, and their authors do not support it. Please report problems here. The original MLModern is available from [CTAN](https://ctan.org/pkg/mlmodern).
