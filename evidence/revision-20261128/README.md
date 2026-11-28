**Model: GPT-6 Astra Pro. Reasoning effort: not exposed by this session.**

# Iranian Persian Open Logic Text — Completed revision

Work began 28 November 2026 at 04:55:59 Europe/Berlin. This snapshot was prepared at 2026-11-28T08:51:28.629390+01:00.

Target: all 722 manifest units, compared against supplied English commit `2e19d095` of 24 November 2026, with the supplied source errata, earlier findings, protected corrections, candidate revisions and staged corrections.

This snapshot contains 722 units with explicit sentence/evidence review records. The final coverage validator reports complete coverage.

## Table counts

| Table | Data rows |
|---|---:|
| `CANDIDATES_REVIEW.tsv` | 44 |
| `CHANGES.tsv` | 9008 |
| `CHECKS.tsv` | 722 |
| `CHECK_EVENTS.tsv` | 6123 |
| `ENGLISH_ERRATA_NEW.tsv` | 837 |
| `ERRATA_APPLIED.tsv` | 232 |
| `KNOWHOW_APPLIED.tsv` | 799 |
| `MEANING_ERRORS.tsv` | 362 |
| `PROTECTED.tsv` | 128 |
| `RESTORED.tsv` | 18 |
| `STAGED.tsv` | 133 |
| `TERMS.tsv` | 676 |
| `UNIT_STATUS.tsv` | 722 |
| `UPSTREAM_CARRIED.tsv` | 99 |
| `records/CHECK_FAULT_INVENTORY.tsv` | 270 |
| `records/EXTERNAL_SOURCES.tsv` | 17 |
| `records/FINAL_CHECKER_RUN.tsv` | 722 |
| `records/FORMAL_STATEMENT_INVENTORY.tsv` | 2449 |
| `records/MATH_DELTA_AUDIT.tsv` | 1292 |
| `records/ROOT_TERM_SWEEP_CANDIDATES.tsv` | 106 |
| `records/ROOT_TERM_SWEEP_DISPOSITIONS.tsv` | 106 |
| `records/UNCHANGED_REVIEWED_UNITS.tsv` | 54 |
| `records/checkpoint_persistence.tsv` | 5 |
| `records/evidence_global_dispositions.tsv` | 100 |
| `records/mechanical_dispositions.tsv` | 12 |
| `records/revised_file_hashes.tsv` | 722 |

UNIT_STATUS includes all 722 manifest rows. All are marked revised and checked. Other ledgers contain actual recorded review actions. Multiple evidence witnesses and multiple check events can refer to one unit or statement. See `records/coverage_validation.json` for identity-based coverage and `records/aggregation_status.json` for the aggregate record counts.

## Contents and verification

The revised units are complete UTF-8 files under `fa_revised/content/`. The root TSVs contain change, meaning, upstream, restoration, errata, prior-finding, protected-correction, candidate and staged-row dispositions. `CHECK_EVENTS.tsv` distinguishes translation checks, independent arguments, computations, background facts and refuted source statements. `CHECKS.tsv` holds the supplied checker output and explanations for remaining reports.

The recipient builds the edition. This run does not claim a successful full LaTeX build. Formula/structure checks, static scans and recorded mathematical review are distinct forms of evidence. The exact reasoning-effort setting is unavailable and has not been guessed.

## Attribution

Original Open Logic Text: Richard Zach and contributors, Open Logic Project, CC BY 4.0, https://openlogicproject.org/ . This revision derives from the supplied Persian edition and English snapshots. External source citations, addresses, hashes and used pages/sections are in `records/EXTERNAL_SOURCES.tsv`; source copies and extractions are excluded.

Required complete unit components that needed no textual edit after full review are retained under decision D002. No unused attached source files or earlier ZIPs are included. Reviewer decisions and workflow history are in `OPEN_DECISIONS.md` and `records/HOW_THE_RUN_WORKED.md`.

## Final verification details

The supplied checker was freshly run on all 722 final files: 484 OK and 238 CHECK with recorded explanations. No checker exception, stale captured output or missing/extra unit path remained. The exact source hashes in `records/FINAL_CHECKER_RUN.tsv` are checked again before this archive is written.

Identity-based evidence validation matches all 226 class-b erratum IDs plus the separate supplied erratum (230 unit associations), all 128 protected rows, all 133 physical staged rows, all 44 candidates, all 71 changed-English units and all 787 required prior-finding/unit associations. Additional associated evidence is retained with its provenance; it is not counted as a missing requirement or as an independent discovery.

All 2,449 physical required formal environments have check events. All 719 refutation events have explicit links to checked refined statements. Some link events register an already completed check; their descriptions explicitly avoid claiming another independent re-proof.

The supplied checker abbreviates its printed formula list. `records/MATH_DELTA_AUDIT.tsv` retains all 1292 normalized formula strings whose deltas differ, with counts in both English snapshots, the Persian input and the revised file. `records/CHECK_FAULT_INVENTORY.tsv` exposes every reported category and its recorded explanation.

`CHANGES.tsv` counts textual diff hunks, not sentences. `ENGLISH_ERRATA_NEW.tsv` counts supplementary source-issue audit rows, including unlisted defects already repaired in the input and earlier findings confirmed in this run; its row count is not a claim of that many independent new mathematical discoveries. `TERMS.tsv` counts literal occurrences in the original Persian corpus; overlapping compounds and grammatical inflections are identified in its notes.

All 191 citation-command tokens and their optional locators match the supplied Persian input exactly. The 10 differences from current English were already present in the input and are listed in the citation audit. Comment differences are confined to documented source-correction or restored-machinery exceptions. Conditional-table and row-break false positives from the static scan are separately explained.

The 41 units flagged as written in the GPT-6 Sol interval are included in the same completed manifest and were checked with their linked re-audit evidence. Chronological scripts and notes are retained for provenance; the final unit files and current ledgers are authoritative. Do not replay every historical script in filename order.
