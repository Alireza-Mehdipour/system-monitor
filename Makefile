run:
	./scripts/monitor.sh

lint:
	shellcheck scripts/*.sh lib/*.sh

test:
	bats tests/