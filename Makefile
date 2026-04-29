PDF = input_beamer.pdf
SVG = input_beamer.svg
TEX = input_beamer.tex

.PHONY: all

all:
	pdflatex -shell-escape -interaction=nonstopmode $(TEX)
	pdfcrop --margins 0 $(PDF) $(PDF:.pdf=.cropped.pdf)
	mv $(PDF:.pdf=.cropped.pdf) $(PDF)
	pdf2svg $(PDF) $(SVG)
	rm -f tmp-pdfcrop-*.pdf
