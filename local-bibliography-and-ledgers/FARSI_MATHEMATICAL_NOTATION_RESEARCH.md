# Standard-Farsi numerals and mathematical notation

Status: **implemented for a guarded native probe; not yet accepted into a
reader build**.  This record separates evidence-backed standard-Farsi choices
from optional Arabic-script mathematical notation experiments.

## Decision

1. Persian-language prose, headings, structural labels, and page folios use
   the Eastern Arabic-Indic digits `۰۱۲۳۴۵۶۷۸۹` (U+06F0--U+06F9).
2. TeX counter values, `cleveref` sorting data, anchors, auxiliary files, and
   PDF bookmark strings remain ASCII numeric data.  Visible localization is a
   rendering operation, not a source-identity rewrite.
3. Explicit English spans, URLs, DOI strings, hashes, unit identifiers, and
   other machine-readable identifiers retain ASCII digits.
4. The overall layout of standard-Farsi formulas remains left-to-right.  This
   does not prevent an individual Persian token inside a formula from being
   shaped right-to-left.
5. The first production step does not change digits inside math.  Persian math
   digits are well evidenced, but the current legacy AMS math stack has no
   narrow, already-qualified substitution mechanism.  They require a separate
   reversible probe before any whole-reader change.
6. Unicode Arabic Mathematical Alphabetic Symbols are relevant to Persian, but
   no blanket semantic mapping is inferred.  In particular, the fact that
   U+1EEA8 is ARABIC MATHEMATICAL DOUBLE-STRUCK TAH does not by itself prove
   that every Persian logic text should replace `\mathbb{N}` by it.  A narrow
   optional profile may test centralized concepts such as `\Nat` and the
   Persian limit operator after source/convention and font/accessibility QA.
7. RyDArab/RamzArab is not loaded into the standard-Farsi edition.  The W3C
   production note says RyDArab produced its Arabic samples while FarsiTeX
   produced its Persian samples.  This edition already uses LuaLaTeX, Babel,
   Unicode Persian text and pinned OpenType fonts; an old Arabic/Omega package
   would add a second incompatible shaping/encoding stack without solving the
   current Farsi counter problem.

## Primary sources

- [Unicode CLDR 49 Persian number formats](https://www.unicode.org/cldr/charts/49/verify/numbers/fa.html)
  lists `arabext` as Persian's default numbering system and `latn` as an
  alternative.
- [Unicode Standard 17, Chapter 9](https://www.unicode.org/versions/Unicode17.0.0/core-spec/chapter-9/)
  identifies U+06F0--U+06F9 as Eastern Arabic-Indic digits used in Iran and
  explains that Persian, Sindhi and Urdu share the encoded sequence while font
  glyphs can differ by locale.
- [W3C Arabic Mathematical Notation, Persian section](https://www.w3.org/TR/arabic-math/#Persian)
  describes Persian text as RTL but Persian mathematical directionality as
  LTR, shows Eastern Arabic-Indic math digits, and records the Persian limit
  notation.  This 2006 Interest Group Note is informative rather than a current
  normative standard.
- [MathML 4, directionality](https://www.w3.org/TR/mathml4/#directionality)
  currently distinguishes overall formula layout from the direction of token
  contents and specifically states that Persia retains the ordinary overall
  LTR layout.
- [Unicode Standard 16, Arabic Mathematical Alphabetic Symbols](https://www.unicode.org/versions/Unicode16.0.0/core-spec/chapter-22/#G15964)
  says U+1EE00--U+1EEFF is used by Arabic-alphabet scripts including Persian;
  encoded styles carry mathematical distinctions and do not undergo ordinary
  Arabic shaping.  It identifies U+1EEF1 as the Persian limit operator.
- [Unicode names list for U+1EE00--U+1EEFF](https://www.unicode.org/charts/nameslist/n_1EE00.html)
  distinguishes U+1EEA8 (double-struck tah) from U+1EEF1 (the Persian limit
  operator).  Unicode does not assign U+1EEA8 the meaning “natural numbers.”
- [Babel manual, digits and counters](https://tug.ctan.org/language/babel/base/babel.pdf)
  documents LuaTeX `mapdigits` as a language-sensitive typeset-node transform
  applied before bidi and fonts, excluding math and PDF bookmarks.  It prefers
  this engine-level route over globally redefining `\arabic` for this use.

## Current local evidence

The pre-change diagnostic reader is
`tmp/pdfs/standalone/20260904T160648332Z-05caf6e0aaa8475abd7899c4ee8744e1/replay/open-logic-standalone-fa-IR.pdf`,
SHA-256 `51C0D396FEB86EEF17CFFE38C58A7B1A1556E49C8A218D12D9E63111151E9AEC`.
It is 1,197 pages and is not a publication candidate.  Poppler extraction finds
48,957 ASCII digits, 535 Persian digits on 82 pages, and no U+0660--U+0669
Arabic-Indic digits.  Page folios and representative section/theorem labels are
ASCII; positioned PDF evidence shows formulas such as `6 = 1 + 2 + 3` in
natural LTR order.

The installed Babel Persian locale, SHA-256
`298816AB3063FBC1F7E0B086BF0714F964041772494AF8173FE20F412DF48606`,
declares `defaultNumberingSystem = arabext` and
`digits.native = ۰۱۲۳۴۵۶۷۸۹`.  Its Lua implementation changes ASCII digit
glyph nodes only when they carry a locale for which `mapdigits` was enabled,
and explicitly skips math lists.  Therefore the generated driver enables
`mapdigits` only on the Persian locale, retains the existing purely numeric
counter expansions, and places DOI/URL controls in explicit English spans.

## Validation boundary

Static generation is not acceptance.  The guarded probe must prove all of the
following on actual PDF bytes: Persian prose/section/theorem/folio digits;
ASCII raw sidecar and anchor values; ASCII English/DOI/URL controls; unchanged
LTR math order and ASCII math digits; no missing glyph, duplicate destination,
or fatal log diagnostic; and complete visual inspection of every probe page.
Only then may this rendering policy enter a guarded full build and replay.

An optional second experiment may test Persian digits inside formulas and a
small Unicode Arabic-math symbol palette.  It must not replace the standard
edition's complete math stack, change semantic source tokens, or imply that
Arabic, Persian, and Urdu conventions are interchangeable.

## Reversible formula-digit experiment design

Static inspection of the pinned LuaLaTeX/Babel/AMS/NFSS stack narrowed the
first experiment to math-active ASCII digits installed only on entry to a
Persian-language formula.  Each active digit would expand to an ordinary
`\mathord{\text{...}}` atom containing the corresponding U+06F digit in an
explicit Persian language span.  The assignments are local to the math group,
consume no extra legacy math family, leave source and auxiliary tokens ASCII,
and can be disabled for subsequent formulas by one boolean.  This is a probe
candidate only; it is not loaded by the reader.

The candidate has one important incompatibility to resolve before production:
digits inside local math alphabets such as `\mathbf{123}`, `\mathbfit{123}` or
`\vectorsym{0}` would become regular text-weight digits.  The corpus contains
intentional bold numeric table entries, so the probe must prove weight behavior
or reject the candidate.  A dedicated NFSS symbol family plus LuaTeX
`\Umathcode` is a second candidate, but it consumes a scarce family and also
requires explicit bold/script-size metric QA.  A pre-math-list Lua callback is
not simpler because it must change both the Unicode character and the target
math family; a character-only rewrite would address a legacy font that lacks
the Persian glyphs.

Input-buffer substitution is rejected because it runs before TeX knows whether
digits belong to formulas, counters, dimensions, URLs, labels, filenames or
verbatim text.  The installed callback manager has no supported `token_filter`;
post-math conversion is too late for sound metrics and loses enough provenance
to distinguish math glyphs from `\text`.  Equation tags should first be tested
without an AMS patch: Babel's `mapdigits` can localize their text hboxes while
the underlying `\theequation`, labels and destinations remain ASCII.

Any formula-digit probe must cover all ten digits; nested scripts, fractions,
roots, arrays and matrices; regular/bold/sans/vector math alphabets; embedded
`\text`; automatic and explicit tags; `\eqref`, `\ref`, `cleveref` ordering;
English-language and disabled controls; exact LTR glyph geometry; unchanged
AUX/destination inventories; font coverage and missing-glyph diagnostics; and
complete visual inspection.  Failure of bold preservation is a rejection, not
permission to flatten intentional mathematical emphasis.
