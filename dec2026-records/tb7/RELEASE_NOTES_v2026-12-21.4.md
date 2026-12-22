متن کامل و هفت کتاب درسی به فارسی، ساخته‌شده از بازبینی [`38585e2`](https://github.com/KokunoYumeto/OpenLogic-fa-ir/tree/38585e2eede7f461f8a725266bb24d5004167abb) با ساختار ترجمه‌های OpenLogic (`LOCALIZATION.md`، بازبینی متن انگلیسی `0c87d6b9`).

- *مجموعه‌ها، منطق، محاسبه* (ترجمه‌ی *Sets, Logic, Computation* اثر ریچارد زک): `slc-screen-fa.pdf` (نمایشگر)، `slc-print-fa.pdf` و `slc-print-cover-fa.pdf` (چاپ)
- *ناتمامیت و محاسبه‌پذیری* (ترجمه‌ی *Incompleteness and Computability* اثر ریچارد زک): `ic-screen-fa.pdf`، `ic-print-fa.pdf` و `ic-print-cover-fa.pdf`
- *جعبه‌ها و لوزی‌ها* (ترجمه‌ی *Boxes and Diamonds* اثر ریچارد زک): `bd-screen-fa.pdf`، `bd-print-fa.pdf` و `bd-print-cover-fa.pdf`
- *نظریه‌ی مجموعه‌ها* (ترجمه‌ی *Set Theory: An Open Introduction* اثر تیم باتن): `settheory-screen-fa.pdf`، `settheory-print-fa.pdf` و `settheory-print-cover-fa.pdf`
- *منطق میانی* (ترجمه‌ی *Intermediate Logic* اثر مایکل هالت و ریچارد زک): `il-screen-fa.pdf`، `il-print-fa.pdf` و `il-print-cover-fa.pdf`
- *چه می‌شود اگر؟* (ترجمه‌ی *What If?* اثر آدری یاپ و ریچارد زک): `wi-screen-fa.pdf`، `wi-print-fa.pdf` و `wi-print-cover-fa.pdf`
- *سکوئنت‌ها، برهان‌ها، نوع‌ها* (ترجمه‌ی *Sequents, Proofs, Types* از Open Logic Project): `spt-screen-fa.pdf`، `spt-print-fa.pdf` و `spt-print-cover-fa.pdf`
- متن کامل: `open-logic-complete-fa.pdf`

تغییرها نسبت به `v2026-12-21.3`:

- تنظیم حاشیه‌ها به `open-logic-config.sty` افزوده شد تا سطرهایی که در شش کتاب درسی دیگر و متن کامل از حاشیه بیرون می‌زدند (فرمول‌های نمایشی، جدول‌ها، اشتقاق‌ها، تابلوها، درخت‌های برهان و نشانی‌های وب بیش از حد عریض) تا عرض متن کوچک شوند، همان‌گونه که در *مجموعه‌ها، منطق، محاسبه* انجام می‌شد؛ جدول‌های بلندتر از صفحه کوچک می‌شوند تا در صفحه جا بگیرند، معادله‌های شماره‌دار بیش از حد عریض با اندازه‌ی کوچک‌تر چیده می‌شوند، و فهرست‌های پس از عنوان‌های بلند از سطر بعدی آغاز می‌شوند.
- قاعده‌های جلوگیری از هم‌پوشانی تصویر زندگینامه‌ها، جلوگیری از تنها ماندن عنوان‌ها در پایین صفحه، و اصلاح نشانک‌های PDF به `open-logic-config.sty` افزوده شدند تا هر شش کتاب درسیِ تولیدشده را نیز در بر بگیرند.
- برچسب پیکان حالت آغازین در نمودارهای ماشین تورینگ فارسی شد (`آغاز` به‌جای `start`)، تنظیم‌های `rangetopair=false` و شمارنده‌های `paragraph`/`subparagraph` در پیوست به `open-logic-locale.sty` افزوده شد، فاصله‌ی پس از `\Elim\lexists` و `\Elim\lforall` در پیوست اشتقاق‌های *ناتمامیت و محاسبه‌پذیری* و *منطق میانی* با `{}` حفظ شد، و هر هفت کتاب درسی در `Makefile` گنجانده شدند.

متن اصلی اثر [Open Logic Project](https://openlogicproject.org/) و مشارکت‌کنندگان آن است. ترجمه و حروف‌چینی کار هوش مصنوعی است، بدون بازبینی انسانی: متن‌های ویژه‌ی هر هفت کتاب درسی را Gemini 4 Neon (Google) با تلاش بسیار بالا ترجمه کرد و این انتشار را ساخت و بررسی کرد؛ فصل‌ها را مدل‌هایی که در [README](https://github.com/KokunoYumeto/OpenLogic-fa-ir#سپاس-و-مجوز) آمده‌اند ترجمه کرده‌اند. مجوز: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.fa)؛ عکس‌ها شرایط خود را دارند که در پایان جلدها آمده است.
