# سکوئنت‌ها، برهان‌ها، نوع‌ها
# Makefile

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run latexmk -r ../../latexmkrc on whichever tex file you want to compile

.PHONY: FORCE_MAKE all print clean

all: spt-screen-fa.pdf spt-print-fa.pdf spt-print-cover-fa.pdf index.html

print: spt-print-fa.pdf spt-print-cover-fa.pdf

# the cover reads the number of pages of the print version
spt-print-cover-fa.pdf: spt-print-fa.pdf

%-fa.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

# the page of the book on builds.openlogicproject.org, made from README.md
index.html: README.md ../../../../misc/index-template.html spt-screen-fa.pdf
	convert spt-screen-fa.pdf[0] spt.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -r ../../latexmkrc -c spt-screen.tex spt-print.tex spt-print-cover.tex
