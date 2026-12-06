MAIN       := lualatex
PDF        := $(MAIN).pdf
LUALATEX   := lualatex -interaction=nonstopmode -halt-on-error
EDITOR	   := vim
OPEN       ?= xdg-open

.PHONY: pdf open
.DELETE_ON_ERROR:

export TEXMFVAR ?= $(CURDIR)/.texlive/texmf-var

default: clean
	$(MAKE) pdf

edit:
	$(EDITOR) $(MAIN).tex

pdf: open

$(PDF): $(MAIN).tex
	$(LUALATEX) $(MAIN).tex

open: $(PDF)
	$(OPEN) "$(PDF)"

clean:
	rm -rf *.log *.pdf *.aux *.pdf
