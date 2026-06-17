MAIN       := lualatex
PDF        := $(MAIN).pdf
LUALATEX   := lualatex -interaction=nonstopmode 
EDITOR	   := vim

export TEXMFVAR ?= $(CURDIR)/.texlive/texmf-var

default: clean pdf

edit:
	$(EDITOR) $(MAIN).tex

pdf: $(PDF) open

$(PDF): $(MAIN).tex
	$(LUALATEX) $(MAIN).tex

open:
	@xdg-open $(PDF) >/dev/null 2>&1 &

clean:
	rm -rf *.log *.pdf *.aux *.pdf
