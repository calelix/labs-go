.PHONY: run test list

SOURCES := $(filter-out %_test.go,$(wildcard src/*/*/*.go))
EXAMPLES := $(sort $(patsubst %/,%,$(dir $(SOURCES))))
TARGETS := $(EXAMPLES)

ifneq ($(strip $(EX)),)
TARGETS := $(filter %/$(EX),$(EXAMPLES))
ifeq ($(TARGETS),)
$(error 예제를 찾을 수 없습니다. make list로 목록을 확인하세요)
endif
ifneq ($(words $(TARGETS)),1)
$(error 예제명이 중복됩니다. EX=챕터/예제 형식으로 지정하세요)
endif
endif

run:
	@set -e; \
	for dir in $(TARGETS); do \
		echo "=== $$dir ==="; \
		go run ./$$dir; \
		echo; \
	done

test:
	go test -v $(if $(strip $(EX)),$(addprefix ./,$(TARGETS)),./...)

list:
	@printf '%s\n' $(EXAMPLES)
