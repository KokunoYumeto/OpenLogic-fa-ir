# نظریه‌ی مجموعه‌ها

_نظریه‌ی مجموعه‌ها_ ترجمه‌ی فارسی کتاب
_[Set Theory: An Open Introduction](https://st.openlogicproject.org/)_،
مقدمه‌ای کوتاه بر فلسفه‌ی نظریه‌ی مجموعه‌ها اثر تیم باتن است که برای
دانشجویانی با اندکی پیش‌زمینه در منطق و مقداری ریاضیات دبیرستانی نوشته شده
است. بخش عمده‌ی مطالب این متن از کتاب _Open Set Theory_ اثر
[تیم باتن](https://www.nottub.com/) برگرفته شده است.

تا پایان این کتاب، دانشجویانی که آن را می‌خوانند ممکن است درکی از این موارد
بیابند:

- چرا نظریه‌ی مجموعه‌ها پدید آمد؛
- چگونه می‌توان بخش‌های گسترده‌ای از ریاضیات را به نظریه‌ی مجموعه‌ها و حساب کاهش داد؛
- چگونه می‌توان حساب را در نظریه‌ی مجموعه‌ها نشاند؛
- تصور انباشتی و تکراری از مجموعه به چه معناست؛
- چگونه می‌توان کوشید اصل‌های ZFC را توجیه کرد.

[![نظریه‌ی مجموعه‌ها](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/settheory-fa.png)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/settheory-screen-fa.pdf)

- [نسخه‌ی نمایشگر (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/settheory-screen-fa.pdf)
- [نسخه‌ی چاپی (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/settheory-print-fa.pdf)
- [EPUB](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/settheory-fa.epub)
- [جلد (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/settheory-print-cover-fa.pdf)

این ترجمه کار هوش مصنوعی است و هیچ انسانی آن را بازبینی نکرده است. متن‌های
ویژه‌ی این کتاب را Gemini 4 Neon (Google, effort extra high) ترجمه کرده
است؛ فصل‌ها همان فصل‌های [ترجمه‌ی فارسی متن منطق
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
- در `locale/fa/textbooks/set-theory/` دستور
  `latexmk -r ../../latexmkrc settheory-screen.tex` یا به سادگی `make` را
  اجرا کنید. به یک توزیع تازه‌ی TeX با LuaLaTeX و latexmk نیاز است.

با git:
```
git clone https://github.com/OpenLogicProject/OpenLogic.git
cd OpenLogic/assets
git clone https://github.com/OpenLogicProject/portraits.git
git clone https://github.com/OpenLogicProject/photos.git
cd ../locale
git clone https://github.com/KokunoYumeto/OpenLogic-fa-ir.git fa
cd fa/textbooks/set-theory
latexmk -r ../../latexmkrc settheory-screen.tex
```

`settheory-screen.tex` نسخه‌ی رنگی برای خواندن روی نمایشگر
(`settheory-screen-fa.pdf`) و `settheory-print.tex` نسخه‌ی سیاه‌وسفید برای
چاپ (`settheory-print-fa.pdf`) را می‌سازد. هر دو `settheory.tex` را بار
می‌کنند که خود کتاب را در بر دارد؛ آن نیز متن‌های ترجمه‌شده را از
`locale/fa/content/` وارد می‌کند.

[![مجوز کریتیو کامنز](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/deed.fa)

کتاب _[Set Theory](https://st.openlogicproject.org/)_ اثر
[تیم باتن](https://www.nottub.com/) با [مجوز کریتیو کامنز ـ ارجاع ۴٫۰
بین‌المللی](https://creativecommons.org/licenses/by/4.0/deed.fa) منتشر می‌شود؛
این ترجمه نیز چنین است. چهره‌نگاره‌های روی جلد و تصویرها اثر متیو لیدبیتر با
مجوز CC BY-NC 4.0 هستند؛ عکس‌ها شرایط خود را دارند که در بخش اعتبار عکس‌ها
آمده است.

---
title: 'نظریه‌ی مجموعه‌ها: مقدمه‌ای آزاد'
lang: fa
dir: rtl
author:
- Tim Button
- Open Logic Project
description: |
  ترجمه‌ی فارسی انجام‌شده با هوش مصنوعی از Set Theory: An Open Introduction، کتاب درسی آزاد اثر تیم باتن درباره‌ی نظریه‌ی مجموعه‌ها و فلسفه‌ی آن
---
