# CHECKS (Part 1: blocks T1--T4): own texts of IC and IL in Persian (`fa-IR`)

Gemini 4 Neon (Google) at extra high effort, translation worker for fa T1--T4, 2026-12-21. Run folder `F:/olp_lang_20261220/tb7/fa/run`.

Scope: 20 files across blocks T1--T4 (`IC-metadata` through `IL-preface`). Blocks T5--T8, `STRINGS.tsv`, `CONFIG_LINES.tsv`, and `readme/*.md` are owned by another parallel worker and were not touched.

## What was checked, for all 20 files

- Apply: `python -X utf8 -I -B reuse.py T apply N only` for `N = 1, 2, 3, 4`. Zero hard errors (`errors == []`) across all 20 files (all math spans including multiline `$...$` and `\[...\]`, environments, and placeholders verified clean).
- Orthography & Unicode hygiene across all 20 assembled files in `T/en/`:
  - `U+0654` (`ٔ`, hamza above): **0** occurrences (strict `ه‌ی` ezafe house style enforced throughout).
  - `U+06C0` (`ۀ`, heh with yeh above): **0** occurrences.
  - `U+064A` (Arabic yeh `ي`) and `U+0643` (Arabic kaf `ك`): **0** occurrences.
  - Automated check for silent-`ه` nouns immediately before `~`: **0** missing `ه‌ی` ezafes.
- Exact Open Logic tokens (`!!{...}`, `!!a{...}`, `!!{...}s`), `\olref`/`\Olref`/`\zcref`/`\ollabel`/`\label`/`\olimport`/`\input` keys: verified multiset-identical to `source/` across all 20 files, and every line containing `!!` was programmatically expanded using `min/fa/open-logic-config.sty` and inspected for natural Persian grammar.
- Mandatory technical checks verified directly on assembled files in `T/en/`:
  - `\olfileid[fa]{inc}{cpi}{int}` on `IC-ce-theories.tex` line 9; `\olfileid[fa]{inc}{cpi}{hal}` on `IC-g1-halting-problem.tex` line 9.
  - `\intertext{به‌علاوه‌ی همه‌ی جمله‌هایی به صورت}` on `IC-main.tex` line 216; `\text{ تعریف شده است}` on `IC-summary-6.tex` line 29.
  - `IC-main.tex` and `IL-main.tex`: `\def\figurename{Fig.}`, `\chapter{Biographies}\label{bios:chap}`, and `\olimport*{\olpath/content/open-logic-about}` kept verbatim (COPY / source reuse); `Summary` -> `خلاصه`, `Appendices` -> `پیوست‌ها`.
  - `IC-metadata.tex` and `IL-metadata.tex`: exact agreed titles, subtitles, and Persian version labels (`پاییز ۲۰۲۵`/`F25`, `زمستان ۲۰۲۴`/`W24`), with `\setOLPauthor`, `\setOLPsourcelink`, `\setOLPauthorlink` kept as COPY.
  - `IL-preface.tex` lines 178--181 and 214--215: Persian framing with verbatim English example sentences inside `«...»` per `tb7/DECISIONS_20261221.md` L19--22.
  - Unstarred (`-`) source lines containing prose after multiline `$...$` splits (`IC-ce-theories` 61, 123; `IC-g1-halting-problem` 39, 40, 107, 110, 121; `IC-derivations` 13, 83, 96, 124, 229, 232, 270, 309; `IC-preface` 159; `IC-summary-4` 8; `IC-summary-5` 4, 36, 46) were explicitly included in `draftN.txt` and translated.
- Second reading: all 20 assembled files in `T/en/` were read whole side-by-side against `source/` (with token expansions checked alongside). Refinements were applied through `draft1.txt`--`draft4.txt` and re-applied cleanly: ezafe fix in `IC-g1-halting-problem` L98 (`جمله‌ی~$G$`), token-expanded Persian grammar improvements in `IC-derivations` L8 & L318, `IC-preface` L132--133 & L136, `IC-summary-3` L28, `IC-summary-5` L8 & L53, `IC-summary-7` L10--11, `IC-summary-8` L7 & L19, and `IC-summary-B` L29.

## Warnings left, file by file (`check1.json`--`check4.json`)

- `IC-metadata`:
  - `check commands/digits ({'\\"': 1, '2025': 1}, {'۲۰۲۵': 1})`: `\"` disappears because `G\"odel` is written `گودل` in Persian; prose year `2025` is rendered with Persian digits `۲۰۲۵` (`F25` short form unchanged).
  - `inspect lines [4, 6]`: caused by the `\"` and `2025` -> `۲۰۲۵` differences above.
  - `check possible English words`: triggered by unchanged comment (`% Metadata for boxes-and-diamonds`) and COPY author name (`Richard Zach`).
- `IC-main`:
  - `inspect lines [174, 175]`: `\emph{...}` moves from line 174 to line 175 due to Persian SOV verb placement; file-level command/digit counts match exactly (`check commands/digits` clean).
- `IC-ce-theories`:
  - `check commands/digits ({'\\"': 5, '\\/': 1}, {})`: `\"` disappears in 5 occurrences of `G\"odel` (`گودل`); italic correction `\/` in `If\/` (line 96) is not needed in Persian script.
  - `inspect lines [32, 45, 49, 50, 86, 96, 130]`: lines 32, 45, 86, 130 are `G\"odel`; line 96 is `If\/`; lines 49--50 reunite the source's split token `!!{computably\nenumerable}` onto line 49 so `{`/`}` move onto line 49 (total counts unchanged).
- `IC-g1-halting-problem`:
  - `check commands/digits ({'\\/': 3, '\\"': 2}, {})`: `\"` disappears in 2 occurrences of `G\"odel` (`گودل`); italic correction `\/` in `If\/` (lines 53, 80) and `of\/` (line 99) is not needed in Persian script.
  - `inspect lines [53, 69, 80, 91, 99]`: exact lines of those 3 `\/` and 2 `\"` occurrences.
- `IC-derivations`:
  - `check commands/digits ({'1': 1, '2': 1, '\\"': 6}, {'۱': 1, '۲': 1})`: `\"` disappears in 6 occurrences of `G\"odel` (`گودل`); prose case labels `Case 1:` / `Case 2:` (lines 123, 148) use Persian digits `حالت ۱:` / `حالت ۲:`.
  - `inspect lines [4, 5, 123, 148, 228, 230, 263, 266, 314, 318]`: lines 4--5 move `~$\Th{Q}$` from line 5 to line 4 for Persian word order (total counts unchanged); lines 123, 148 are `۱`/`۲`; lines 228, 230, 263, 266, 314, 318 are `G\"odel`.
- `IC-preface`:
  - `check commands/digits ({'\\"': 7, '2015': 1}, {'۲۰۱۵': 1})`: `\"` disappears in 7 accented names (`G\"odel` x3, `L\"ob`, `L\"owenheim`, `H\"agg`, plus `G\"odel` in line 105); prose year `2015` (line 159) uses Persian digits `۲۰۱۵`.
  - `inspect lines [5, 53, 55, 80, 91, 105, 159, 163]`: exact lines of those 7 `\"` occurrences and `۲۰۱۵`.
  - `check possible English words`: triggered by book/lecture-note titles kept in their original English per `STYLE.txt` (`Sets, Logic, Computation`, `forall x: Calgary`, `Computability and Incompleteness`, `The Completeness of Classical Propositional and Predicate Logic`) and University of Calgary course codes (`Philosophy 479`, `Logic I/II/III`, `OLP`).
- `IC-summary-1`:
  - `check commands/digits ({'\\"': 1}, {})` and `inspect lines [14]`: `G\"odel` -> `گودل` on line 14.
- `IC-summary-2`:
  - `check commands/digits ({'\\"': 1}, {})` and `inspect lines [6]`: `G\"odel` -> `گودل` on line 6.
- `IC-summary-3`:
  - `check commands/digits ({'\\"': 9}, {})` and `inspect lines [8, 9, 11, 15, 16, 19, 21, 27, 28]`: `G\"odel` -> `گودل` (9 occurrences; line 11/12/15/16/19/20/21/27/28 align with Persian phrasing of `عدد گودل`).
- `IC-summary-4`:
  - `check commands/digits ({'\\"': 1}, {})` and `inspect lines [2, 3, 4, 11, 12]`: `G\"odel` -> `گودل` (line 2); `\textbf{...}` moves from line 3 to line 4 and `~$\Struct{N}$` from line 12 to line 11 for Persian word order (total counts unchanged).
- `IC-summary-5`:
  - `check commands/digits ({'\\"': 6}, {})` and `inspect lines [8, 9, 22, 26, 27, 45, 52]`: `G\"odel` (5x) and `L\"ob` (1x) written in Persian script (`گودل`, `لوب`); line 8/9 and 26/27 also shift `~$\Th{T}$` / `G\"odel` across adjacent lines for Persian word order.
- `IC-summary-6`:
  - `check commands/digits ({'\\"': 2}, {})` and `inspect lines [33, 34]`: `G\"odel` -> `گودل` (2 occurrences on lines 33 and 34).
- `IC-summary-7`:
  - `inspect lines [19, 20]`: `~$\Struct{N}$` moves from line 20 to line 19 for Persian word order; file-level command/digit counts match exactly.
- `IC-summary-8`:
  - `check commands/digits ({'\\"': 2}, {})` and `inspect lines [7, 8, 11, 12, 22, 24]`: `L\"owenheim` -> `لوونهایم` (2 occurrences, lines 22 and 24); lines 7--8 move `!!{formula}s` from line 8 to line 7 and lines 11--12 keep `\textbf{بیانگرتر}` on line 11 (total `{`/`}` counts unchanged).
- `IC-summary-9`: none (0 errors, 0 warnings).
- `IC-summary-B`:
  - `check commands/digits ({'1': 1, '2': 2}, {})`: `1-place` and `2-place` (lines 5--6) are rendered as `یک‌موضعی` and `دوموضعی`, matching `tb/fa.py` SLC summary 6 and `GLOSSARY.tsv`.
  - `inspect lines [5, 6, 41, 42]`: lines 5--6 are `1-place`/`2-place`; lines 41--42 move `\emph{...}` from line 41 to line 42 for Persian word order (total counts unchanged).
- `IC-summary-C`: none (0 errors, 0 warnings).
- `IL-metadata`:
  - `check commands/digits ({'2024': 1}, {'۲۰۲۴': 1})` and `inspect lines [6]`: prose year `2024` rendered with Persian digits `۲۰۲۴` (`W24` short form unchanged).
  - `check possible English words`: triggered by unchanged comment (`% Metadata for boxes-and-diamonds`) and COPY author line (`Michael Hallett \& Richard Zach`).
- `IL-main`: none (0 errors, 0 warnings).
- `IL-preface`:
  - `check commands/digits ({'\\"': 22, '1': 1, '2': 1, '1930': 1, '1929': 1, "\\'": 1, '1890': 1}, {'۱': 1, '۲': 1, '۱۹۳۰': 1, '۱۹۲۹': 1, '۱۸۹۰': 1})`: 22 `\"` (`G\"odel`, `L\"owenheim`, `L\"ob`) and 1 `\'` (`Poincar\'e`) disappear in Persian script; prose numbers `(1)`, `(2)`, `1930s`, `1929`, `1890s` use Persian digits `(۱)`, `(۲)`, `۱۹۳۰`, `۱۹۲۹`, `۱۸۹۰` matching `tb/fa.py` SLC preface (`25` inside the verbatim English quote on line 179 stays ASCII).
  - `inspect lines [35, 100, 101, 108, 115, 122, 123, 131, 136, 139, 140, 141, 145, 147, 168, 171, 183, 192, 200, 201, 204, 215, 217, 220, 231, 236, 238]`: exact lines of the accented names, Persian digits, and line 139--140 moving `\emph{...}` onto line 139 for Persian word order.
  - `check possible English words`: triggered by the verbatim English example sentences required by `tb7/DECISIONS_20261221.md` L19--22 (lines 179--181 and 214--215) and the commented-out `% \section*{Acknowledgments}` block (lines 280--296, unchanged source reuse).

---

# CHECKS (Part 2): blocks T5–T8 (19 files) in Persian (fa-IR)

Gemini 4 Neon (Google) at extra high effort, translation worker for fa T5–T8, 21 Dec 2026. Run folder `F:/olp_lang_20261220/tb7/fa/run`.

## Scope and checks run on all 19 files

- Files covered (blocks T5, T6, T7, T8; 19/19 files):
  - T5: `IL-summary-15`, `IL-summary-18`, `IL-tarski-loeb`, `ST-metadata`, `ST-main`
  - T6: `ST-preface`, `WI-metadata`, `WI-main`, `WI-introduction`, `WI-preface`
  - T7: `WI-paraconsistent-logic`, `BD-metadata`, `BD-main`, `BD-introduction`, `BD-preface`
  - T8: `SPT-metadata`, `SPT-main`, `SPT-introduction`, `SPT-preface`
- Helper apply: `python -X utf8 -I -B reuse.py T apply N only` for `N = 5, 6, 7, 8`; `errors == []` on all 19 files (all math spans including multiline `$...$` splits, environments, `\tag` markers, and line counts match source; SHA-256 digests verified against `T/check5.json`–`T/check8.json` and `T/5.txt`–`T/8.txt`).
- House style & encoding: verified `0` occurrences of `\u0654` (`هٔ`) and `0` occurrences of `\u06C0` (`ۀ`) across all 19 files (`ه‌ی` used strictly throughout), `0` Arabic kaf/yeh (`\u0643`, `\u064a`), UTF-8 without BOM, LF line endings.
- Tokens, references, labels, and citations: automated comparison verified exact preservation of every Open Logic token (`!!{...}`, `!!a{...}`, `!!{...}s`, `\usetoken{P}{derivation}`, `!A`, `!B`, `!D`, `!G`, `!L`, `!R`, `!X`) and every `\olref`, `\Olref`, `\zcref`, `\eqref`, `\label`, `\cite*`, `\href`, `\olimport`, `\input` key.
- Mandatory technical rules verified directly in assembled `T/en/*.tex`:
  - `SPT-main.tex` line 56: `\olfileid[fa]{pt}{ref}{systems} % set new file id to avoid reference conflicts`
  - `IL-tarski-loeb.tex` lines 159–160: `\intertext{...}` translated in full (including unstarred continuation line 160).
  - `IL-summary-18.tex`: unstarred prose lines 4, 36, and 46 (odd-`$` lines omitted from starred candidates by `formula.py`) translated explicitly in `draft5.txt`.
  - `IL-tarski-loeb.tex` lines 135 and 335–336: English-about-English quoted examples (`This sentence is false` and `The moon is made of green cheese ...`) kept verbatim in English with Persian framing and translated bracketed `[یا حتی فقط $\Rightarrow$]` per `tb7/DECISIONS_20261221.md`; non-metalinguistic examples in `WI-introduction.tex` translated into Persian.
  - Main files (`ST-main`, `WI-main`, `BD-main`, `SPT-main`): `\chapter{Biographies}` (`ST-main` L326), `\def\figurename{Fig.}` (`ST-main` L323), and `\olimport*{\olpath/content/open-logic-about}` kept as `COPY`/unchanged; `"Summary"` = `خلاصه`, `"Appendices"` = `پیوست‌ها` (`"Appendix"` = `پیوست`).
  - Metadata files (`ST-metadata`, `WI-metadata`, `BD-metadata`, `SPT-metadata`): exact agreed Persian titles, subtitles, and version labels (`پاییز ۲۰۲۱`/`F21`, `پاییز ۲۰۲۵`/`F25`, `زمستان ۲۰۲۶$\alpha$`/`W26$\alpha$`); `\setOLPauthor`, `\setOLPsourcelink`, `\setOLPauthorlink` kept as `COPY`.
- Second reading: all 19 assembled files in `T/en/` were read line by line side-by-side against `source/`; 11 wording/precision/register improvements were applied via `draft5.txt`–`draft7.txt` (including restoring exact biconditional `اگر و تنها اگر` in `IL-summary-18` L52, removing idiomatic religious coloring in `ST-main` L67, unifying 2nd-person singular register across `WI-main` part titles, and fixing line alignment in `IL-tarski-loeb` L195–196 and `WI-introduction` L8–9), then re-applied and re-verified.

## Helper warnings left, file by file

- `IL-summary-15`:
  - `check commands/digits ({'\\"': 1}, {})`, `inspect lines [6]`: `\"` disappears because `G\"odel` is rendered in Persian script (`گودل`).
- `IL-summary-18`:
  - `check commands/digits ({'\\"': 6}, {})`, `inspect lines [9, 22, 26, 27, 45, 53]`: `\"` disappears because `G\"odel` (5x) and `L\"ob` (1x) are rendered in Persian script (`گودل`, `لوب`).
- `IL-tarski-loeb`:
  - `check commands/digits ({'{': 5, '\\"': 27, '}': 5, '77': 1, '1951': 1, '309': 1, '56': 1, '\\,': 1, '54': 1, '55': 1, '5': 1}, {'۷۷': 1, '۱۹۵۱': 1, '۳۰۹': 1, '۵۶': 1, '۵۴': 1, '۵۵': 1, '۵': 1})`: `\"` disappears in Persian spellings of `G\"odel` and `L\"ob` (27x); the 5 empty brace groups `{}` and 1 thin space `\,` used in English nested quotation marks (`` ``{}` ``, `` ``\,` ``) are unnecessary with Persian guillemets `«‹...›»`; prose/citation numerals (`77`, `1951`, `309`, `56`, `54`, `55`, `5`) are written in Persian digits (`۷۷`, `۱۹۵۱`, `۳۰۹`, `۵۶`, `۵۴`, `۵۵`, `۵`).
  - `inspect lines [1, 54, 59, 60, 71, 83, 86, 87, 94, 97, 111, 127, 128, 130, 140, 142, 167, 168, 171, 174, 186, 187, 191, 194, 207, 210, 211, 214, 220, 225, 238, 243, 265, 266, 311, 326, 335, 339, 348]`: exact lines of the `\"`, `{}`, `\,`, and digit conversions above (plus line 59–60 where the year `۱۹۵۱` sits on line 59 in Persian word order).
  - `check possible English words left in the translation (or quoted titles)`: triggered solely by kept original titles of cited works (`Truth and proof`, `The Logic of Provability`), kept commented-out English block (lines 201–206, 269–304), and mandatory English-about-English quotes (`This sentence is false` L135; `The moon is made of green cheese ...` L335–336).
- `ST-metadata`:
  - `check commands/digits ({'2021': 1}, {'۲۰۲۱': 1})`, `inspect lines [6]`: agreed Persian version label `پاییز ۲۰۲۱` (`F21` kept).
  - `check possible English words left in the translation (or quoted titles)`: triggered by `% Metadata for Set Theory` comment and `COPY` lines.
- `ST-main`:
  - `check commands/digits ({'{': 2, '}': 2, '\\"': 11}, {})`, `inspect lines [56, 63, 67, 73, 77, 85, 92, 150, 151, 164, 178, 269, 270]`: `\"` (11x) and `{}` in `na\"{i}ve` (2x) disappear because `na\"ive`/`na\"ivety`/`na\"ively` are rendered in Persian (`ساده‌انگارانه`/`ساده‌انگاری`); lines 269–270 move `\olref[sfr][infinite][induction]{sec}` to line 270 for Persian SOV order (reference preserved identically).
- `ST-preface`:
  - `check commands/digits ({'2021': 1}, {'۲۰۲۱': 1})`, `inspect lines [29]`: year `2021` rendered as Persian `۲۰۲۱`.
- `WI-metadata`:
  - `check commands/digits ({'2025': 1}, {'۲۰۲۵': 1})`, `inspect lines [7]`: agreed Persian version label `پاییز ۲۰۲۵` (`F25` kept).
  - `check possible English words left in the translation (or quoted titles)`: triggered by `% Metadata for What If?` comment and `COPY` lines.
- `WI-main`: none.
- `WI-introduction`:
  - `check commands/digits ({'20': 1}, {})`, `inspect lines [113]`: `20th century` is written in Persian words (`قرن بیستم`, on line 111 for Persian word order).
- `WI-preface`:
  - `check commands/digits ({'2020': 1}, {'۲۰۲۰': 1})`, `inspect lines [8]`: year `2020` rendered as Persian `۲۰۲۰`.
- `WI-paraconsistent-logic`: none.
- `BD-metadata`:
  - `check commands/digits ({'2025': 1}, {'۲۰۲۵': 1})`, `inspect lines [7]`: agreed Persian version label `پاییز ۲۰۲۵` (`F25` kept).
  - `check possible English words left in the translation (or quoted titles)`: triggered by `% Metadata for boxes-and-diamonds` comment and `COPY` lines.
- `BD-main`: none.
- `BD-introduction`:
  - `check commands/digits ({'20': 1}, {})`, `inspect lines [22, 23, 67]`: `20th century` is written in Persian words (`قرن بیستم`, on line 65); lines 22–23 place `$!A$` on line 22 (`معنای~$!A$`) for Persian word order (math span preserved identically).
- `BD-preface`:
  - `check commands/digits ({'2015': 1}, {'۲۰۱۵': 1})`, `inspect lines [21, 22]`: year `2015` rendered as Persian `۲۰۱۵` on line 21.
  - `check possible English words left in the translation (or quoted titles)`: triggered by the original English title of Aldo Antonelli's lecture notes (`Classical Correspondence Theory for Basic Modal Logic`, lines 20–21).
- `SPT-metadata`:
  - `check commands/digits ({'2026': 1}, {'۲۰۲۶': 1})`, `inspect lines [8]`: agreed Persian version label `زمستان ۲۰۲۶$\alpha$` (`W26$\alpha$` kept).
  - `check possible English words left in the translation (or quoted titles)`: triggered by `% Metadata for sequents-and-proofs` comment and `COPY` lines.
- `SPT-main`: none.
- `SPT-introduction`: none.
- `SPT-preface`: none.

Counts (Part 2): 19 files, 4 blocks (T5–T8), 0 hard errors, 0 `هٔ`/`ۀ` occurrences; warnings left in 13 files (6 files have zero warnings), all justified above.
