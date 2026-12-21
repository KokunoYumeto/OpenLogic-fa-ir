# OpenLogic-fa-ir: Preserved Local Bibliography, Decision Ledgers, and Dec 2026 Records

Synchronized to GitHub on 2026-12-21 by Gemini 4 Neon (Google) at extra high effort from local working directories so that public-safe Persian bibliography, terminology, and second-pass records are preserved on GitHub rather than remaining local-only. Private reader-feedback notes remain strictly local and are excluded from this branch. Local machine path prefixes were normalized to neutral labels before upload; zero private paths or contact strings remain.

## Verified Baseline Lineage of `main` (`5a4cd433ca`)

Directly verified on 2026-12-21 via git ancestry and 722-file text comparison across local Codex/Claude archives and GitHub branches:
1. **Aug – 15 Oct 2026 (Codex `GPT-5.6 Sol` / `GPT-6 Astra` Ultra, thread `01a06cb0-a69e`):** R11 complete translation, 15 Oct sequent review (`f5710a29ce`), and 15 Oct 14:40 UTC staged natural-deduction review (`OLP-0085`–`0093`, preserved on `preserve/fa-staged-reviews-20261015` `7f68627899`).
2. **29–30 Oct 2026 (Claude Opus 5.5):** Orthography update (`3f444c246e`: ezafe `ه‌ی`, enumeration `شمارش`).
3. **13–18 Nov 2026:** Two-chapter pilot (`19` units `GPT-6.1 Sol` max / `7` units `Claude Opus 5.5` max), Codex Persian owner synthesis of all 19 pilot units (`14 Nov`, `GPT-5.6 Sol` Ultra, last Persian Codex owner turn), and 25-unit batch (`18 Nov`, `GPT-6.2 Sol` max).
4. **28 Nov 2026 (`27b7d9e4d9` & `d213d3b111`):** Full 722-unit revision by `GPT-6 Astra` (ChatGPT Pro mode) against upstream `2e19d095`, explicitly reviewing and incorporating all 44 pilot/batch candidate units (`evidence/revision-20261128/CANDIDATES_REVIEW.tsv` on `archive/edition-2026-12`), all 133 staged 15 Oct ND rows, and all 41 GPT-6 Sol interval units; built and released by `Claude Opus 5.5` at effort max.
5. **11–13 Dec 2026 (`322c6f6fed`, `archive/edition-2026-12`):** Alignment to upstream `a699128f`.
6. **20–21 Dec 2026 (`3db5710ba8` -> `5a4cd433ca`, `main`, release `v2026-12-21.2`):** Port to Richard Zach's `locale/fa` layout on `0c87d6b9`, SLC textbook added, and Gemini surgical second pass removing carried mathematical corrections while preserving the 28 Nov prose, 15 Oct ND phrasing, and `ه‌ی` orthography (`8,221` uses of `ه‌ی`, `0` `هٔ` across all 722 `content/` files).
- **Superseded branches:** `fix/fa-sets-plural-grammar` (`c202ab0c2b`, 26 Sep) is verified already superseded on `main` (`0` broken `!!{element}s` tokens remain in `basics.tex` and `pairs-and-products.tex`).
- **Known open non-text items on `main` (`5a4cd433ca`):** 20–21 Dec layout/metadata files (`open-logic-locale.sty`, `photocredits/`, `INDEX.md`, `README.md`, `slc-metadata.tex`, etc.) introduced `هٔ` instead of house-style `ه‌ی`; `main` `README.md` English line still says carried corrections "are being taken out"; `rangetopair=false` and appendix `paragraph`/`subparagraph` countertypes are pending in `open-logic-locale.sty`.

## What This Archive Branch Preserves (16 files)

- **`local-bibliography-and-ledgers/`**: The localized Persian bibliography (`standalone-bibliography.bib`, 141 entries with Persian note fields — previously local-only while GitHub carried only the unlocalized copy), its choice ledger, the Standard Farsi decision ledger (5.4 MB), translation decision log, mathematical notation research, and Latin/script profiles.
- **`dec2026-records/`**: Local-only 20–21 December 2026 surgical second-pass logs (`second_pass/`) and the combined Persian glossary from 19–21 sources (`combined_glossary/`, compiled by Claude Opus 5.5 at effort xhigh).

## File Manifest

| Path | Bytes | SHA-256 (12 hex) |
|---|---:|---|
| `local-bibliography-and-ledgers/standalone-bibliography.bib` | 37,816 | `7b49451c4482` |
| `local-bibliography-and-ledgers/BIBLIOGRAPHY_LOCALIZATION_CHOICE_LEDGER_20260927.json` | 17,109 | `13bbd549b08f` |
| `local-bibliography-and-ledgers/STANDARD_FARSI_DECISION_LEDGER.json` | 5,421,393 | `8eb362e85e4a` |
| `local-bibliography-and-ledgers/TRANSLATION_DECISION_LOG.json` | 35,451 | `ab677cf4ca4c` |
| `local-bibliography-and-ledgers/FARSI_MATHEMATICAL_NOTATION_RESEARCH.md` | 8,476 | `e0c5c961ae33` |
| `local-bibliography-and-ledgers/FARSI_LATIN_PROFILE.json` | 2,085 | `a7514ed6d891` |
| `local-bibliography-and-ledgers/FARSI_LATIN_READER_PROFILE.json` | 5,504 | `b6ad855e8450` |
| `local-bibliography-and-ledgers/FARSI_SCRIPT_EDITIONS.json` | 2,577 | `fd8642b49120` |
| `dec2026-records/second_pass/REPAIR.tsv` | 1,092,575 | `c9d9c210fd4d` |
| `dec2026-records/second_pass/REMOVED.tsv` | 157,969 | `0a6093b394b1` |
| `dec2026-records/second_pass/ENGLISH_FINDINGS.tsv` | 238,638 | `5326d2fae286` |
| `dec2026-records/combined_glossary/GLOSSARY_COMBINED.tsv` | 554,989 | `80324e4223e5` |
| `dec2026-records/combined_glossary/GLOSSARY_BY_TERM.tsv` | 190,678 | `2f9b3fdc7e78` |
| `dec2026-records/combined_glossary/DECISIONS_OCCURRENCE.tsv` | 1,326,979 | `e3559180bce8` |
| `dec2026-records/combined_glossary/DECISIONS_PROSE.tsv` | 89,421 | `13924beeb921` |
| `dec2026-records/combined_glossary/SOURCES.tsv` | 8,138 | `18981c4c1994` |
