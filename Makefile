SUBSCRIPTS = $(shell find . -type f -name '*.bash')
SCRIPTS := _bash_aliases _bash_profile _bashrc install

install:
	@./install

lint:
	shellcheck -x $(SCRIPTS) $(SUBSCRIPTS)

.PHONY: install lint
