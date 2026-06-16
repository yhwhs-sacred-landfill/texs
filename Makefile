SUBDIRS := $(dir $(wildcard */Makefile */makefile))

TARGETS := default pdf dvi clean

.PHONY: $(TARGETS)

$(TARGETS):
	@for d in $(SUBDIRS); do \
		echo "==> $$d: make $@"; \
		$(MAKE) -C "$$d" $@ || exit $$?; \
	done
