# منطق میانی

_منطق میانی_ ترجمه‌ی فارسی کتاب
_[Intermediate Logic](https://builds.openlogicproject.org/textbooks/intermediate-logic/)_،
کتاب درسی نظریه‌ی پایه‌ای مجموعه‌ها، منطق مرتبه‌ی اول و قضیه‌های ناتمامیت
گودل اثر مایکل هالت و ریچارد زک است که برای درس Intermediate Logic دانشگاه
مک‌گیل و بر پایه‌ی پروژه‌ی منطق باز (Open Logic Project) تدوین شده است.

[![منطق میانی](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/il-fa.png)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/il-screen-fa.pdf)

- [نسخه‌ی نمایشگر (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/il-screen-fa.pdf)
- [نسخه‌ی چاپی (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/il-print-fa.pdf)
- [EPUB](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/il-fa.epub)
- [جلد (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/il-print-cover-fa.pdf)

این ترجمه کار هوش مصنوعی است و هیچ انسانی آن را بازبینی نکرده است. متن‌های
ویژه‌ی این کتاب و نیز خلاصه‌ی فصل‌های برگرفته از «مجموعه‌ها، منطق، محاسبه»
(فصل‌های ۱ تا ۱۲) و «ناتمامیت و محاسبه‌پذیری» (فصل‌های ۱۴، ۱۶، ۱۷ و ۱۹)
را Gemini 4 Neon (Google, effort extra high) ترجمه کرده است؛ فصل‌ها همان
فصل‌های [ترجمه‌ی فارسی متن منطق
باز](https://github.com/KokunoYumeto/OpenLogic-fa-ir/blob/main/README.md)
(مجموعه‌ی KokunoYumeto) هستند و نام مدل‌هایی که آن‌ها را ترجمه کرده‌اند در
پرونده‌ی README آن ترجمه آمده است.

این پوشه تنها پرونده‌های LaTeX ویژه‌ی این کتاب را در بر دارد. باقی مطالب
در _[Open Logic Text](https://github.com/OpenLogicProject/OpenLogic/)_ و
ترجمه‌ی فارسی آن قرار دارند.

برای ساخت:

- _Open Logic Text_ را از
  [GitHub](https://github.com/OpenLogicProject/OpenLogic/) بگیرید، همراه با
  [عکس‌ها](https://github.com/OpenLogicProject/photos) در `assets/photos` و
  [چهره‌نگاره‌ها](https://github.com/OpenLogicProject/portraits) در
  `assets/portraits`.
- ترجمه‌ی فارسی را به نام `locale/fa` درون آن نسخه همسان‌سازی (clone) کنید.
- در `locale/fa/textbooks/intermediate-logic/` دستور
  `latexmk -r ../../latexmkrc il-screen.tex` یا به سادگی `make` را اجرا
  کنید. به یک توزیع تازه‌ی TeX با LuaLaTeX و latexmk نیاز است.

با git:
```
git clone https://github.com/OpenLogicProject/OpenLogic.git
cd OpenLogic/assets
git clone https://github.com/OpenLogicProject/portraits.git
git clone https://github.com/OpenLogicProject/photos.git
cd ../locale
git clone https://github.com/KokunoYumeto/OpenLogic-fa-ir.git fa
cd fa/textbooks/intermediate-logic
latexmk -r ../../latexmkrc il-screen.tex
```

`il-screen.tex` نسخه‌ی رنگی برای خواندن روی نمایشگر (`il-screen-fa.pdf`) و
`il-print.tex` نسخه‌ی سیاه‌وسفید برای چاپ در قطع Crown Quarto و بدون جلد
(`il-print-fa.pdf`) را می‌سازد. هر دو `il.tex` را بار می‌کنند که خود کتاب
را در بر دارد؛ آن نیز متن‌های ترجمه‌شده را از `locale/fa/content/` وارد
می‌کند.

[![مجوز کریتیو کامنز](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/deed.fa)

کتاب _[Intermediate Logic](https://builds.openlogicproject.org/textbooks/intermediate-logic/)_
اثر [مایکل هالت](https://www.mcgill.ca/philosophy/michael-frank-hallett) و
[ریچارد زک](https://richardzach.org/) با [مجوز کریتیو کامنز ـ ارجاع ۴٫۰
بین‌المللی](https://creativecommons.org/licenses/by/4.0/deed.fa) منتشر می‌شود؛
این ترجمه نیز چنین است. چهره‌نگاره‌های روی جلد و تصویرها اثر متیو لیدبیتر با
مجوز CC BY-NC 4.0 هستند؛ عکس‌ها شرایط خود را دارند که در بخش اعتبار عکس‌ها
آمده است.

---
title: 'منطق میانی: مقدمه‌ای آزاد'
lang: fa
dir: rtl
author:
- Michael Hallett
- Richard Zach
- Open Logic Project
description: |
  ترجمه‌ی فارسی انجام‌شده با هوش مصنوعی از Intermediate Logic، کتاب درسی آزاد اثر مایکل هالت و ریچارد زک درباره‌ی نظریه‌ی پایه‌ای مجموعه‌ها، منطق مرتبه‌ی اول و قضیه‌های ناتمامیت گودل
---
