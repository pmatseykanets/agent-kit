TESTS := $(wildcard plugins/*/skills/*/scripts/*-test) $(wildcard bench/*-test)

.PHONY: test
test:
	@set -e; for t in $(TESTS); do echo "$$t"; bash "$$t"; done
