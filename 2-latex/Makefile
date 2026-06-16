MAIN       := latex
PDF        := $(MAIN).pdf
DVI        := $(MAIN).dvi
LATEX      := latex -interaction=nonstopmode 
PDFLATEX   := pdflatex -interaction=nonstopmode 

default: pdf

dvi: $(DVI) opendvi

pdf: $(PDF) openpdf

$(DVI): $(MAIN).tex
	$(LATEX) $(MAIN).tex

$(PDF): $(MAIN).tex
	$(PDFLATEX) $(MAIN).tex

opendvi:
	@xdg-open $(DVI) >/dev/null 2>&1 &

openpdf:
	@xdg-open $(PDF) >/dev/null 2>&1 &

clean:
	rm -rf *.log *.pdf *.aux *.pdf *.dvi
