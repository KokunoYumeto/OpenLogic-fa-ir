# متن منطق باز به فارسی

این مخزن ترجمهٔ فارسی [Open Logic Text](https://openlogicproject.org/) است، کتاب درسی آزاد و بخش‌بخشِ منطق برای دانشجویانی که یک درس مقدماتی منطق صوری را گذرانده‌اند. موضوع‌ها: مجموعه‌ها، رابطه‌ها و تابع‌ها؛ منطق گزاره‌ای و منطق مرتبهٔ اول؛ نظریهٔ مدل؛ محاسبه‌پذیری؛ ماشین‌های تورینگ؛ ناتمامیت؛ منطق مرتبهٔ دوم؛ حساب لامبدا؛ منطق‌های چندارزشی، موجهات و شهودگرایانه و شرطی‌های خلاف واقع؛ نظریهٔ برهان؛ نظریهٔ مجموعه‌ها؛ روش‌های اثبات؛ تاریخ منطق.

**[دریافت متن کامل (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/open-logic-complete-fa.pdf)**

**کتاب درسی:** _[مجموعه‌ها، منطق، محاسبه](textbooks/sets-logic-computation)_، ترجمهٔ کتاب _Sets, Logic, Computation_ اثر ریچارد زک: [نسخهٔ نمایشگر (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/slc-screen-fa.pdf)، [نسخهٔ چاپی (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/slc-print-fa.pdf)، [جلد (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/slc-print-cover-fa.pdf).

## ساخت

این مخزن ساختار ترجمه‌های OpenLogic را دنبال می‌کند ([LOCALIZATION.md](https://github.com/OpenLogicProject/OpenLogic/blob/master/locale/LOCALIZATION.md)): آن را به نام `locale/fa` درون مخزن OpenLogic بگیرید. به یک توزیع تازهٔ TeX با LuaLaTeX و latexmk نیاز است. پروندهٔ `latexmkrc` موتور LuaLaTeX را برمی‌گزیند و `-fa` را به نام PDFها می‌افزاید. قلم فارسی در `fonts/` است و قلم‌ها و تنظیمات راست‌به‌چپ در `open-logic-rtl.tex`.

```sh
git clone https://github.com/OpenLogicProject/OpenLogic
cd OpenLogic/assets
git clone https://github.com/OpenLogicProject/photos
git clone https://github.com/OpenLogicProject/portraits
cd ../locale
git clone https://github.com/KokunoYumeto/OpenLogic-fa-ir fa
cd fa
latexmk open-logic-complete
cd content/first-order-logic/completeness
latexmk -r ../../../latexmkrc completeness
```

دو سطر آخر یک فصل را می‌سازند. هر بخش یا قسمت را نیز می‌توان به همین شکل ساخت.

*In English:* this repository has the layout of an OpenLogic localization. Clone it as `locale/fa` of an OpenLogic checkout and run `latexmk` (LuaLaTeX) as above, on the complete text or on any section, chapter or part. It compiles with the version of OpenLogic that uses `cleveref` and with the one that uses `zref-clever`. Corrections are welcome as pull requests to the files in `content/`, or as remarks on a term (“X should be translated as Y”) in an issue. This text still contains corrections of ours that the English text does not have yet (pull requests 470 to 484 and others). They are being taken out; [list](https://github.com/KokunoYumeto/OpenLogic-fa-ir/blob/archive/edition-2026-12/PROPOSED_CORRECTIONS_CARRIED.tsv).

## اصلاح‌ها

اصلاح‌های متن را به صورت *pull request* برای پرونده‌های `content/` بفرستید. اگر به نظرتان اصطلاحی باید جور دیگری ترجمه شود، یک *issue* باز کنید: «X باید Y ترجمه شود». اصطلاحات در [TERMS.tsv](TERMS.tsv) آمده‌اند. در متن فارسی اصطلاحات مستقیم نوشته شده‌اند، نه با فرمان‌های `!!{…}`.

این ترجمه هنوز اصلاح‌هایی را در بر دارد که ما برای متن انگلیسی پیشنهاد کرده‌ایم و هنوز در آن نیامده‌اند (*pull request*های ۴۷۰ تا ۴۸۴ و موارد دیگر). این اصلاح‌ها در حال بیرون آمدن از متن‌اند؛ [فهرست آن‌ها](https://github.com/KokunoYumeto/OpenLogic-fa-ir/blob/archive/edition-2026-12/PROPOSED_CORRECTIONS_CARRIED.tsv) در شاخهٔ بایگانی است.

## سپاس و مجوز

متن اصلی اثر [Open Logic Project](https://openlogicproject.org/) و همکاران آن است. منبع هر بخش در پرونده‌های `content/` آمده است.

ترجمه، بازبینی و حروف‌چینی کار هوش مصنوعی است (مجموعهٔ KokunoYumeto) و هیچ انسانی آن را بازبینی نکرده است. نسخه‌های پیشین را GPT-5.6 Sol و GPT-6 Astra در OpenAI Codex (reasoning effort ultra) ترجمه، تصحیح و حروف‌چینی کردند و GPT-6 Sol در OpenAI Codex (reasoning effort ultra) در بازبینی‌های بعدی کار کرد. Claude Opus 5.5 (Anthropic, effort max) تغییرهای املایی اکتبر ۲۰۲۶ را اعمال کرد و ویرایش نوامبر را ساخت و وارسی کرد. GPT-6 Astra (ChatGPT Pro mode) هر ۷۲۲ بخش را با متن انگلیسی نوامبر ۲۰۲۶ سنجید و بازبینی کرد. Gemini 4 Neon (Google, effort extra high) به‌روزرسانی به متن انگلیسی دسامبر ۲۰۲۶ را آماده کرد. ساختار کنونی: Claude Opus 5.5 (Anthropic, effort max). نسخه‌های پیشین با یادداشت‌ها و پرونده‌هایشان در شاخهٔ [archive/edition-2026-12](https://github.com/KokunoYumeto/OpenLogic-fa-ir/tree/archive/edition-2026-12) و در [انتشارها](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases) هستند. در ۲۱ دسامبر ۲۰۲۶، Gemini 4 Neon (Google, effort extra high) ترجمه را با متن انگلیسی (بازبینی `0c87d6b9`) سنجید و اصلاح‌هایی را که ما برای متن انگلیسی پیشنهاد کرده بودیم از ترجمه بیرون آورد، تا ترجمه دوباره از متن انگلیسی پیروی کند؛ Claude Opus 5.5 (Anthropic, effort max) آن را وارسی و ادغام کرد. پیش‌گفتار، خلاصه‌های فصل‌ها و واژه‌نامهٔ کتاب درسی را Gemini 4 Neon (Google, effort extra high) ترجمه کرد.

این متن با [مجوز کریتیو کامنز ـ ارجاع ۴٫۰ بین‌المللی](https://creativecommons.org/licenses/by/4.0/deed.fa) منتشر می‌شود. [عکس‌ها](https://github.com/OpenLogicProject/photos) شرایط خود را دارند که در بخش اعتبار عکس‌ها در پایان کتاب آمده است. قلم Scheherazade با SIL Open Font License منتشر شده است (`fonts/OFL.txt`).

[ترجمه‌های دیگر](https://kokunoyumeto.github.io/OpenLogic-translations/)
