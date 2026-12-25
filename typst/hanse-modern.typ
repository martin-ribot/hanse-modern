// hanse-modern.typ: automatic optical sizes for Hanse Modern
//
// In Hanse Modern, each optical size is a separate family ("Hanse Modern Roman 10",
// "Hanse Modern Roman 12"...). This library picks the right one for each piece of text
// from its size, weight and style, as the .fd files of lmodern do in LaTeX. It works with
// any template.
//
// Usage:
//   #import "hanse-modern.typ" as hm
//   #show: hm.hanse-modern
//
// From there on, all text set in a Hanse Modern family gets its optical size by itself,
// including text resized with `set text(size: ...)`, headings, footnotes, superscripts,
// code and equations. To change the family, name any size of the new one; the number is
// corrected automatically:
//   #set text(font: hm.sans)            // or "Hanse Modern Sans 10", it is the same
//   #show heading: set text(font: hm.sans)
//
// Text in other fonts is left alone, so fonts can be mixed freely.
//
// hanse-modern() has two arguments:
//   font: the text family (roman by default; none leaves it unchanged).
//   geometric-bb: true sets double-struck letters (ℝ, bb(R)) in the geometric style, without
//   serifs.
// Everything else is changed with Typst's normal rules, placed after the one above:
//   #show raw: set text(font: "DejaVu Sans Mono", size: 0.8em)     // code
//   #show math.equation: set text(font: "New Computer Modern Math") // equations
//   #show math.equation: set text(weight: "bold")                  // bold equations
//   #set strong(delta: 200)                                        // weight added by *...*
//
// Separate functions, for when the name of a specific font is needed (use them inside
// `context`):
//   font-for("sans", 14pt, weight: "bold")  → "Hanse Modern Sans 10"
//   optical-size(14pt)                       → 12 (the Roman changes to 17 at 15pt)
//
// Copyright 2026 by Martín Rincón Botero.
// This work may be distributed and/or modified under the conditions of the LaTeX Project
// Public License, version 1.3c or later.

// ───────────────────────── Families and sizes

// Names ready for `set text(font: ...)`. Any size works, because the library corrects it;
// 10 is used because it exists in every family and variant. The math one is not called
// `math`, so as not to hide Typst's math module.
#let roman = "Hanse Modern Roman 10"
#let sans = "Hanse Modern Sans 10"
#let mono = "Hanse Modern Mono 10"
#let math-family = "Hanse Modern Math 10"

// Variants of each family: for each one, the name without the number and the optical sizes
// it exists in:
//   Roman: regular in 5–17; bold up to 12; italic from 7 to 12; bold italic only in 10.
//   Sans: regular and italic (oblique) in 8–17; bold and bold italic only in 10.
//   Mono: regular in 8–12; italic only in 10. The bold is in another family,
//   Mono Lt (light), only in 10.
//   Math: regular in 5–17; bold up to 12.
// If a variant does not exist in the size needed, the closest one that has it is used:
// a 20 pt bold comes from Roman 12, and a 6 pt italic from Roman 7.
// cuts: the sizes (in pt) where one optical size gives way to the next, one fewer than
// sizes. Without cuts, the change is halfway between two sizes. The values are those of
// the .fd files of lmodern (t1lmr.fd, t1lmss.fd, t1lmtt.fd), which change halfway except
// between 12 and 17: the Roman changes to 17 at 15 pt and the Sans at 15.5 pt.
#let families = (
  roman: (
    regular: (name: "Hanse Modern Roman", sizes: (5, 6, 7, 8, 9, 10, 12, 17),
      cuts: (5.5, 6.5, 7.5, 8.5, 9.5, 11, 15)),
    bold: (name: "Hanse Modern Roman", sizes: (5, 6, 7, 8, 9, 10, 12)),
    italic: (name: "Hanse Modern Roman", sizes: (7, 8, 9, 10, 12)),
    bold-italic: (name: "Hanse Modern Roman", sizes: (10,)),
  ),
  sans: (
    regular: (name: "Hanse Modern Sans", sizes: (8, 9, 10, 12, 17),
      cuts: (8.5, 9.5, 11, 15.5)),
    bold: (name: "Hanse Modern Sans", sizes: (10,)),
    italic: (name: "Hanse Modern Sans", sizes: (8, 9, 10, 12, 17),
      cuts: (8.5, 9.5, 11, 15.5)),
    bold-italic: (name: "Hanse Modern Sans", sizes: (10,)),
  ),
  mono: (
    regular: (name: "Hanse Modern Mono", sizes: (8, 9, 10, 12)),
    bold: (name: "Hanse Modern Mono Lt", sizes: (10,)),
    italic: (name: "Hanse Modern Mono", sizes: (10,)),
    bold-italic: (name: "Hanse Modern Mono Lt", sizes: (10,)),
  ),
  math: (
    // Same cuts as the Roman, so that equations change size together with the text.
    regular: (name: "Hanse Modern Math", sizes: (5, 6, 7, 8, 9, 10, 12, 17),
      cuts: (5.5, 6.5, 7.5, 8.5, 9.5, 11, 15)),
    bold: (name: "Hanse Modern Math", sizes: (5, 6, 7, 8, 9, 10, 12)),
  ),
)

// Font for equations when Hanse Modern Math is not installed.
#let math-fallback = "New Computer Modern Math"

// ───────────────────────── Choosing the size

// Picks the optical size for a text size. cuts: where each optical size gives way to the
// next; none puts them halfway. The defaults are those of the Roman: 9.5–11pt → 10,
// 11–15pt → 12, 15pt or more → 17.
#let optical-size(size, sizes: families.roman.regular.sizes, cuts: families.roman.regular.cuts) = {
  let pt = size.to-absolute() / 1pt
  let cuts = if cuts == none {
    range(1, sizes.len()).map(i => (sizes.at(i - 1) + sizes.at(i)) / 2)
  } else { cuts }
  assert(cuts.len() == sizes.len() - 1, message: "hanse-modern: cuts must have one value fewer than sizes")
  let pick = sizes.first()
  for i in range(1, sizes.len()) {
    if pt >= cuts.at(i - 1) { pick = sizes.at(i) }
  }
  pick
}

#let _weights = (thin: 100, extralight: 200, light: 300, regular: 400, medium: 500,
  semibold: 600, bold: 700, extrabold: 800, black: 900)
#let _weight-number(w) = if type(w) == int { w } else { _weights.at(w, default: 400) }
#let _is-bold(w) = _weight-number(w) >= 600
#let _is-italic(s) = s != "normal"

// Variant of a family for a weight and a style. If the family does not have it, the
// closest one is used: bold italic → bold → regular.
#let _variant(fam, bold, italic) = {
  let wanted = if bold and italic { ("bold-italic", "bold", "italic") }
    else if bold { ("bold",) } else if italic { ("italic",) } else { () }
  for v in wanted { if v in fam { return fam.at(v) } }
  fam.regular
}

// Name of the font for a family ("roman", "sans", "mono", "math"), a size, a weight and
// a style.
#let font-for(family, size, weight: "regular", style: "normal", families: families) = {
  let v = _variant(families.at(family), _is-bold(weight), _is-italic(style))
  v.name + " " + str(optical-size(size, sizes: v.sizes, cuts: v.at("cuts", default: none)))
}

// Family a font name belongs to: "Hanse Modern Mono Lt 10" → "mono". none if it is not in
// the table. Typst returns names in lowercase.
#let _family-index(families) = {
  let index = (:)
  for (key, fam) in families {
    for (_, v) in fam { index.insert(lower(v.name), key) }
  }
  index
}
#let _family-of(name, index) = {
  let base = lower(name).replace(regex("\\s+\\d+$"), "")
  index.at(base, default: none)
}

// Adds a size to a Hanse Modern name without one: "Hanse Modern Sans" → "Hanse Modern
// Sans 10". Without the number, Typst does not find the font for spaces (which the text
// rule does not touch) and warns. Other names, and arrays, are left alone.
#let normalize(name, families: families) = {
  if type(name) != str { return name }
  let is-hanse = _family-of(name, _family-index(families)) != none
  if is-hanse and name.match(regex("\\s\\d+$")) == none { name + " 10" } else { name }
}

// ───────────────────────── Show rule

#let hanse-modern(font: roman, geometric-bb: false, body) = {
  let index = _family-index(families)

  set text(font: normalize(font)) if font != none

  // strong and emph change the weight and the style in a relative way, which `context`
  // cannot read. They are replaced with explicit values, which the text rule does read.
  // strong is rebuilt with delta 0, which also stops the recursion; emph returns only its
  // content, because its toggling of italics cannot be turned off.
  show strong: it => if it.delta == 0 { it } else {
    context {
      set text(weight: calc.min(_weight-number(text.weight) + it.delta, 900))
      strong(delta: 0, it.body)
    }
  }
  show emph: it => context {
    set text(style: if text.style == "normal" { "italic" } else { "normal" })
    it.body
  }

  // The main rule: each text in a family of the table gets its optical size and variant.
  // Equations are left to their own rule.
  show text: it => context {
    let fonts = if type(text.font) == array { text.font } else { (text.font,) }
    let family = _family-of(fonts.first(), index)
    if family == none or family == "math" { return it }
    let name = font-for(family, text.size, weight: text.weight, style: text.style)
    if lower(name) == lower(fonts.first()) { it } else {
      set text(font: (name, ..fonts.slice(1)))
      it
    }
  }

  // Superscripts and subscripts. Typst sets them by scaling the text down (Hanse Modern
  // does not have the OpenType features sups and subs), and `context` does not see that
  // size: they would come from the optical size of the text around them, with strokes that
  // are too thin. They are rebuilt with the size set on the text, so that the rule above
  // picks their optical size.
  // With size or baseline set to auto, Typst takes the values from the font; these are the
  // ones it used before that: size 0.6em, shift −0.5em (super) and 0.2em (sub).
  let script(it, func, shift) = if it.size == 1em { it } else {
    let size = if it.size == auto { 0.6em } else { it.size }
    let baseline = if it.baseline == auto { shift } else { it.baseline }
    func(typographic: false, baseline: baseline, size: 1em, text(size: size, it.body))
  }
  show super: it => script(it, super, -0.5em)
  show sub: it => script(it, sub, 0.2em)

  // Code: the same size as the surrounding text. Typst sets it at 0.8 (a value meant for
  // DejaVu Sans Mono), and 1.25em makes up for it.
  show raw: set text(font: mono, size: 1.25em)

  // Equations: Hanse Modern Math in the optical size of the text around them. If they were
  // given another font, they are left alone.
  show math.equation: set text(font: (math-family, math-fallback))
  show math.equation: it => context {
    let fonts = if type(text.font) == array { text.font } else { (text.font,) }
    if _family-of(fonts.first(), index) != "math" { return it }
    set text(font: (font-for("math", text.size, weight: text.weight), ..fonts.slice(1)))
    set text(stylistic-set: 1) if geometric-bb
    it
  }

  body
}
