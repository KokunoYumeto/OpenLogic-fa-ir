# Editorial decisions made in this run

## D001 — Model provenance and effort

The session identifies the reviewing model as GPT-6 Astra Pro, but does not expose a verifiable reasoning-effort setting. Options were to guess a setting or state the limitation. The records state **effort not exposed**. No claimed model or effort of an earlier source is attributed to this run.

## D002 — Units that require no textual edit after full review

Some units contain only driver commands, and some short headings already meet the requirements. The prompt requires all 722 complete unit deliverables and also excludes unchanged copies of attached sources. Options were to omit required units, make purposeless changes, or include explicitly reviewed required units even when their text needs no change. The last option best serves a complete buildable edition. Such a unit is returned as a required edition component with zero textual changes and an explicit review record; it is never counted as reviewed merely because it was copied. Other unchanged attached source files are excluded from every returned ZIP.

## D003 — Specific glossary compounds and general enumeration terminology

GLOSSARY.tsv explicitly prescribes «محاسبه‌پذیرِ برشمردنی» for *computably enumerable* and «م.ب.» for *c.e.*, while prescribing «شمارش / شمردن» for the independent enumeration concept. Options were to rewrite the compound by analogy or preserve the explicit entry. The explicit compound is retained; bare enumeration/enumerate/enumerable follow شمارش/شمردن/شمارا. This decision applies throughout the edition.

## D004 — Parallel work and book order

The prompt requests book-order revision and permits no stopping for confirmation. Four workers handle disjoint contiguous ranges of the **order column**, each in order. Unit numeric identifiers are not used as book order. This preserves chapter continuity and avoids skipping the supplementary units interspersed in the manifest.

## D005 — What an automated checker proves

check_unit.py checks selected formula/structure deltas and surface features; it does not establish sentence fidelity or mathematical truth. Review records and automated outputs are separate. A unit reaches final status only after sentence comparison, evidence dispositions and required mechanical checks. Translation comparison is recorded as a targeted check of translation, not an independent mathematical re-proof.

## D006 — Related English names that share a Persian term

English *sort* and *type* are related notions and the edition uses «نوع» for both. Where OLP-0178 explicitly changes the English name from sort to type, simply repeating «نوع» would obscure that lexical observation. The Persian keeps the one chosen term and identifies the two English names at that point. This is not a second Persian technical rendering. Inflection and ordinary grammatical forms of a decided term are permitted throughout.

## D007 — Formula differences already corrected in the input

The English errata branch sometimes corrects a formula that is already correct in Persian. Such a unit records “already corrected; retained” with the actual formula. The formula is never reverted merely to make the Persian look like uncorrected English. Equivalent pre-existing grouping notation is also retained unless mathematical or LaTeX evidence requires a correction.

## D008 — Minor fixes present only in the supplied errata branch

Some branch hunks are not separate numbered class-b entries (for example missing “as” in OLP-0179). The branch is part of the supplied evidence. These receive explicit branch-only erratum identifiers and dispositions, in addition to all mandatory class-b entries. They are not invented as new discoveries.

## D009 — Rendering intensional in the overview of modal logic

The input «شدتی» is a literal intensity-like rendering that does not explain the semantic distinction. The attached canon and existing term table did not settle it. A Persian primary publication was downloaded and read: Quine, «ارجاع و وجهیت», Sharif Mathematics Magazine, third series, issue2, spring1403, translator preface printed p69 and discussion p77. The preface names «مفهوم» as an available equivalent of intension while choosing the coinage «مفهام»; the discussion uses «مفهامی» and also «مفهومی». The revision chooses the regular adjective «مفهومی» from the attested «مفهوم», paired with «مصداقی». Its citation and file SHA-256 are in records/EXTERNAL_SOURCES.tsv. The source PDF and text extraction are excluded from deliverables.

## D010 — Historical prose, pronunciation notes and names

The biographies contain English pronunciation hints, untranslated image captions and reading-list titles, and Western digits in ordinary Gregorian dates. Style §3 explicitly requires omission of English pronunciation notes and Persian-script names with the Latin form at first mention. The revision applies those requirements, translates descriptive captions and reading titles, and uses Persian digits for Gregorian dates in running Persian prose without changing the calendar or the dates. Digits and text inside mathematics, citation keys, labels, filenames and other machinery stay unchanged. Original-language bibliographic titles may remain as identifying metadata when a Persian gloss is supplied. NOTATION.md more specifically requires the Latin identification once per chapter. After an initial per-biography interpretation, the biographies and historical sections were backfilled to the chapter scope; Persian names remain at every occurrence. A name in a heading does not replace its parenthetical Latin identification in prose. Historical assertions are compared to the supplied current English; no independent historical fact-check is implied by a translation review.

## D011 — Newly discovered historical errata and source hashes

The biography of Julia Robinson repeats a false historical priority: first woman elected to the whole National Academy of Sciences. The Academy’s own memoirs distinguish Robinson’s priority in its mathematics section from Florence Sabin’s earlier election. The task asks for every further English error; the revision therefore corrects this source error too, documents the narrower statement and primary evidence, and retains the existing citation machinery. It does not initiate a general historical fact-check of all biographies. The web service opened the NAS sources, while a direct request for PDF bytes returned HTTP403. Rather than inventing a PDF checksum or stopping, EXTERNAL_SOURCES.tsv identifies SHA-256 values explicitly as hashes of the exact retrieved text representations, with pages and original PDF URLs. Those representations and the source PDFs are excluded from returned ZIPs.

## D012 — Incomplete mathematical arguments in historical exposition

Some historical passages intentionally present a proposal and then criticize it (for example the infinitesimal derivative expression in OLP0634). Those are retained with their tentative scope. Other passages purport to prove a result but contain an unnoticed gap, or the Persian has already replaced a defective source argument. Those require correct mathematics, not restoration of the error. OLP0638 now states a consistent binary convention and gives a valid omitted-output example; OLP0639 retains and completes the valid uniform-convergence/compactness proof while restoring the missing historical and geometric explanation in corrected form. Each departure has a source-error record and check events. Existing citations, theorem labels and unaffected formulas stay intact. A benign duplicated drawing command in0639 was restored because the current English contains it; it does not change the figure.

## D013 — Axiomatization terminology

The explicit glossary fixes axiomatized as اصل‌بندی‌شده. The noun and verb therefore use اصل‌بندی and اصل‌بندی کردن; they are regularly derived from that fixed form. The distinct explicitly prescribed adjectives اصل‌موضوعی‌پذیر and اصل‌موضوعی‌پذیری remain. The style guide’s active-voice example with اصل‌موضوع‌بندی illustrates grammar, and does not override the glossary. This choice has been communicated to every reviewer and applied retroactively to root’s completed units.

## D014 — Literal expansion of prose term commands

Style§2 explicitly requires literal Persian terms with the grammar their sentence needs, while the preservation rule generally protects LaTeX commands. Some headings and prose still use `usetoken` for technical words. Those are a narrow case of the term-insertion problem the revision is expressly intended to fix. The decision is to expand prose/headings into the decided literal forms and check their inflection, recording the change; actual mathematical, reference, import, label and configuration commands remain protected. A command shown as an example of source machinery is assessed separately and is not blindly replaced.

## D015 — Dependency order for partial-function lambda proofs

The source’s direct composition and primitive-recursion terms can discard an undefined input. The general closure theorems are nevertheless true. The completed repair will separate the valid constructions for total input functions from the general partial-function proofs: total primitive-recursive representability and a fixed-point search with its output decoder inside the terminating branch establish computable-to-lambda definability via Kleene normal form; the general closures then follow from computability equivalence and computable-function closure. This avoids circular use of the general closures and preserves the statements. Root took responsibility for0350/0352/0353/0355;0354 remains the terminology reviewer’s completed fixed-point unit. At this checkpoint, the new proof repair is in progress and those unfinished units are not counted complete.

Completion update, 2026-11-28 05:51 Europe/Berlin: all four linked units0350/0352/0353/0355 have now been fully repaired and checked. The direct constructions are explicitly scoped to total functions (تابع تام); the general partial closure statements remain and have noncircular proofs. The direct search places its decoder inside the terminating branch and invokes the leftmost-normalization theorem, checked in Barendregt–Barendsen, Introduction to Lambda Calculus, March2000 edition, theorem4.22, p30. Counterexamples explain why merely having no normal form is not sufficient for an arbitrary partial selector. This update does not retroactively change checkpoint01, where0350 was still pending. All current evidence coverage and required checker explanations for the four units pass.

## D016 — Normalization measures and proof scope

The source’s maximal-cut selection can duplicate another maximal-rank segment. The corrected natural-deduction proof selects the earliest first occurrence of a maximal-rank cut in a postorder traversal that visits side premises before the major premise; copied subproofs then cannot begin such a segment. Cut length still counts every maximal-rank segment, including shared tails. The agent’s written re-proof and root’s independent examination are recorded separately. Contexts may shrink when unused assumptions disappear; ambient weakening restores the original typing context if required.

Typed lambda beta strong normalization uses a complete reducibility-candidate proof, not the defective maximum-rank/count shortcut. Because candidates are sets of raw terms, the sum candidate checks reachable injection payloads for every annotation. Beta strong normalization alone does not establish full proof normalization with commuting conversions. The full weak-normalization claim is retained via the independently proved natural-deduction result, while beta reductions and full proof conversions are explicitly distinguished. Neither computer search nor this review is described as a formal proof certificate.

## D017 — Valid existing exposition and historical removal instructions

The earlier records for0493 correctly say that an irrationality verification is optional exposition, not an English-source defect. The supplied Persian already contains a valid such paragraph. The user’s current requirement that existing paragraphs remain takes precedence over a historical cleanup action in another edition. The paragraph is retained; each prior record is dispositioned, and no English error is invented. Similar judgments distinguish necessary mathematical repair from merely optional expansion.

## D018 — Meaning-dependent term choices

Formal semantic term values, including numeral denotations and subterm denotations, use ارزش. Ordinary numerical or computational function outputs use مقدار. The distinction follows the supplied candidate audit and is explicit in TERMS; completed units affected by the clarification were backfilled. Likewise, semantic extensionality in0205 is مصداقی‌بودن, derived from the decided مصداقی, while the set-theoretic extensionality axiom remains اصل گسترش. These are different concepts, not competing renderings of one concept.

## D019 — Experimental lambda namespace

The experimental lambda-definability chapter uses the canonical namespace lam/ldf. The driver and arithmetic section mistakenly used rep, and the exercises used dfl. Those identifiers are corrected to ldf, with a cross-reference inventory confirming the intended target namespace. This is a documented LaTeX/reference repair; it does not silently rename valid labels. The experimental chapter’s explicitly unproved theorem remains explicitly unproved, and its valid total-function constructions are distinguished from strict partial-function closure.

## D020 — Auxiliary constants in axiomatic first-order proofs

The QR rule restricts its auxiliary constant against the entire premise set. Consequently, a proof cannot simply be reused after enlarging that set, especially when an infinite set mentions every original constant. The revision permits finitely many fresh auxiliary constants in a finite language expansion for internal proof lines; premises and endpoints remain in the original language. Monotonicity and transitivity use induction and local copies of QR premise derivations, renaming only the relevant auxiliary uses. Ordinary occurrences in endpoints or other lines are not blindly renamed. The QR constant must also be absent from the quantified formula’s matrix before the distinguished variable is substituted. Structures of the original language may be expanded arbitrarily for soundness. The affected units and counterexamples are recorded by the axiomatic-proof reviewer.

## D021 — Preserve existing source comments

Prompt rule6 explicitly protects comments; rule11 requires untranslated English prose to be removed. Options were to translate comments as if they were printed book text, or apply the more specific preservation rule. Existing comment text is preserved byte-for-byte, while the translation requirement applies to rendered book prose. A comment may change only under the listed exceptions: a current-English change, a documented source or LaTeX defect, or restoration of missing machinery. Earlier purely linguistic comment edits are backfilled to the input text, with per-unit audit updates; this does not remove any rendered correction. Root’s completed units had no changed comment strings when checked at06:56 Berlin.

## D022 — Empty sequence aliases and total sequence operations

The source accepts both0 and1 as empty-sequence codes but its recursive concatenation returns the left input code when the right side is empty. The alternative bounded minimum returns0 when both inputs are empty. To make the two numerical functions agree on all accepted codes, the bounded-search version explicitly returns the left code in that case. For nonempty output, EFL044’s required-prime divisibility condition ensures the canonical output code divides every satisfying candidate; the least candidate is therefore correct even though larger candidates can contain extraneous prime factors. No false defect is attributed to that sufficient condition. The subsequence operation states its genuine-window domain and uses the already-defined zero default for out-of-range entries to give a total extension.

## D023 — Rózsa Péter transliteration

The supplied canon does not decide between the edition’s پِتِر and پیتر for the mathematician Rózsa Péter. This run uses the unvowelled پتر consistently, with the Latin Péter at first chapter mention. This is an editorial transliteration choice, not a claim of canon attestation, and does not affect unrelated people named Peter.

## D024 — The fixed program numbering

The computability chapters use a standard numbering of finite syntactic program descriptions. Universality alone, for an arbitrary extensional enumeration, would not establish either infinitely many indices per function or a primitive-recursive parameter-specialization operation. The revised wording makes the intended syntactic coding explicit: distinct program descriptions have distinct codes, adding finite inert instructions supplies padding, and assembling a fixed-parameter program is primitive recursive. Every natural code still denotes a partial function through the universal evaluator; syntactically invalid descriptions denote the everywhere-undefined function under the chosen checker. This removes the source’s inconsistent “not an index of any partial recursive function” alternative without changing the diagonal theorems. An empty runtime tuple handles zero remaining parameters in s-m-n.

## D025 — Arity adjectives and domain-specific canon compounds

The canon explicitly attests «عملگر یکانی» for a unary operator and «رابطه‌ی دودویی» for a binary relation, while «عمل دوتایی» appears for a binary algebraic operation. These compound-specific attestations outrank edition frequency within their concepts. They do not automatically settle every function/predicate description. Unary/one-place function or predicate arity uses the edition’s sound majority «یک‌موضعی», with explicit alias rows; two-place arity uses «دوموضعی». Unary numeral notation uses «یکانی». English unary versus one-place alone never justifies two Persian terms for the same concept. TERMS records these scopes and the exact canon pages, and completed affected units are backfilled.

## D026 — Output after overwriting the left boundary symbol

The source permits a machine to overwrite cell0, but defines every halted output by a decomposition that assumes the old endmarker still occupies it. Options were to forbid the already-permitted overwrite, leave some halted outputs undefined and weaken later simulation claims, or reserve the boundary position independently of its symbol. The last option preserves the existing machine class and general disciplined-simulation claim. Output ignores cell0 and trims only the right blank suffix; formally C=τ concat O concat blank^j for someτ∈Σ, withO empty or endingnonblank. All ordinary examples retain identical outputs. A disciplined simulator preserves its own physical boundary marker and keeps the virtual cell0 symbol in finite control. Interior occurrences of the marker in arbitrary input are not confused with that boundary. The source defect and independent second review are recorded in0257.

## D027 — An implicit paragraph token is not an absent macro argument

The inspected iftag macro takes three mandatory arguments. In some calls only two braced arguments are visible, but the following blank-line paragraph token supplies the third. The prior finding OLSYN-007-EXPLICIT-FALSE-BRANCH explicitly classifies adding{} in this situation as an optional improvement, not an established build defect or swallowed text. Such calls are therefore preserved under rule6. The initially proposed0239 rewrite and its new-error row were withdrawn after this cross-unit evidence review. A separately demonstrated malformed nested scope, as in0151, remains a documented repair. Macro signatures were checked from primary source; this is not a claim of a full build.

## D028 — Configuration bounds and the weak order axioms

The first-order machine encoding assumes only successor growth and transitivity, not discreteness or linearity in arbitrary models. A configuration cutoff based on the last initially nonblank cell therefore fails for input strings with trailing blanks: a nonnegative-rational model may contain unaccounted positions between that cutoff and the input length. The cutoff now covers the entire input word and all visited positions, including the initial cell1. The empty-input base is proved from the order axioms. The source’s overwritten-cell displays and frame exercise are repaired consistently with this invariant; the countermodel and an independent second review are recorded in0271. No extra order axioms were silently added.

## D029 — Formal properties, ordinary features and late terminology backfills

The alternatives خاصیت and ویژگی cannot be decided by undifferentiated word counts: those counts mix mathematical predicates with ordinary descriptions. Direct supplied-canon evidence (IUT PDF 23; Discrete PDF 37 and 55) decides formal property as خاصیت. Ordinary descriptive feature remains ویژگی. Every proposed late replacement was read in context; root’s 106 candidates produced 105 replacements and one retained ordinary feature in the Berkeley paragraph. The complete disposition list is in records/ROOT_TERM_SWEEP_DISPOSITIONS.tsv. The same scoped decision was applied to the other reviewers’ completed units. Subderivation is اشتقاق فرعی, with the required Persian inflections; subproof is a different concept. No blanket substring rule was used to equate distinct concepts.

## D030 — Valid sequence and proof-tree codes

The choice is between accepting arbitrary natural numbers whenever their decoded coordinates happen to pass the old test, and testing that they actually encode the promised syntactic object. The first choice is false: 42 has an extraneous prime factor but is misread by the old sequent test as an empty pair. Units 0286–0288 therefore state the primitive-recursive Seq test, retaining both source-approved empty codes 0 and 1, and requiring a nonempty initial prime segment for codes greater than 1. LK and ND add local Shape and Node tests; recursive correctness is still checked over the finite subtree list. These are source-error repairs, not a change to existing rule numbers or valid examples. Individual new-error records explain the counterexamples, domains and bounds.

## D031 — Natural-deduction labels and bounded paths

In 0287, label 0 denotes an assumption that is not discharged. It cannot be tested by the same ancestor-label inequality used for positive labels, because ordinary nondischarging rules also have discharge label 0. OpenAssum explicitly preserves zero-labelled leaves, and implication introduction permits a genuinely vacuous discharge. The alternative of banning zero-labelled assumptions would contradict the preceding definition and is rejected. Positive labels are normalized to the particular discharge node and eligible premise branches; a positive-labelled leaf can remain open in a subderivation whose discharge ancestor is outside it. This permits a finite primitive-recursive normalization without changing provability. For disjunction elimination, the A and B assumptions retain their separate branch requirements. The proposed bounded-path search uses an actual finite child path and its proved bound; it does not retain the source’s false claim that the duplicated subtree list has length at most the original code.

## D032 — Axiomatic proof certificates and their sentence domain

The general axiomatic calculus permits formulas, whereas the arithmetization section’s existing Sent tests recognize sentence instances. The revision states the restricted coding domain explicitly. For consequences between sentences, sentence-only certificates suffice; it does not claim to code every arbitrary open-formula derivation. Moreover, the final Prf relation in 0288 codes an assumption-free derivation of a finite nested conditional whose antecedents belong to Γ. It is not falsely identified with the original direct derivation from Γ. The deduction theorem and repeated modus ponens give the equivalence of certificate existence and provability. The hCond recursion is retained, and the selected antecedent list is reversed to match its actual order. QR checks matrix freshness as well as antecedent freshness and uses a bound that includes a fresh constant even when the quantified variable is absent. This is compatible with the auxiliary-language decision D020.

## D033 — Preserve the actual proof-rule bases

The arithmetic coding tables follow the actual LK and natural-deduction rules in the preceding chapters. The syntax code table keeps its tag-dependent symbol alternatives, including the supplied errata additions for truth and the biconditional. Those syntax alternatives alone do not authorize inventing new inference rules or renumbering the existing tables. The LK initial-sequent test does restore the truth/falsity cases explicitly present in its earlier rule definition. Abbreviation conventions remain those of the applicable syntax and proof-system chapters. No unsupported new ND truth or biconditional rule is claimed.

## D034 — Bounds versus established counterexamples

Some source bounds are replaced by an explicitly proved larger bound, while other assertions are actually refuted. The records distinguish these. In 0283 the selected canonical postorder formation sequence contains only genuine subterms; arbitrary formation sequences may contain unused material, so their size is not bounded by the final term. In 0284 the last formula code already equals the target code, refuting the assertion that all entries are smaller. In 0292 the Chinese-remainder witness is an existence argument; its least-common-multiple construction is not falsely used as a primitive-recursive definition in a basis that excludes recursion. A harmless larger bound is never reported as a counterexample to a smaller bound without an actual refutation.

<!-- BEGIN CONSOLIDATED REVIEWER DECISIONS -->

## Consolidated reviewer decisions

The following authored notes are incorporated into this central record. Their dated updates retain the decision history; a later explicit correction supersedes its earlier provisional wording. All 722 units are now reviewed. Specific source-error decisions also have their exact source excerpt, defect, correction and provenance in ENGLISH_ERRATA_NEW.tsv; their alternative is to retain the defective source statement, which the prompt’s mathematical-correctness rule rejects. This does not classify every explanatory clarification as a newly refuted theorem.

### Terminology and evidence order

Source of this authored decision record: `records/terminology_decisions.md`.

## Terminology decisions, initial inventory

Date: 28 November 2026. Editor: GPT-6 Astra Pro; effort setting not exposed to the agent. Run: terminology.

The initial TERMS.tsv contains 357 decisions, including every normalized `!!{...}` key in the current English corpus. The accompanying script counts literal, whitespace-normalized occurrences in all 722 supplied Persian units. These are lexical counts, not frequencies of translated concepts: for example, «دنباله» includes genuine sequences as well as wrongly translated sequents. Counts may overlap when a compound contains a shorter listed term. The original edition is the counting baseline; later changes do not retroactively alter the original counts.

Aligned emphasis in the old English and Persian, where the numbers of emphasis groups agree, supplies discovery candidates. It does not prove sentence alignment. Candidate strings in this mechanism can be inflected forms, and the terms table labels them accordingly. Individual unit review must correct mistaken alignments and add newly discovered renderings. There are no explicit `\\index` commands in the supplied English unit corpus, so the initial inventory draws on tokens, emphasized technical expressions, and recurring prose terminology. It does not claim that mere token coverage proves coverage of all technical prose.

### Specific compound versus general enumeration rule

The glossary explicitly fixes *computably enumerable* as «محاسبه‌پذیرِ برشمردنی» and *c.e.* as «م.ب.», while separately preferring «شمارش / شمردن / شمارا» for enumeration/enumerate/enumerable. Options were to mechanically replace every برشمرد-derived form or to retain the explicitly specified compound. Decision: retain the compound and abbreviation. It names effective enumerability, which is a different concept from bare countability. The more specific glossary decision controls; do not replace its برشمردنی mechanically. The historical phrase *recursively enumerable* follows this compound as «بازگشتیِ برشمردنی».

### Orthography versus glossary token spelling

The glossary's «زیر‌فرمول» has an internal zero-width separator. The style guide §3 explicitly prints the required «زیرفرمول». Decision: use «زیرفرمول» and corresponding plurals; this changes orthography, not terminology. Ezafe, indefinite suffixes, plurals and verb inflections are grammatical forms of one rendering, not rival terms.

### Evidence order and canon

The consulted Iranian canon includes the page-level text of IR-GHAFFARI-TOMANIAN-DISCRETE, IR-IUT-KHANI-ZAREI-SET-1400, IR-GUILAN-COMPUTER-1392, and IR-MATH9-TEACHER-1394. The Afghan school source is not evidence for Iranian university terminology. Citations in TERMS refer to one-based PDF pages, not printed page numbers. No extracted source text is delivered.

Explicit glossary choices override canon variants, notably «متعدی» despite «تراگذری» in the discrete-mathematics book. For concepts absent from the glossary, canonical usage overrides the edition's majority: «نظریه‌ی ساده‌انگارانه‌ی مجموعه‌ها», «پادبازتابی», «ایزومرفیسم / ایزومرف», «معکوس», «بخش ابتدایی», «اردینال», «نرمال», «شِما», «همیشه‌درست», «مجموعه‌ی توان», and «ادراک». The readings and exact pages are recorded in TERMS. Where the canon contains different words for different concepts, preserve the distinction: graph in graph theory is «گراف»; graph of a function is «نمودار تابع». Mathematical numerical value is «مقدار»; semantic value and the configured value token remain «ارزش».

### Initial inventory limits and further refinement

This is an early working terminology table, intended to unblock sentence revision. It is not a certificate that every listed term's application has already been checked in every unit. Counts of variants are exact for the listed strings; the completeness of the variant set must be refined through sentence review. Reviewers should send newly encountered concepts or conflicting contextual evidence to the terminology editor and record any revisions to decisions here. Color tokens colorC/D/E are illustration configuration tokens rather than mathematical concepts; C is explicitly identified as red by the source discussion, while D/E require verification against the figure palette before changing literal source machinery.

### Subsequent contextual additions

The inventory was expanded after sentence review. Antisymmetric is the adjective «پادمتقارن», consistent with protected correction FA0014-HYPHENATION; the former draft adjective «پادتقارن» was withdrawn. Source-introduced synonyms can remain where the source explicitly defines both names: application of a function to a set is «اعمال», while its resulting image is «تصویر» (OLP-0023). This is a deliberate naming distinction, not accidental inconsistency.

Intensional is «مفهومی», derived from the attested option «مفهوم» for intension in the translator preface to Quine, «ارجاع و وجهیت», Sharif Mathematical Journal, third series issue 2, spring 1403, printed p69. The source chooses a different coined root «مفهام» and hence uses «مفهامی» for its own adjective; no direct attestation of the phrase «منطق مفهومی» is claimed. Root reviewer consulted this primary Persian source and recorded its URL and hash in EXTERNAL_SOURCES.tsv. This paragraph uses printed page numbers, unlike the canon PDF-page citations above.

### Function outputs and semantic values

The supplied AUDIT_OLP_0034.md, lines143–158 and203, explicitly distinguishes general function outputs «مقدار» (including binary sequences) from truth/semantic values «ارزش» and recommends splitting the overly broad glossary entry by sense. The canon Discrete Mathematics PDF p48 also uses مقدار for f(x). TERMS records a separate function-value concept; the supplied GLOSSARY.tsv is not changed, and the configured logical value token remains ارزش. This is a documented contextual distinction, not a blanket replacement of the glossary form.

### Axiomatization and fixed adjectival forms

Axiomatization is «اصل‌بندی» and axiomatize is «اصل‌بندی کردن», derived from the explicitly fixed GLOSSARY adjective «اصل‌بندی‌شده». The separate explicit glossary forms «اصل‌موضوعی‌پذیر» and «اصل‌موضوعی‌پذیری» remain unchanged. REGISTER_STYLE_GUIDE §5 uses «اصل‌موضوع‌بندی می‌کند» as an example of active phrasing; that example does not establish a competing compulsory term and does not override the glossary-derived family. Root approved this decision and both other revision agents were informed.

### Natural-deduction terminology (review expansion)

Added major/minor premise = مقدمه‌ی عمده / مقدمه‌ی فرعی, open/closed assumption = فرض باز / فرض بسته, discharge label = برچسب رفع, and prenex form = صورت پیشوندی. Evidence is the chapter usage reported by its reviewing agent (evidence_index), not an invented canon page. «مقدمه‌ی عمده» remains distinct from principal formula «فرمول اصلی». «برچسب رفع» follows the fixed discharge = رفع decision; ترخیص and مرخص variants are included in literal lexical counts where present.

### Later chapter refinements

The table now distinguishes collective totality «مجموع» from logical completeness «تمامیت», and mathematical analysis «آنالیز» from ordinary analysis «تحلیل». The KNOWHOW record on OLP0052–0054 identifies the totality issue as translation-only but does not supply the exact chosen rendering; the table states this limitation. «دستگاه اثبات» is retained for proof system as a formal system for proving; individual proof objects remain «برهان». Truth-functional completeness is «تمامیت تابع‌ارزشی».

Added model-theory overspill «سرریز», substructure «زیرساختار», structure extension «گسترش» (distinct from language expansion «بسط»), and elementary equivalence «هم‌ارزی مقدماتی». Added truth-value evaluation «ارزش‌یابی», distinct from valuation «ارزش‌گذاری»; contingent formulas «ممکن» in the chapter-defined sense, local determination «تعیین موضعی», and uniform substitution «جانشینی یکنواخت» (uniform does not mean monotonic «یکنوا»). These choices are identified as chapter usage or transparent derivation, not as unattested canon quotations.

The algebraic compounds «معکوس جمعی» and «معکوس ضربی» have exact bilingual attestations in AF-MOE-MATH10-1398, one-based PDF pp293 and298 respectively. Equivalence class is consistently «رده‌ی هم‌ارزی», with observed «کلاس هم‌ارزی» variants counted. Complete development in lambda calculus is «بسط کامل»; the relation itself is «کاهش موازی».

### Semantic value clarification

Formal semantic term denotations use «ارزش» throughout: Value(t,M), denotations of subterms, and numeral denotations in a structure. The numerical nature of a denotation does not by itself make it an ordinary function-output use. «مقدار» remains the ordinary mathematical/computational output term. OLP0360 accordingly distinguishes the opening function-output discussion («مقدار») from the subsequent value of a lambda term or free variable in its interpretation environment («ارزش»).

### Fixed-point conventional naming (OLP-0379)

The displayed Y_C formula is described as the Curry combinator, retaining the source symbol. Klop2007, PDF pp1–2 / printed197–198 (§§1.1–1.2), explicitly supplies this name and distinguishes it from the reducing Turing combinator. The wording makes no exclusive historical-priority claim and does not assert that Church could not have proposed an equivalent construction. Exact retrieved PDF hash and URL are in EXTERNAL_SOURCES.tsv (KLOP2007-FIXEDPOINTS).

### Later chapter decisions: modal and counterfactual terminology

Counterexample is **مثال نقض**, directly attested in IR-MATH9-TEACHER-1394 PDF65 (printed51) and AF-MOE-MATH10-1398 PDF410. The original lexical counts are مثال نقض9, پادمثال5, پادنمونه2; these are literal full-corpus counts, not sense counts. The canon decision was broadcast to all reviewers; countermodel is a separate concept.

The abstract property of being a tautology is **همیشه‌درست‌بودن**, regularly derived from the canon adjective; an individual tautology is **فرمول همیشه‌درست**. Axiomatic is **اصل‌موضوعی**, independently of the fixed glossary participle axiomatized. Metatheory is **فرانظریه**; do not silently conflate it with metalogic. Counterfactual terms (sphere model, system of spheres, centered, nested, antecedent strengthening, agglomeration and contraposition) use the chapter renderings reported by its assigned reviewer and explicitly identified in TERMS. The ontic rendering وجودشناختی is scoped to OLP0521 usage; it does not assert an independently established ontic/ontological philosophical distinction.

First Latin mentions continue to be scoped by the UNITS.tsv chapter metadata. The normal-modal-logic part driver is a separate metadata unit. All later inventory additions are reproducibly counted by build_terms.py against the722 original Persian units.

### Correction to the provisional set-theoretic Separation decision

The earlier edition-only choice جداسازی is superseded for the **set axiom**. A direct re-reading of IR-IUT-KHANI-ZAREI-SET-1400 PDFp19 (printed18) found اصل تصریح, footnote18 specification, with the restricted-comprehension formula. Because Specification and Separation name the same set-theoretic schema here, the supplied canon governs: separation/specification = **تصریح**, separation schema = **شِمای تصریح**. The separate notion of logical separation stays **جداسازی منطقی**. This is a correction of the provisional inventory, not a change to GLOSSARY.tsv. All reviewers were notified before the set-theory schema block. Replacement remains جای‌گذاری (IUT PDF20); its schema is شِمای جای‌گذاری. Frege-specific extension and value-range compounds are separately scoped in TERMS so they do not cause blanket replacements of ordinary instances, range, or semantic values.

### Proper-name choice: Rózsa Péter

For this mathematician only, the edition uses **پتر**, without optional vowel marks, with Latin Péter at the first occurrence in each metadata chapter. The source OLP-0223 has پِتِر in Ackermann–Péter; the biography's competing پیتر is standardized by root. A search of all supplied canon page texts found no relevant attestation: their Peter/Peterson/پتر hits concern other names or unrelated word fragments. This is an editorial transliteration choice, not a canon citation and not a replacement rule for every person named Peter.

### Minimal and least elements

The named order-theoretic concepts remain distinct. **عضو مینیمال** means that no different member is smaller; **عضو ابتدا** means that this member is below every different member. IR-IUT-KHANI-ZAREI-SET-1400 PDF23 (printed22) explicitly uses عنصر ابتدا with the formula ∀y∈a(x=y∨xRy), continued on PDF24. The revised compound follows that canon form while using fixed element=عضو. The edition's competing عضو کمینه does not override this canon attestation. IR-GHAFFARI-TOMANIAN-DISCRETE PDF248 uses عضو مینیمال for minimal nonzero elements in a Boolean algebra; this evidence supports the word but is not falsely presented as a printed general-poset definition. Ordinary numeric minimization and smallest-value prose require their own contextual sense assessment. All reviewers were notified before the ordinal chapter.
## Scoped arity compounds and later computability terminology

Direct canon review found «عملگر یکانی» defined by one operand in IR-GUILAN-COMPUTER-1392, PDF/printed p45, and «عملگر دودویی» defined by two operands on p46. IR-GHAFFARI-TOMANIAN-DISCRETE, PDF p53 / printed p43, explicitly uses «رابطه دودویی» for a relation on a set; this corrects the earlier unsupported table choice «رابطه‌ی دوتایی». The same discrete-mathematics canon uses «عمل دوتایی» in its Boolean-algebra definition, PDF p221 / printed p211. These are compound-specific attestations, not evidence that every adjective must be projected onto every technical noun.

After discussion with the root reviewer, function/predicate argument count uses the defensible edition forms «یک‌موضعی»، «دوموضعی»، «سه‌موضعی». English unary and one-place are aliases in that scope, not different concepts; similarly binary and two-place. Unary numerical notation remains «یکانی», as does the separately scoped monadic second-order logic adjective. Programming operators retain the canon compounds «عملگر یکانی/دودویی». Counts in TERMS remain literal, overlapping lexical counts; the decision does not claim that all literal occurrences were manually sense-counted.

The greatest-common-divisor term «بزرگ‌ترین مقسوم‌علیه مشترک» is directly attested in Discrete PDF p33 / printed p23, exercise23, with further uses at PDF225/printed215 and polynomial definition PDF254/printed244. «تابع ثابت» has an explicit bilingual definition in AF-MOE-MATH10-1398, PDF95/printed88. Oracle, index set, nontrivial, arithmetical hierarchy, self-reference, and the later set-theory recursion/level vocabulary have edition or derived evidence as stated in each table row; no canon attribution is invented.

Countermodel uses «پادمدل», following established edition usage (24 literal matches, including inflections). This is a model-specific technical concept, distinct from the broader counterexample «مثال نقض». OLP-0442 had conflated them and is corrected contextually.



### Choice chapter compounds and paradox

`paradox` is **پارادوکس**, directly attested in IR-IUT-KHANI-ZAREI-SET-1400 PDF page 8 (Russell paragraph), repeated on pages 10, 19 and 70, and IR-GHAFFARI-TOMANIAN-DISCRETE PDF page 35 / printed page 25. This is distinct from contradiction = تناقض. The competing edition form تناقض‌نما is normalized in this technical sense. The choice-chapter terms اندازه‌پذیر، اندازه‌ناپذیر، جبر سیگما، جمع‌پذیری شمارا، مجموعه‌ی انتخاب، انتخاب شمارا، اَبَروظیفه، گروه آبلی، گروه آزاد are retained from chapter usage reported by the assigned reviewer; no exact canon attestation is claimed for these compounds. تابع انتخاب already has direct IUT page 18 evidence. Counts in TERMS remain corpus-wide literal counts, not manually disambiguated sense totals.


### Infinity axioms and historical philosophy

The ZF inductive-set axiom is **اصل وجود مجموعه‌ی نامتناهی**, directly named in IUT PDF18/printed17 and PDF20/printed19. Principia’s axiom about infinitely many individuals is a different formal axiom; use **اصل نامتناهی‌بودن** there as an explicit editorial rendering, without attributing it to the set-theory canon. This scope split was agreed with root after reading the actual canon clauses. Hilbert-style finitary methods are **متناهی‌گرایانه**, as already used in OLP-0313/0319; the ordinary object adjective finite remains متناهی. Added the historical compounds منطق‌گرایی، شهودگرایی، اصل کاهش‌پذیری، تحلیلی، ترکیبی، پیشینی، نظریه‌ی برهان، منطق سوری، مدرسی with edition/derived evidence and explicit sense limits. Mereological and prefixed-tableau compounds likewise retain the reviewed source chapter’s meanings; no exact canon authority is invented.
## Final induction and mathematical-property scope

Formal mathematical **property** is **خاصیت**, including predicates used as induction properties and named relation properties. This choice has direct supplied-canon evidence: IR-IUT-KHANI-ZAREI-SET-1400 PDF p23 / printed p22 uses it for irreflexivity and transitivity; IR-GHAFFARI-TOMANIAN-DISCRETE PDF p37 / printed p27 uses it for P(x), and PDF p55 / printed p45 names relation properties. The original-corpus literal counts are خاصیت 140 and ویژگی 261, but these mix formal properties with ordinary descriptive features and do not override direct concept-matched evidence. Ordinary **feature** prose may retain ویژگی. The earlier derived hereditary-property entry is therefore revised to **خاصیت وراثتی**; finite model property and diamond property already use خاصیت.

The final methods chapter retains **تابع فرمول‌ساز**, **حالت پایه**, **استقرای قوی**, **مجموعه‌ی تعریف‌شده به‌طور استقرایی**, and **زیرترم**. The toy classes **ترم خوش‌ساخت**, **ترم فراخوش‌ساخت**, and **ترم بی‌کروشه** are explicitly chapter-local definitions, not claims of standard technical nomenclature. Empty bounded universal quantification in OLP-0616 is explained as **صدق در حالت تهی** or **سوربندی با دامنه‌ی مقیدِ تهی**; it is distinct from an unused bound variable and does not require an empty first-order domain.

For OLP-0082/0096, **principle of substitutability of identicals** is **اصل جانشین‌پذیریِ اشیای این‌همان**, and **Leibniz' Law** is **قانون لایبنیتس**. This is a definition-faithful derived rendering: identicals denotes identical objects, not identity formulas. No direct supplied-canon attestation is claimed.

## Evidence-priority clarification for three retained compounds

The final evidence rows for **constant function**, **additive inverse**, and **multiplicative inverse** now make the decision hierarchy explicit. Their Persian renderings are unchanged, so no source propagation is required. Constant function is retained from sound established edition usage (literal original-corpus counts: تابع ثابت 11; توابع ثابت 2). The inverse compounds are editorial algebraic derivations from Iranian-attested **معکوس** (Discrete PDF pp50–51 and IUT PDF p15), not claims that those Iranian pages attest the exact additive/multiplicative compounds. A normalized full search of the supplied Iranian canon text found no exact compound matches. The Afghan textbook pages remain secondary comparison evidence only; they neither establish Iranian usage nor override it. The reproducible builder contains this same clarification.

### Proof theory

Source of this authored decision record: `records/evidence_proof_decisions.md`.

## Proof-theory revision decisions

This working decision record covers the fully reviewed units in book order 189 onward. Per-unit JSON is authoritative for exact excerpts, source IDs, changes, check outcomes and completion flags. It does not certify queued units.

### Mathematical decisions already applied

- G3i and mG3i remain single-conclusion where required by their definitions. Removing only the bottom axioms does not give minimal logic while unrestricted negation-left remains; the minimal variants restrict the relevant conclusion to empty. The N1/N2 claim about removing both absurdity rules is valid: negation elimination itself concludes only bottom.
- Constant substitution uses closed replacement terms, consistently with the chapter rule convention. Without this restriction a literal substitution can capture a variable; from P(c) one can infer forall x P(c) vacuously, but c:=x would turn this into the invalid P(x) to forall x P(x).
- Every proof transformation that adds a context or substitutes a term respects eigenconstant freshness. Regularization selects a highest **dirty** inference, not an arbitrary highest inference, and the number of dirty inferences strictly decreases; it need not decrease by exactly one.
- Cut-elimination proofs include the bottom-left axiom cases, synchronize the other premise at shared-context binary rules, and use the appropriate generalized induction hypotheses. Inversion can discard cuts; exact preservation of the cut-rank multiset was replaced by the justified no-increase bound. Required English errata EFL-225–227 are individually applied and audited.
- The intuitionistic cut fragment OLP-0660 is explicitly formulated in G3i. All four diagrams now satisfy the single-conclusion discipline and ordinary-cut context accounting.
- Midsequent proof: the prenex matrix is quantifier-free; zero quantifier inferences use the end-sequent; the changed universal branch is explicitly weakened; contraction/inversion do not increase the other orders. Herbrand's converse uses derived generalized identity instances, not non-atomic G3c axioms.
- Robinson's common-complete-theory preamble requires equality with the **entire common language**, not merely a sublanguage. Counterexample to the original: a complete empty-signature theory has consistent extensions by a fresh common P and by not P, whose union is inconsistent. The general no-opposing-common-consequences theorem remains correct.
- Beth proof retains valid input repairs: vocabulary inclusion with fresh constants, abstraction, and explicit combination of both implication directions before universal closure. Fresh constants are pairwise distinct. Ambient language is distinguished from the vocabulary actually occurring in the theory.
- Natural-deduction proof definitions and optional-discharge conventions include the classical absurdity rule. Grafting removes the replaced assumption from the open-assumption set and uses fresh bound discharge labels to avoid capturing inserted open assumptions; sequent contexts replace the old assumption instead of only adding the new context.

### Evidence and terminology decisions

- Every supplied record is dispositioned with its own filename and stable ID. In particular, the natural-deduction introduction's alleged A/B box error is retracted and was not propagated.
- N2 existential-caption records are read chronologically with their later reclassification. The chapter inherits the full N1 eigenvariable condition. The proposed matrix reminder is optional; the earlier source-error allegation is withdrawn. Existing faithful abbreviated caption is retained.
- Fixed TERMS choices apply, including sequent سکوئنت, sequence دنباله, proof برهان, discharge رفع, discharge label برچسب رفع, major/minor premise مقدمه‌ی عمده/مقدمه‌ی فرعی, admissible پذیرفتنی, invertibility وارون‌پذیری, and axiomatization اصل‌بندی.
- Rule invertibility is distinguished from inverse functions (معکوس). Proof regularity منظم‌بودن is distinguished from set-theoretic Regularity قاعده‌مندی.
- Authorized literal Persian titles replace ungrammatical residual title tokens. The explicit NOTATION exemptions outside this assignment remain untouched.
- Existing correct Persian mathematical deviations from the current English are retained and individually documented. New English records use `new_id`; `record_id` is reserved for supplied records.

### Verification

All completed records explicitly set sentence-comparison and evidence-review completion. Mathematical statements, displayed derivations, definitions, inline exercises and substantive inline proofs receive check events. False source claims additionally receive reasoned refutation events naming their refined statement IDs. Differential checker alerts are explained where justified source corrections or already-applied upstream changes prevent a literal delta match. Source excerpts remain internal; unchanged source copies are not deliverables.


### Completion of the full proof-theory assignment

All 59 assigned units, book rows189–247, now have complete sentence comparison and evidence-review records. Later corrections include the full normalization strategy (separate re-proof note), exact-context handling in the natural-deduction translations, finite/infinite proof-search closure and saturation, compatible typing contexts, capture-free substitution with local-context weakening, closed-term progress, and a complete reducibility-candidate proof of beta strong normalization. Full weak normalization remains separately proved by the earlier N2i theorem; beta-normality is never equated with absence of permutation cuts. The raw sum candidates quantify over every type annotation. Root independently reviewed both normalization repairs; neither review is described as formal verification.

All CHECK results have specific explanations, and the final scan found no rejected register forms. Three final Persian grammar repairs are reproducible in evidence_proof_style_finalize.py. The remaining assigned queue is book rows565–695, starting OLP-0491; rows696–722 belong to root.

### Modal and applied modal logic

Source of this authored decision record: `records/evidence_revision_decisions.md`.

## Evidence and modal-chapter revision decisions

These applied decisions are ready for the central OPEN_DECISIONS.md.

### Surviving title tokens

Several titles outside OLP-0029/0038 still contain plural
`\usetoken{P}{...}` followed by another Persian plural suffix. Options were
preserving the malformed title, deleting only its extra suffix, or literal
grammatical expansion. We chose literal expansion while preserving the two
explicit exemptions: OLP-0467, 0469 and 0473. This repairs term grammar under
step 2 rule 6 without changing keys, references or mathematical commands.

### Correct input repairs without protected-row entries

OLP-0468/0469 already correct several false English formula signs, modal
operands and countermodel steps absent from the protected table. Options were
reversion, undocumented retention, or documented retention. Correct mathematics
was retained and the additional English defects were recorded. The meaning
requirement cannot require reintroducing a demonstrable error.

### Modal-tableau completeness, OLP-0468

Closed branches need not be saturated. The English also incorrectly concludes
every branch is closed and invokes a finite-premise proposition for arbitrary
premises; the input Persian narrows the theorem and corollary to finite premises.
Options were preserving the narrower claim, retaining the proof gap, or restoring
the unrestricted valid claim with a necessary proof repair. We chose the last:
each branch is closed or complete; open branches are saturated; countably many
premises and rule applications are interleaved fairly. Finite branching ensures
that absence of a finite closed tableau leaves an open complete branch. The
formula-count change is explained in CHECKS.

### History parameters, OLP-0481

The English says Boolean clauses do not refer to a history, although temporal
subformulas can depend on history. Options were removing the parameter, keeping
the misleading claim, or carrying it unchanged to subformulas. We chose the last,
preserving the intended recursion without changing the truth-condition formulas.

### Finite group abbreviations, OLP-0484

The English defines group knowledge by an unrestricted conjunction in a language
of finite formulas. Options were infinitary syntax, a new primitive with separate
semantics, or a finite-group restriction on this abbreviation. We chose the
minimal finite-group restriction; the ambient agent set and common-knowledge
operator remain unrestricted.

### Negative introspection, OLP-0487

Knowing a fact while being unsure that one knows it only challenges positive
introspection. Options were retaining the false shared counterexample, removing
the negative principle, or supplying its appropriate case. We preserved both
principles and used the separate negative case: not knowing a fact without knowing
that one does not know it.

### Historical metadata and evidence mapping

One hundred sections concern historical tools, publication/run metadata, coverage
disclaimers or headings, without a unit correction. Each has an explicit global
disposition; no unit association or present certification is fabricated. Exact
paths, IDs and aliases map substantive records, including EFL-004's secondary
file mention in OLP-0484. Scratch dossiers contain source excerpts and are excluded
from deliverable ZIPs.

### Existing chapter hooks, OLP-0476/0482

English chapter wrappers incorrectly end with the part hook. The supplied Persian
chapter hook was retained and the source command defects logged, rather than
reintroducing a build-related inconsistency.

### Intuitionistic logic, set theory and methods

Source of this authored decision record: `records/evidence_continuation_decisions.md`.

## Continuation decisions: book-order rows 565–695

Owner: evidence_index. This note summarizes completed decisions; per-unit JSON remains the authoritative audit. It does not mark unreviewed units complete. Proof-theory rows189–247 and initial rows541–564 were separately completed.

### Intuitionistic logic, OLP-0491–0515 and OLP-0649

- Retain OLP-0493’s existing, correct elementary irrationality verification. SOL6-A195 classifies it as optional exposition, not an English error. Historical removal from a different language is not authority to delete the Persian paragraph. Root independently agreed.
- OLP-0499 distinguishes intuitionistic forcing from ordinary epistemic knowledge of a disjunction. The latter does not entail knowledge of a disjunct; a two-world counterexample is in the audit.
- The Lindenbaum construction handles frozen stages, the0to1 induction step, empty finite support, and fairness by permanently resolving indices at most a fixed target index. New eligible disjunctions can appear, so a global decreasing-count argument is invalid.
- The canonical model’s pair enumeration starts at0, matching its natural-number child labels. Persistence is proved by induction on extension length.
- Preserve the existing full negation truth-lemma case and the complete subformula-filtration repair. The latter implements EFL-144; equivalence-class world arguments are grouped inside optional macro arguments.
- Tableau interpretations preserve accessibility for every present comparable pair of prefixes, including cases with absent intermediate prefixes. Fresh witness children have no previously occurring descendant. Root independently reviewed this repair. Finite derivations use finite premise subsets and have fresh child labels; no such availability claim is made for arbitrary infinite initial prefix sets.

### Counterfactuals, OLP-0516–0528

- Strict-conditional laws and modal stability explicitly have S5 scope. Preserve the already-correct strict-conditional symbol in the negated non-entailment statement.
- Distinguish Stalnaker’s unique closest-world choice from Lewis’s general sphere semantics. Closest-world examples are scoped to existence of a least antecedent-admitting sphere; the general model need not have one.
- The sphere axioms allow an empty sphere. Thus the centre singleton is the smallest nonempty sphere. Preserve the input’s correct restriction of downward inheritance to smaller antecedent-admitting spheres.
- A descending chain alone does not establish absence of a least admitting sphere. Require its intersection to be the centre singleton while the antecedent is false there. Nestedness then proves the eventual-tail criterion; an explicit model is recorded in the audit.
- Preserve OLVIS-0526/0527 local layout groups and all their mathematical formulas, with both JSON and Markdown provenance dispositions. The negative satisfaction typo in English0527 is independently refuted; the existing positive Persian correction is retained.
- The last0527 exercise is answered by a necessity proof: any failure of transitivity with both premises true requires a consequent-admitting sphere strictly before every antecedent-admitting level. A reversal is impossible, even without a minimum assumption.

### Terminology and reproducibility

Current TERMS.tsv governs all decisions, including truth-functional=تابع‌ارزشی, transitive=متعدی, assignment=انتساب, restriction=تحدید, soundness=صحت and counterexample=مثال نقض. Countermodel remains پادمدل. The counterexample finalizer updates only owned completed units and preserves their mathematical audits. The ontic chapter term remains وجودشناختی with Latin at first use because the supplied canon inventory has no fixed alternative; this does not invent a philosophical distinction.

Scripts evidence_revision_09.py through evidence_revision_14.py implement these batches. Shared helpers and finalizers remain under output/records/scripts/. They contain decisions and reproducible edits, not unchanged source copies. Independent reviews mentioned above are mathematical rechecks, not formal verification or rendered-figure claims.

### OLP-0560–0569

Completed all ten units with full sentence/evidence checks. Recursion proofs explicitly collect unique limit approximations by Replacement and totalize the recursion term off the ordinals. The existing EFL-286, EFL-283 and EFL-285 mathematical repairs remain intact. Foundation and Regularity keep distinct canonical names. OLP-0563 separates definability from provable totality; its relative H_bethω countermodel and independent root review are recorded in evidence_hierarchy_reproof.md. OLP-0567 makes the consistency hypothesis explicit. OLP-0568’s LT strength claims were checked against Button’s primary paper §7. OLP-0569 retains the image-surjection correction and protected line break; all four knowhow provenance identities are separately reconciled, and its source cardinality defect has a direct amorphous-set counterexample in the audit. All CHECK results are explained, including the preserved nonrendered بگذارید comment in0560.

### OLP-0570–0579

Stage definability is distinguished from provable totality throughout the reflection discussion. The protected stage-potency repair in0573 remains valid; upward absoluteness of an internally coded stage is justified using transitivity and potency, without a downward boundary claim. Nonempty stages are required for relativized logical derivations. The unconditional finite-extension inconsistency theorem is kept distinct from the consistency-dependent statement that ZF is not finitely axiomatizable. Root independently reviewed those arguments. In ordinal arithmetic, all tagged-sum and finite-support definitions are retained; the zero-factor product limit uses ordinary union, and the zero-base exponential limit is a separate case. All source and ledger identities, including already-correct input formulas, are separately reconciled.

### OLP-0580–0589

The initial-cardinal comparison in0582 is expanded by comparing the inherited order type of an injection image with its target initial ordinal; it does not use Schröder–Bernstein, so the following re-proof stays acyclic. EFL-254’s correct input gloss is preserved, and the successor-closure citation is updated exactly. Hume’s principle uses central حملی/ناحملی terminology and distinguishes its abstraction objects from arbitrary concept instances.

The0587 exact function-space rank request is refuted by two domains of rankω+1 with the same codomain of rankω·2 but function-space ranksω·2 andω·2+1. Root independently checked the calculation. The exercise now asks for bounds and the failure of exact determination while retaining existence in Z−. The full argument is in evidence_cardinal_reproof.md. The0588 missing product sandwich and0589 finite-base sandwich are added under their existing ledger records; the theorems and all valid input repairs remain. All current CHECK flags are explained by those explicit mathematical additions.


### OLP-0529–0559

The set-theory introduction and Zermelo development preserve every existing paragraph and source correction. Comprehension, Separation/specification, Replacement and their schemata use the centrally recorded senses. Frege's extension/value-range is an object associated with a concept, not an instance of the concept. The single comment exception in0534 changes only the erroneous type index from n to n+1; all of its original wording is retained.

OLP-0543 constructs the least successor-closed subset omega first, proves transitivity and non-self-membership jointly by induction, and proves successor injectivity on omega rather than on an arbitrary inductive witness. Shifting omega and fixing its complement yields the required proper self-injection of the witness. The transported-membership relative countermodel to unrestricted successor injectivity and root's independent recheck are in evidence_infinity_reproof.md. The successor and ordinal-recursion developments distinguish a definable class term from a set-sized graph, use Replacement where needed, and retain all corrected input formulas.

### OLP-0590–0600

The aleph/beth and fixed-point arguments retain zero-stage exceptions and distinguish cofinality from an enumeration of every stage. For Hartogs and the well-ordering argument, the cardnless macro is preserved; its prose gloss explicitly means absence of an injection. The stopping guard is the persistent inclusion A subseteq range, not equality that would cease to hold after a sentinel enters the range. Only the initial segment ending at the first stopping stage is a bijection. The full existing English injectivity/trichotomy paragraph omitted from the Persian was restored and translated.

Both countable-choice proofs retain their separate uses of choice. An exact-range overstatement in the choice-set explanation is corrected by restricting to the union of the family. Banach–Tarski has its positive-radius, three-dimensional scope; the false assertion that every piece must be nonmeasurable is replaced by the necessary statement that the pieces cannot all be measurable for the specified invariant measure. The main measure example names the fixed measure and requires its measurable domain to be closed under the acting rotations. Merely requiring equal values for congruent sets already in the domain is insufficient. A finite four-element sigma-algebra counterexample is in the per-unit audit and evidence_choice_reproof.md.

OLP-0600 requires a free group on at least two generators. The one-generator group Z gives a direct finite-piece translation-bound counterexample. The countable fixed-point exclusion, choice of a rotation avoiding countably many orbit coincidences, and two-piece absorption argument are preserved and independently reconstructed. The rational-turn/doubling argument is checked as a bijection of the specified group halves, not an injection on the entire circle. All six supplied class-b errata receive separate dispositions.

### OLP-0601–0619 and OLP-0718: proof methods and induction

Every inference-pattern paragraph, all proposition/proof pairs, the inline exercises and the deliberately invalid examples were read against the current English. Existential witness discharge keeps all earlier hypotheses and removes dependence on a fresh witness name; it does not assert independence from every assumption. The invalid shared-witness proof remains as an exercise, with disjoint nonempty singleton sets as its explicit counterexample. OLP-0606 records both current upstream hunks individually, including the already-correct Persian assumption spelling.

OLP-0615 restores the valid one-die inspection paragraph as an additional example without replacing the correct zero-dice base. OLP-0718 preserves the corrected sum from zero through n and the corrected algebraic numerator; formula constructors have their appropriate arities, including the unary negation/quantifier cases. Formal properties now use خاصیت, following the supplied canon decision.

Strong induction is independently derived from ordinary induction by Q(k) = all earlier P(l). The empty restricted range at zero makes Q(0) vacuous. This is distinguished from a bound variable absent from its formula. The nice-term bracket bound and the supernice-term exercise are proved by constructor induction. OLP-0618 restricts the strict bracket-surplus lemma and its proof to nonempty proper prefixes: the empty prefix has zero of each bracket and is an explicit counterexample to the original strict claim. OLP-0619 proves unique readability using that corrected lemma together with bracket balance, then checks the subterm and depth recursions and both exercises. The intentionally ambiguous bracketless examples remain examples, not alleged source defects.

### Final ownership sweep

All214 owned units have complete sentence-comparison and evidence-review flags. The continuation queue rows565–695 is131/131 complete. The numbered scripts are followed by context-reviewed finalizers; old numbered scripts must not be rerun after finalization without reapplying those finalizers.

The exact-sense terminology pass updates formal property, the ZF infinity axiom, cofinal/cofinality, Fraenkel, and the remaining register cases. Ordinary feature keeps ویژگی; law of thought keeps اندیشه; chronological uses of در پی are preserved. Sixteen editorially translated optional citation locators in nine owned units are restored to their exact Latin input tokens. The full read-only citation and comment audits cover the manifest and retain every remaining difference for root integration.

The sentence-boundary sweep individually classified344 formula-ending candidates. It adds272 context-chosen predicates, and separately repairs a few word-order and biconditional clauses. Captions, notation declarations, mathematical list fragments and complete appositions remain unexpanded. Formula contents and structural token counts are unchanged by these prose edits. The only display difference in that sweep restores0576's two purely stylistic case predicates to their original wording; canonical term corrections and separately justified mathematical source repairs remain. OLP-0468 now treats the empty premise set with a one-world model before using the prefix-world construction. Its source defect and refined statement are independently recorded.

All existing per-unit check events and evidence provenance dispositions survive the finalizers, including the independently added physical inventory event for0610's nested proof. These mathematical checks are independent human-readable re-proofs, not a formal verification claim.

### Early-book and first-order decisions

#### A01 — OLP-0039

**Case:** Candidate footnote grouping differs from supplied EFL-323 branch.

**Decision:** Use the branch grouping: final explanatory sentence inside conditional footnote; valid three-argument boundary retained.

**Reason:** Both are grammatical layouts, but the supplied class-b correction branch gives the latest concrete source grouping.

#### A02 — OLP-0040

**Case:** Historical inactive-comment translations referenced by candidate audit are absent.

**Decision:** Preserve the supplied original inactive comment text under prompt rule6; retain only the individually documented index, codomain and infinite-tail source corrections. Withdraw the earlier translation-only RESTORED rows.

**Reason:** The existing source comments were already present. Their untranslated/hybrid wording does not qualify as missing content under rule6; rule11 concerns rendered prose. The referenced historical translation artifact was not supplied and is not invented.

#### A03 — OLP-0044

**Case:** Wrong two-root assertion is in an inactive source footnote.

**Decision:** Preserve comment status and translate it as attributed source wording with an explicit principal-root correction.

**Reason:** Follows supplied knowledge warning while leaving no untranslated prose and avoiding an active mathematical error.

#### A04 — OLP-0045

**Case:** Conflicting earlier classifications of superscript0^R in nonnegative-cut multiplication.

**Decision:** Retain exact current-English0^R and reject optional harmonization to0_Real as a mandatory mathematical fix.

**Reason:** The intended zero cut is unambiguous, and the reporting ledger explicitly distinguishes this harmless notation variation from the true rational/real zero type error in0048; the user requires unchanged formulas absent genuine defects.

#### A05 — OLP-0048

**Case:** Conflicting prior directions for completeness statement and S typing.

**Decision:** Retain S as sequence representatives, explicitly interpret all bounds via their equivalence classes, and change only q_Real<r to q_Real<[r].

**Reason:** Later adjudication correctly warns that changing S alone breaks subsequent h∈S/[h] formulas and that no false completeness theorem has been demonstrated. This uniform local convention preserves the proof and exact quantified formulas; it separates the exact type mismatch from optional broad exposition.

#### A06 — OLP-0051

**Case:** Dedekind-infinite set can be turned into an algebra may imply preservation of its whole carrier.

**Decision:** Translate as از هر مجموعه‌ی نامتناهیِ ددکیندی می‌توان یک جبر ددکیند ساخت.

**Reason:** The following theorem is existential and its proof takes the orbit closure subset. This wording faithfully expresses that construction without imposing an unproved claim about retaining the whole carrier. Keep earlier record as ambiguity, not an extra mathematical erratum.

#### A07 — OLP-0068

**Case:** Axiomatic provability parenthetical identifies Gamma with the set of premises actually used.

**Decision:** Require each used premise to belong to Gamma.

**Reason:** This matches preceding clause2 and finite-proof consequence for arbitrary premise sets, including infinite Gamma; literal equality would incorrectly prohibit them.

#### A08 — OLP-0078

**Case:** Earlier finding describes Gamma/Gamma0 as a provisional finite-witness clarification, possibly implicit source convention.

**Decision:** Use explicit finite Gamma0 subset Gamma in both directions and classify the source gap as proof notation/domain precision, not a false theorem or new mathematical result.

**Reason:** The current preceding0077 convention explicitly applies only to finite sets, while this proposition permits arbitrary sets. Explicit witnesses make that scope exact.

#### A09 — OLP-0089

**Case:** The third example says deriving arbitrary A or not-A without assumptions cannot be done; special instances can of course be theorems.

**Decision:** Make در حالت کلی explicit and read this as failure of a uniform proof strategy for a schematic A.

**Reason:** This is the intended generic proof-search claim in context, not a claim that every instance is unprovable. No source theorem refutation or new erratum claimed for this scope clarification.

#### A10 — OLP-0116

**Case:** The identity example says arbitrary schematic D cannot be derived alone, although theorem instances exist.

**Decision:** Make در حالت کلی explicit, as in0089.

**Reason:** The passage rejects a uniform derivation strategy; it does not assert that every instance of D is unprovable. No extra source mathematical error is claimed for this contextual clarification.

#### A11 — OLP-0113; OLP-0118; OLP-0115

**Case:** FOL QR freshness is relative to the whole premise set, which may mention every original-language constant; naive reuse of a derivation under added assumptions is invalid.

**Decision:** Allow finitely many fresh auxiliary constants in a language expansion while premises/endpoints stay in the original language. Prove monotonicity by induction, renaming only a copied QR premise subderivation; use that construction before transitivity concatenation. Add a absent from A(x) to QR at0115.

**Reason:** This compatible precision retains the source whole-context QR condition and handles infinite premise sets. Uniform global renaming of all ordinary occurrences can change the endpoint, so only the necessary copied prefix is renamed, with duplication when needed. Approved by root after direct source/rule inspection.

#### A12 — OLP-0040,0042,0044,0045,0046,0047,0048,0058,0079,0085,0093,0107,0119

**Case:** Preservation of existing source comments

**Decision:** Restored translation/style-only comment edits in the affected early-book units. Retained individually documented corrections:0040 index/codomain/infinite tail,0044 EFL-292,0047 duplicated algebraic term,0085 comment grammar.

**Reason:** Explicit prompt rule6 preserves comments; rule11 does not require translating inactive source comments.

#### A13 — OLP-0135

**Case:** Rejected earlier missing-negation allegation SRC-OLP0135-MISSING-NEGATION

**Decision:** Keep both \eq/[c][t] inequalities; reject the proposed extra \lnot in both KNOWHOW witnesses. Restrict the terms to closed terms and preserve the original-language reduct separately.

**Reason:** Primary attached-source confirmation read during0152: sources/en-2e19d095/content/first-order-logic/syntax-and-semantics/terms-formulas.tex, equality-notation paragraph (lines107–109), explicitly states that \lnot\Atom{\eq}{t_1,t_2} is abbreviated \eq/[t_1][t_2]. Thus the supplied current source itself establishes the negation macro; the previously opened external configuration PDF is corroboration. Opened primary OLP configuration documentation,2026-03-27 aee165c,PDFp3, https://builds.openlogicproject.org/open-logic-config.pdf, explicitly states that \eq/ gives negated equality. The supplied Robinson Q2/numeral-distinctness examples agree. Adding another negation would express equality instead of the needed inequality.

#### A14 — OLP-0146

**Case:** Assignment-free satisfaction and term-value dependence in an introductory substitution claim

**Decision:** Fix the structure and assignment, add [s] to the open-formula satisfaction notation, and state dependence on the substituted term through its semantic value. Keep the later free-for convention rather than invent a second missing-hypothesis finding.

**Reason:** Arbitrary A(t) may be open. With A(x)=P(x)∧Q(y), same c-value and changed y-assignment can change truth. Formal0158 already assumes an admissible term in the A(t) shorthand; root informed.

#### A15 — OLP-0147

**Case:** Preorders may be empty, but first-order domains are nonempty

**Decision:** Leave the general preorder definition intact; require a nonempty underlying set when constructing its model, and qualify the exact-model correspondence and all-preorder consequences accordingly.

**Reason:** The empty relation on∅ is reflexive and transitive under0016, but cannot be a structure under0143. Γ entails existence of a reflexive point under nonempty semantics.

#### A16 — OLP-0147,OLP-0148

**Case:** Cardinality claims in the introductory chapter

**Decision:** State the existing identity/countable-language conventions explicitly. Do not allege a new source error just because those global conventions were not repeated at each claim.

**Reason:** Read current0151: identity is part of the logical vocabulary, and each symbol class is indexed countably. This supports the intended finite-cardinality and Löwenheim–Skolem discussion.

#### A17 — OLP-0152

**Case:** Defined truth and falsity using a fixed possibly open atomic formula

**Decision:** Preserve the source abbreviations. Their syntactic free variables are those of the expanded formula; assignment-independent truth or falsity does not assert syntactic closure. Revisit only if a later theorem wrongly treats these derived abbreviations as closed primitive constants.

**Reason:** A fixed open A can give an assignment-independent tautology A∨¬A while its variable occurrences remain free. No conflicting theorem has been found here. Root explicitly agreed this reading.

#### A18 — OLP-0154

**Case:** Optional explicit empty false branch versus actual macro defect

**Decision:** Preserve the two explicit iftag arguments and following blank line. Reject the optional extra {} rewrite under prompt rule6.

**Reason:** OLSYN-007-EXPLICIT-FALSE-BRANCH says the blank line supplies a valid paragraph token as argument3 and reports no consumed table/build failure. Primary macro inspection agrees; root accepted the distinction from0151 malformed nesting.

#### A19 — OLP-0154,OLP-0155

**Case:** Case definition versus recursive definition

**Decision:** Call the main-operator function definition حالت‌به‌حالت; preserve recursive for proper-subformula function, whose cases use values on smaller formulas.

**Reason:** 0155 explicitly states the distinction, and0154 invokes no smaller-input main-operator values. Mathematical function and uniqueness claims remain unchanged.

#### A20 — OLP-0164

**Case:** Auxiliary constants in assignment-free semantics

**Decision:** Allow language expansions with fresh constants as needed; M[a/c] extends M when c is new. Use distinct closing constants.

**Reason:** Original languages can have finitely many/no constants. Root agreed this is the same auxiliary-name convention as D020, not a restriction to languages already containing infinitely many names.

#### A21 — OLP-0164

**Case:** Unary Skolem exercise dependency

**Decision:** Require unary f absent from A and FV(A) contained in{x,y}. State equivalence of existence of the two structures.

**Reason:** The displayed dependency is ∀x∃y, so a unary choice function depends only on x. Additional free parameters would need additional arguments and would make the sentence-only satisfaction notation inapplicable. Root agreed.

#### A22 — OLP-0165

**Case:** Contradictory historical capture-condition reports

**Decision:** Accept BN-SRC-102-CONTEXT retraction and reject the later closeout’s missing-capture-error claim. Add no source erratum or redundant book hypothesis.

**Reason:** 0158 expressly defines formula Subst only when the term is free for the variable. The purported captureful counterexample is outside that domain.

#### A23 — OLP-0165

**Case:** Domain versus cardinality in extensionality

**Decision:** Replace domain size with the domain itself; the formal proposition’s same-domain condition remains unchanged.

**Reason:** Same cardinality and the same unary P=N can hold on N and N∪{a}, while ∀xP(x) changes truth.

#### A24 — OLP-0152,OLP-0166

**Case:** Closed truth/falsity required by sentence-only semantics

**Decision:** Preserve0152 general expanded-free-variable convention. In0166 use empty premises in the validity proof and explicitly choose closed local truth/falsity abbreviations by universal closure and negation.

**Reason:** 0166 is the first reviewed dependency treating these symbols as sentences. Universal closure of A∨¬A is closed and valid with or without identity, even on empty domains; its negation is the required closed contradiction. Root approved this local scope.

#### A25 — OLP-0172

**Case:** Comprehension/separation schema parameters and freshness

**Decision:** Choose output y and bound-set z fresh for the defining formula and universally close any remaining free parameters outside each displayed matrix.

**Reason:** A(x) notation in this edition does not prohibit other free variables. Without freshness A(x)=x∉y makes separation impossible for nonempty z; without closure the displayed item need not be a sentence. The mathematical matrices and all existing comments are preserved.

#### A26 — OLP-0173

**Case:** Class-c schematic cardinality boundary cases

**Decision:** State in prose that absent indices are omitted, the empty conjunction is a closed tautology and the empty disjunction a closed contradiction; keep the source schematic displays.

**Reason:** The attached errata list labels n=0,1 a schematic-display matter, not a class-b false theorem. The explicit convention makes the later ≥1 instance meaningful without changing the formulas. Separately restore the input’s accidentally omitted outer parenthesis, which is present in English.

#### A27 — OLP-0076

**Case:** Free-variable scope of quantified exercise schemata

**Decision:** Only in the listed exercises, free variables are restricted to the displayed arguments; an unadorned schematic matrix is closed.

**Reason:** The0070 chapter definition already restricts all sequent sides to sentences. The local wording makes that inherited restriction explicit without changing0158 generally. Open-parameter counterexamples are outside the stated chapter domain; the provisional source-error ID was therefore withdrawn.

#### A28 — OLP-0076,OLP-0082

**Case:** Withdraw provisional exercise source errors after checking inherited typing

**Decision:** Retain explicit local sentence-scope reminders; withdraw REV-A-0076-EXERCISE-SCOPE and REV-A-0082-EXERCISE-SCOPE and reclassify their events as targeted scope checks.

**Reason:** Direct reading of0070 shows finite sequences of sentences are required throughout the chapter. The proposed counterexamples use open formulas and do not refute the source within that domain.

#### A29 — OLP-0115

**Case:** Essential matrix freshness for both QR rules

**Decision:** Require the eigenconstant a to occur in neither Γ, B nor A(x), in both rules. Preserve whole-Γ freshness and allow fresh auxiliary names as already stated in0113.

**Reason:** The source omits matrix freshness; both rules then have explicit valid-premise/false-conclusion counterexamples recorded in CHECK_EVENTS. Substitution admissibility does not exclude constants already in the matrix. Root approved this correction during the0113–0124 dependency review.

#### A30 — OLP-0117

**Case:** Local scope for axiomatic conjunction-generalization example

**Decision:** Restrict each schematic matrix’s free variables to its shown argument and choose a fresh auxiliary constant, only in this example.

**Reason:** 0113 explicitly permits formulas, so sentence-only typing cannot supply the missing condition. A free x parameter in B(y) would be captured by the final forall x, invalidating the claimed QR instance.

#### A31 — OLP-0123

**Case:** Truth abbreviation in strong generalization proof

**Decision:** If truth is an abbreviation, choose a c-free tautology locally in this proof.

**Reason:** The QR antecedent must omit c.0152 permits fixed atomic matrices with constants; local c-free choice supplies the needed property without altering the general expanded-free-variable convention.

### Additional per-unit scope decisions

**OLP-0005:** English element/member synonyms share the single Persian glossary rendering عضو; definition translated once without two artificial competing equivalents. English class-c perfect-domain/extensionality entries do not require undoing protected Persian precision.

**OLP-0009:** Current source permits arbitrary alphabets, so raw word encodings can collide across lengths. Candidate explicit note provides valid mathematics while retaining formula as shorthand; French class-c assessment assumes a narrower intended symbol domain.

**OLP-0273**

- **case:** Effective derivation-system scope

- **decision:** State explicitly that derivations can be effectively enumerated, as required by the proof-search argument; treat as clarification of the intended formal-system convention, not an additional independently refuted English theorem.

<!-- END CONSOLIDATED REVIEWER DECISIONS -->
