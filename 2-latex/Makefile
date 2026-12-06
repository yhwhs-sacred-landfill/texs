MAIN       := latex
PDF        := $(MAIN).pdf
DVI        := $(MAIN).dvi
LATEX      := latex -interaction=nonstopmode 
PDFLATEX   := pdflatex -interaction=nonstopmode -halt-on-error
OPEN       ?= xdg-open

.PHONY: pdf openpdf
.DELETE_ON_ERROR:

default: pdf

dvi: $(DVI) opendvi

pdf: openpdf

$(DVI): $(MAIN).tex
	$(LATEX) $(MAIN).tex

$(PDF): $(MAIN).tex
	$(PDFLATEX) $(MAIN).tex

opendvi:
	@xdg-open $(DVI) >/dev/null 2>&1 &

openpdf: $(PDF)
	$(OPEN) "$(PDF)"

clean:
	rm -rf *.log *.pdf *.aux *.pdf *.dvi
