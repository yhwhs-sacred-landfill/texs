MAIN       := tex
PDF        := $(MAIN).pdf
DVI        := $(MAIN).dvi
TEX        := tex -interaction=nonstopmode 
PDFTEX     := pdftex -interaction=nonstopmode 

dvi: $(DVI) opendvi

pdf: $(PDF) openpdf

$(DVI): $(MAIN).tex
	$(TEX) $(MAIN).tex

$(PDF): $(MAIN).tex
	$(PDFTEX) $(MAIN).tex

opendvi:
	@xdg-open $(DVI) >/dev/null 2>&1 &

openpdf:
	@xdg-open $(PDF) >/dev/null 2>&1 &

clean:
	rm -rf *.log *.pdf *.aux *.pdf *.dvi
