# منطق میانی
# Makefile

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run latexmk -r ../../latexmkrc on whichever tex file you want to compile

.PHONY: FORCE_MAKE all print clean

all: il-screen-fa.pdf il-print-fa.pdf il-print-cover-fa.pdf index.html

print: il-print-fa.pdf il-print-cover-fa.pdf

# the cover reads the number of pages of the print version
il-print-cover-fa.pdf: il-print-fa.pdf

%-fa.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

# the page of the book on builds.openlogicproject.org, made from README.md
index.html: README.md ../../../../misc/index-template.html il-screen-fa.pdf
	convert il-screen-fa.pdf[0] il.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -r ../../latexmkrc -c il-screen.tex il-print.tex il-print-cover.tex
