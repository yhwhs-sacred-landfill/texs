MAIN       := tex
PDF        := $(MAIN).pdf
DVI        := $(MAIN).dvi
TEX        := tex -interaction=nonstopmode 
PDFTEX     := pdftex -interaction=nonstopmode 

default: pdf

pdf: $(PDF) openpdf

dvi: $(DVI) opendvi

$(PDF): $(MAIN).tex
	$(PDFTEX) $(MAIN).tex

$(DVI): $(MAIN).tex
	$(TEX) $(MAIN).tex

openpdf:
	@xdg-open $(PDF) >/dev/null 2>&1 &

opendvi:
	@xdg-open $(DVI) >/dev/null 2>&1 &

clean:
	rm -rf *.log *.pdf *.aux *.pdf *.dvi
