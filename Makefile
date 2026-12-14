SUBDIRS := $(dir $(wildcard */Makefile))

TARGETS := default pdf dvi clean

.PHONY: $(TARGETS) open-pdf

$(TARGETS):
	@for d in $(SUBDIRS); do \
		$(MAKE) -C "$$d" $@ || exit $$?; \
	done

open-pdf: pdf


.PHONY: db
db: ; @cat -- EDITING.md
