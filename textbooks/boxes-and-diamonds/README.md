# جعبه‌ها و لوزی‌ها

_جعبه‌ها و لوزی‌ها_ ترجمه‌ی فارسی کتاب
_[Boxes and Diamonds](https://bd.openlogicproject.org/)_، کتاب درسی منطق
موجهات و دیگر منطق‌های مفهومی اثر ریچارد زک است که بر پایه‌ی پروژه‌ی منطق
باز (Open Logic Project) تهیه شده است. این کتاب منطق‌های موجهات نرمال،
معناشناسی رابطه‌ای، دستگاه‌های اثبات اصل‌موضوعی و تابلویی، منطق
شهودگرایانه و شرطی‌های خلاف واقع را پوشش می‌دهد.

[![جعبه‌ها و لوزی‌ها](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/bd-fa.png)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/bd-screen-fa.pdf)

- [نسخه‌ی نمایشگر (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/bd-screen-fa.pdf)
- [نسخه‌ی چاپی (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/bd-print-fa.pdf)
- [EPUB](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/bd-fa.epub)
- [جلد (PDF)](https://github.com/KokunoYumeto/OpenLogic-fa-ir/releases/latest/download/bd-print-cover-fa.pdf)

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
- در `locale/fa/textbooks/boxes-and-diamonds/` دستور
  `latexmk -r ../../latexmkrc bd-screen.tex` یا به سادگی `make` را اجرا
  کنید. به یک توزیع تازه‌ی TeX با LuaLaTeX و latexmk نیاز است.

با git:
```
git clone https://github.com/OpenLogicProject/OpenLogic.git
cd OpenLogic/assets
git clone https://github.com/OpenLogicProject/portraits.git
git clone https://github.com/OpenLogicProject/photos.git
cd ../locale
git clone https://github.com/KokunoYumeto/OpenLogic-fa-ir.git fa
cd fa/textbooks/boxes-and-diamonds
latexmk -r ../../latexmkrc bd-screen.tex
```

`bd-screen.tex` نسخه‌ی رنگی برای خواندن روی نمایشگر (`bd-screen-fa.pdf`) و
`bd-print.tex` نسخه‌ی سیاه‌وسفید برای چاپ در قطع Crown Quarto و بدون جلد
(`bd-print-fa.pdf`) را می‌سازد. هر دو `bd.tex` را بار می‌کنند که خود کتاب
را در بر دارد؛ آن نیز متن‌های ترجمه‌شده را از `locale/fa/content/` وارد
می‌کند.

[![مجوز کریتیو کامنز](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/deed.fa)

کتاب _[Boxes and Diamonds](https://bd.openlogicproject.org/)_ اثر
[ریچارد زک](https://richardzach.org/) با [مجوز کریتیو کامنز ـ ارجاع ۴٫۰
بین‌المللی](https://creativecommons.org/licenses/by/4.0/deed.fa) منتشر می‌شود؛
این ترجمه نیز چنین است. چهره‌نگاره‌های روی جلد و تصویرها اثر متیو لیدبیتر با
مجوز CC BY-NC 4.0 هستند؛ عکس‌ها شرایط خود را دارند که در بخش اعتبار عکس‌ها
آمده است.

---
title: 'جعبه‌ها و لوزی‌ها: مقدمه‌ای آزاد بر منطق موجهات'
lang: fa
dir: rtl
author:
- Richard Zach
- Open Logic Project
description: |
  ترجمه‌ی فارسی انجام‌شده با هوش مصنوعی از Boxes and Diamonds، کتاب درسی آزاد منطق موجهات و دیگر منطق‌های مفهومی اثر ریچارد زک
---
