MAIN       := tex
PDF        := $(MAIN).pdf
DVI        := $(MAIN).dvi
TEX        := tex -interaction=nonstopmode 
PDFTEX     := pdftex -interaction=nonstopmode -halt-on-error
OPEN       ?= xdg-open

.PHONY: pdf openpdf
.DELETE_ON_ERROR:

default: pdf

pdf: openpdf

dvi: $(DVI) opendvi

$(PDF): $(MAIN).tex
	$(PDFTEX) $(MAIN).tex

$(DVI): $(MAIN).tex
	$(TEX) $(MAIN).tex

openpdf: $(PDF)
	$(OPEN) "$(PDF)"

opendvi:
	@xdg-open $(DVI) >/dev/null 2>&1 &

clean:
	rm -rf *.log *.pdf *.aux *.pdf *.dvi
