# Open Logic — فارسی

## ساخت و اصلاح

این ویرایش فارسی با هوش مصنوعی از متن انگلیسی اصلی پروژه‌ی منطق باز (Open Logic Project) در کمیت `a699128f` ترجمه شده است (ادعای بازبینی مستقل انسانی یا بازبینی گویشور بومی نمی‌شود). این ویرایش شامل 434 اصلاح پیشنهادی برای متن انگلیسی است که هنوز در انتظار بازبینی بالادستی هستند و در `PROPOSED_CORRECTIONS_CARRIED.tsv` فهرست شده‌اند.

این مخزن را در locale/fa داخل OpenLogic کلون کنید. فرمان‌های زیر متن کامل، نسخهٔ اشکال‌زدایی و یک فصل را می‌سازند. برای اصلاح پرونده‌های content/ درخواست ادغام بفرستید. واژه‌نامه در TERMS.tsv است؛ می‌توانید مسئله‌ای با عنوان «اصطلاح X باید Y ترجمه شود» باز کنید.

```sh
latexmk open-logic-complete
latexmk open-logic-debug
cd content/sets-functions-relations/sets
latexmk -lualatex sets
latexmk -lualatex basics
```


# Open Logic — Persian

Clone upstream OpenLogic, then clone this repository as `OpenLogic/locale/fa`. Start the following commands in `locale/fa`. The root `latexmkrc` selects lualatex; a command started in a content subdirectory names its engine explicitly. Install TeX Live with the packages and fonts in BUILD.md.

```sh
latexmk open-logic-complete
latexmk open-logic-debug
cd content/sets-functions-relations/sets
latexmk -lualatex sets
latexmk -lualatex basics
```

Use the corresponding filename for any part, chapter, or standalone section. The files in `include/` are templates loaded by content files.

Send a pull request changing a file under `content/`. For a terminology correction, consult `TERMS.tsv`, identify the token and its `set_in` location, and open an issue saying “term X should be translated as Y”. `STATUS.tsv` records the source revision and hashes. This release is synchronized to the accepted upstream English baseline `a699128f` (`722/722` units). This edition carries 434 proposed corrections to the English text that are still pending upstream review, listed in `PROPOSED_CORRECTIONS_CARRIED.tsv`.

The original credits and licenses remain in this repository. This Persian edition is AI-translated by GPT-5.6 Sol, GPT-6 Sol, and GPT-6 Astra (OpenAI Codex), at reasoning effort ultra; November 2026 sentence-level revision, layout migration, and documentation by GPT-6 Astra (ChatGPT Pro mode) and Claude Opus 5.5 (Anthropic) at effort max; a699128f synchronization, LuaLaTeX RTL typography fixes, and release packaging by Gemini 4 Neon (Google) at extra high effort; coordination and review by Claude Opus 5.5 (Anthropic) at effort max. No independent human or native-speaker review is claimed.

## Provenance and earlier instructions

The supplied release instructions and credits are preserved byte for byte:

- [README.md](edition/README.original.md)

The commands above use the current common layout. Historical release and packaging commands remain in those linked originals.

[Contribution guide](CONTRIBUTING.md) · [Terminology](TERMS.tsv) · [Source status](STATUS.tsv) · [Exact migration record](README_MIGRATION.json)

[Published editions](EDITIONS.tsv)

[CITATION.cff](CITATION.cff) · [LICENSE.md](LICENSE.md)

[Earlier migrated README, preserved exactly](edition/README.before-instruction-migration.md)

New documentation: CC BY 4.0.


## پرونده‌های خروجی / Output filenames (26.12)

- `open-logic-complete-fa.pdf`
- `open-logic-debug-fa.pdf`

The source filenames stay unchanged. `latexmk` writes `<source>-fa.pdf`, including commands run in `content/`. The matching auxiliary files use the same suffix. Each driver supplies its original basename as `\oljobname`, so the complete-text tags are loaded.

<!-- olp-release:begin -->
## انتشار کنونی / Current release: [`fa-ir-olp-0722-a699128f-20261211`](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/tag/fa-ir-olp-0722-a699128f-20261211)

- `01-open-logic-fa-complete-a699128f.pdf` — متن کامل فارسی / complete text, Persian (`latexmk open-logic-complete` → `open-logic-complete-fa.pdf`)
- `02-open-logic-fa-repository-a699128f.zip` — مخزن کامل این انتشار / this release's complete repository
- `SHA256SUMS.txt` — SHA-256

پرونده‌های انتشار پیشین [`fa-ir-olp-0722-complete-r11-20261001`](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/tag/fa-ir-olp-0722-complete-r11-20261001) — از جمله خوانشگرهای EPUB و HTML — در همان انتشار در دسترس می‌مانند. The files of the earlier release [`fa-ir-olp-0722-complete-r11-20261001`](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/tag/fa-ir-olp-0722-complete-r11-20261001), including its EPUB and HTML readers, remain available in that release.
<!-- olp-release:end -->
