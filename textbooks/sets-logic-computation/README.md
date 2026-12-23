# مجموعه‌ها، منطق، محاسبه

[![مجموعه‌ها، منطق، محاسبه](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/slc-fa.png)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/slc-screen-fa.pdf)

_مجموعه‌ها، منطق، محاسبه_ ترجمه‌ی فارسی کتاب
_[Sets, Logic, Computation](https://slc.openlogicproject.org/)_، کتاب درسی
مقدماتی فرامنطق اثر ریچارد زک است. این کتاب نظریه‌ی ساده‌انگارانه‌ی مجموعه‌ها،
منطق مرتبه‌ی اول، حساب سکوئنت و استنتاج طبیعی، قضیه‌های تمامیت، فشردگی و
لوونهایم–اسکولم، ماشین‌های تورینگ، و تصمیم‌ناپذیری مسئله‌ی توقف و منطق مرتبه‌ی
اول را پوشش می‌دهد. مخاطب آن دانشجویان کارشناسی با اندکی آشنایی با منطق صوری،
مثلاً در سطح کتاب _[forall x](https://forallx.openlogicproject.org)_، هستند.

- [نسخه‌ی نمایشگر (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/slc-screen-fa.pdf)
- [نسخه‌ی چاپی (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/slc-print-fa.pdf)
- [EPUB](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/slc-fa.epub)
- [جلد (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/slc-print-cover-fa.pdf)

این ترجمه کار هوش مصنوعی است و هیچ انسانی آن را بازبینی نکرده است. پیشگفتار،
خلاصه‌ی فصل‌ها و واژه‌نامه‌ی این کتاب را Gemini 4 Neon (Google) با تلاش بسیار
بالا ترجمه کرده است؛ فصل‌ها همان فصل‌های [ترجمه‌ی فارسی متن منطق
باز](https://github.com/KokunoYumeto/OpenLogic-fa-ir/blob/main/README.md) (مجموعه‌ی KokunoYumeto) هستند و نام مدل‌هایی که آن‌ها را
ترجمه کرده‌اند در پرونده‌ی README آن ترجمه آمده است.

این پوشه تنها پرونده‌های LaTeX و تصویرهای ویژه‌ی این کتاب را در بر دارد. باقی
مطالب در _[Open Logic Text](https://github.com/OpenLogicProject/OpenLogic/)_
و ترجمه‌ی فارسی آن قرار دارند.

برای ساخت:

- _Open Logic Text_ را از
  [GitHub](https://github.com/OpenLogicProject/OpenLogic/) بگیرید، همراه با
  [عکس‌ها](https://github.com/OpenLogicProject/photos) در `assets/photos` و
  [چهره‌نگاره‌ها](https://github.com/OpenLogicProject/portraits) در
  `assets/portraits`.
- ترجمه‌ی فارسی را به نام `locale/fa` درون آن نسخه همسان‌سازی (clone) کنید.
- در `locale/fa/textbooks/sets-logic-computation/` دستور
  `latexmk -r ../../latexmkrc slc-screen.tex` یا به سادگی `make` را اجرا
  کنید. به یک توزیع تازه‌ی TeX با LuaLaTeX و latexmk نیاز است.

با git:
```
git clone https://github.com/OpenLogicProject/OpenLogic.git
cd OpenLogic/assets
git clone https://github.com/OpenLogicProject/portraits.git
git clone https://github.com/OpenLogicProject/photos.git
cd ../locale
git clone https://github.com/KokunoYumeto/OpenLogic-fa-ir.git fa
cd fa/textbooks/sets-logic-computation
latexmk -r ../../latexmkrc slc-screen.tex
```

`slc-screen.tex` نسخه‌ی رنگی برای خواندن روی نمایشگر (`slc-screen-fa.pdf`) و
`slc-print.tex` نسخه‌ی سیاه‌وسفید برای چاپ (`slc-print-fa.pdf`) را می‌سازد. هر
دو `slc.tex` را بار می‌کنند که خود کتاب را در بر دارد؛ آن نیز متن‌های ترجمه‌شده
را از `locale/fa/content/` وارد می‌کند.

[![مجوز کریتیو کامنز](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/deed.fa)

کتاب _[Sets, Logic, Computation](https://slc.openlogicproject.org/)_ اثر
[ریچارد زک](https://richardzach.org/) با [مجوز کریتیو کامنز ـ ارجاع ۴٫۰
بین‌المللی](https://creativecommons.org/licenses/by/4.0/deed.fa) منتشر می‌شود؛
این ترجمه نیز چنین است. چهره‌نگاره‌های روی جلد و تصویرها اثر متیو لیدبیتر با
مجوز CC BY-NC 4.0 هستند؛ عکس‌ها شرایط خود را دارند که در بخش اعتبار عکس‌ها
آمده است.

---
title: 'مجموعه‌ها، منطق، محاسبه: مقدمه‌ای آزاد بر فرامنطق'
lang: fa
dir: rtl
author:
- Richard Zach
- Open Logic Project
description: |
  ترجمه‌ی فارسی انجام‌شده با هوش مصنوعی از Sets, Logic, Computation، کتاب درسی آزاد فرامنطق اثر ریچارد زک: نظریه‌ی برهان و نظریه‌ی مدل منطق مرتبه‌ی اول، قضیه‌ی تمامیت، محاسبه‌پذیری با ماشین‌های تورینگ و تصمیم‌ناپذیری منطق مرتبه‌ی اول
---
