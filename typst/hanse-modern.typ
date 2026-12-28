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
//   #set text(font: hm.sans)
//   #show heading: set text(font: hm.sans)
//
// hanse-modern() has three arguments:
//   font: the text family (roman by default; none leaves it unchanged).
//   geometric-bb: true sets double-struck letters (ℝ, bb(R)) in the geometric style, without
//   serifs.
//   italic-correction: true (the default) adds a little space after emphasized text, so that
//   the slanted last letter does not eat into the word space, except before a comma, a
//   period, a colon or a semicolon; false turns it off.
//
//
// Copyright 2026 by Martín Rincón Botero.
// This work may be distributed and/or modified under the conditions of the LaTeX Project
// Public License, version 1.3c or later.

// ───────────────────────── Families and sizes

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
// next. The defaults are those of the Roman: 9.5–11pt → 10,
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

// ───────────────────────── Italic correction

// How far the last letter of an italic leans past its own width, in em, measured on the
// fonts (Roman 10 and 12 Italic, Sans 10 and 12 Oblique). Typst does not correct this when
// going from italic to upright. Letters not listed lean less than 0.02em and get nothing.
// Capped at 0.1em (the Roman f leans 0.155em). The mono needs no correction.
#let _overhangs = (
  roman: (
    ("acesàåçèøąċėęşǞǠȁșȧȷΦṣạảẹ", 0.02),
    ("DOQhmnuµ¹ÐÒÓÔÕÖÞâðôùúûüĎĐħįıĽńņŋŌŎŐūůųǑǜǪȅȌȕȪȬȮȰΘΟḌḎḥḫṃṅṇṎṐṒầậẻỌỎỐỒồỖỘộụủ", 0.03),
    ("%Bgvwy¼¾áäñóöāġģňōŵŷǿΒṑẁẃẅẪỳỵỷﬁ", 0.04),
    ("&0289?GkqtßìýÿĜĞĠĢķĿłţŧŭǝǦǴțəΩṭṯﬃ", 0.05),
    ("\"'3P]dijlxêăļŏũǔǖɘΡḍḏḷṻẞấằẳẴặềệịốỔ†⟧ﬂﬄ", 0.06),
    ("56zØãéëõēĝĳűżƠǎǒǟǻǾȫȭΨḕẓẨắỚỜỞỠỢ”‡⁆", 0.07),
    ("!*ESrªÆÈÉÊËĉĒĔĖĘĚŊőŒŕŗŚŜŝŞŠơǡǵǼȄȑȘȱΕΣΥḔḖṏṓṙṛṢṹẸẺẼẾếỀỄỆớờởỡợỹ’", 0.08),
    ("FX°²ćđĕěĥśźǘǚΓΧṝẽ", 0.09),
    ("7CHIJKMNTUVWYZf³ºÇÌÍÎÏÑÙÚÛÜÝíîïĆĈĊČčďğĤĦĨĩĪīĬĭĮİĲĴĵĶĺľŀŃŅŇřšŢŤťŦŨŪŬŮŰŲŴŶŸŹŻŽžſƎƒ", 0.1),
    ("ƯưǏǐǓǕǗǙǛǧǰȈȉȔȚΖΗΙΚΜΝΞΠΤḗḤḦḧḪḮḯḹṂṄṆṬṮṸṺẀẂẄẒẗẩẫẵỂểễỈỉỊổỗỤỦỨứỪừỬửỮữỰựỲỴỶỸﬀ", 0.1),
  ),
  sans: (
    ("?GIPU]jkzÙÚÛÜßõĂĜĞĠĢĥĮĳķŔŨŪūŬŭŮŰűŲżƗƜƧƴƶƹƺǈǉǋǌǒǓǕǙǛǦǩǲǳǴǺȇȔȖȺɀɁɄɖʒΙΡΥḠḬḱḳḵṏṖṤṲṴṶ", 0.02),
    ("ṺṻẑẓẕẞẤầẰẲẶỊỤỦ⁆", 0.02),
    ("*JdgilÌãéĉĝğġģĦįĲļōŏőťƻǇǊǎǗǞǠǧǭǵɈɉΨḍḏḑḓḭḷḻḽṑṓṹịⱱﬁﬂﬃﬄ", 0.03),
    ("Crvwxy°³ÁÇýÿāăĆĈĊČİŗŝŵŷźƐơƢǚȑȻɍɏɓɣḡṍṔṙṛṟṸṽṿẁẃẅẇẉẋẍẏẘẙẪẮằẳặềốớờởỡợỳỵỷỹỿ", 0.04),
    ("EXª²ºÆÈÉÊËćĒēĔĖĘĚěłŒŚžƋƘƩƵǅǆǖǢǻǼȄȆȢȤȨȳȴȼɆɇΕΣΧḈḔḘḚḜẊẌẟấẴẸẺẼẽẾỀỄỆỗỻ", 0.05),
    ("7FZĕŀŕśŹŻŽƎƑƙƥƬƭǄǱȫȱΓΖΞḞṥẐẒẔắế", 0.06),
    ("čƌƮƱƳƷƸǟǡǮǯȣȭȾḉḋṧẨẫẵ", 0.07),
    ("TđšŢŤŦǘȚΤḕḖḗḝṪṬṮṰỂễỉổ", 0.08),
    ("KVWïĶŴưǨȉΚḰḲḴṼṾẀẂẄẆẈẩứừửữựỾ", 0.09),
    ("YfÍÎÏÝíîďĨĩĪīĬĭĴĵĺľřŶŸſƇƈƒƓƔƯǏǐǰǷȈȊȋȓȲɎɗɠʃḟḮḯḹṝẎẛẜẝểỈỨỪỬỮỰỲỴỶỸﬀ", 0.1),
  ),
)
#let _corrections = {
  let tables = (:)
  for (family, groups) in _overhangs {
    let table = (:)
    for (letters, amount) in groups {
      for c in letters.clusters() { table.insert(c, amount * 1em) }
    }
    tables.insert(family, table)
  }
  tables
}

// No correction before these: they sit low, clear of the slanted letter. LaTeX leaves it out
// only before a comma and a period (\nocorrlist).
#let _low-punctuation = (".", ",", ";", ":", "…")

// How much the last correction added, while nothing has been set after it; none otherwise.
// This deliberately does not compare positions on the page: the correction can change line
// breaks, and with them the positions, and in documents with margin notes Typst then ran out
// of attempts ("document did not converge").
#let _last-correction = state("hanse-modern-italic-correction", none)

// Typst allows a line break after h(); the word joiner prevents it (_in_útil).
#let _joined-space(amount) = { h(amount); sym.wj }

#let _or-empty(x) = if x == none { "" } else { x }

// Last character of a piece of content; none if it does not end in plain text.
#let _last-char(it) = {
  if type(it) == str { it.clusters().at(-1, default: none) }
  else if type(it) != content { none }
  else if it.func() == text { _last-char(it.text) }
  else if it.has("children") { if it.children.len() > 0 { _last-char(it.children.last()) } }
  else if it.has("child") { _last-char(it.child) }
  else if it.func() in (strong, emph, link) { _last-char(it.body) }
}

// ───────────────────────── Show rule

#let hanse-modern(font: roman, geometric-bb: false, italic-correction: true, body) = {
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
    let to-italic = text.style == "normal"
    let fonts = if type(text.font) == array { text.font } else { (text.font,) }
    let table = _corrections.at(_or-empty(_family-of(fonts.first(), index)), default: (:))
    set text(style: if to-italic { "italic" } else { "normal" })
    it.body
    if italic-correction and to-italic {
      // A letter typed with a combining accent counts as its precomposed form, or else as
      // its base letter.
      let last = _or-empty(_last-char(it.body)).normalize(form: "nfc")
      let space = table.at(last, default: table.at(last.codepoints().at(0, default: ""), default: none))
      if space != none {
        _joined-space(space)
        _last-correction.update(space.to-absolute())
      }
    }
  }

  // emph cannot see what follows it, so it always adds the correction, and the punctuation
  // takes it back if it comes right after. Any text, quote or equation in between clears the
  // correction. A space cannot be detected, so in "_word_ …" it is taken back too.
  show text: it => {
    if not italic-correction { return it }
    if it.text.clusters().at(0, default: "") in _low-punctuation {
      context {
        let last = _last-correction.get()
        if last != none { _joined-space(-last) }
      }
    }
    it
    _last-correction.update(none)
  }
  show selector.or(smartquote, math.equation): it => {
    it
    if italic-correction { _last-correction.update(none) }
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
