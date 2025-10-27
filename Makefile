.DEFAULT_GOAL: help;
.PHONY: help all test clean tidy lint lint-fix;

ALL_TARGETS ?= $(patsubst ./cmd/%/main.go,bin/%,$(shell find ./cmd -type f -name "main.go"))

help: ## Display this message
	@cat $(MAKEFILE_LIST) | grep -e "^[a-zA-Z_\-]*: *.*## *" | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

all: tidy lint $(ALL_TARGETS)	## Build all binaries

test: ## Run all tests
	go test ./... -coverpkg=./...
	go test ./tests/... -tags=integration

clean: ## Clean up all build artifacts
	rm -f $(ALL_TARGETS)

tidy: ## go mod tidy
	go mod tidy

lint: ## Run the linter
	go tool golangci-lint run

lint-fix: ## Run the linter and fix issues
	go tool golangci-lint run --fix

tracktime: bin/tracktime ## Build & run tracktime
	bin/tracktime

bin/%: BUILD_VERSION ?= $(shell git describe --always --tags --dirty)
bin/%: BUILD_COMMIT ?= $(shell git rev-parse HEAD)
bin/%: GOLDFLAGS += -X '$(shell go list -m)/internal/version.app=$(*)'
bin/%: GOLDFLAGS += -X '$(shell go list -m)/internal/version.buildVersion=$(BUILD_VERSION)'
bin/%: GOLDFLAGS += -X '$(shell go list -m)/internal/version.buildCommit=$(BUILD_COMMIT)'
bin/%: $(shell find ./cmd ./internal ./pkg -name '*.go')
	CGO_ENABLED=0 go build -o $@ -ldflags "$(GOLDFLAGS)" ./cmd/$(*)/main.go
