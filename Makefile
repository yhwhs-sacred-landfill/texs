MAIN       := main
PDF        := $(MAIN).pdf
TEX        := luatex -interaction=nonstopmode 

all: $(PDF) open

$(PDF): $(MAIN).tex
	$(TEX) $(MAIN).tex

open:
	@xdg-open $(PDF) >/dev/null 2>&1 &

clean:
	rm -rf *.log *.pdf
