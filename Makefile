.DEFAULT_GOAL := help
.PHONY: help all check install-hooks test lint android android-test clean

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

all: check

check: lint test ## Pre-PR gate: lint + core tests

install-hooks: ## Install pre-commit + pre-push hooks
	pre-commit install
	pre-commit install --hook-type pre-push

test: ## Run Go core unit tests
	cd core && go test -race -v ./...

lint: ## Run pre-commit on all files, then go vet
	pre-commit run --all-files
	cd core && go vet ./...

android: ## Assemble the Android debug build
	cd android && if [ -f "./gradlew" ]; then ./gradlew assembleDebug; fi

android-test: ## Run Android unit tests + release compile check
	cd android && if [ -f "./gradlew" ]; then ./gradlew testDebugUnitTest compileReleaseKotlin; fi

clean: ## Remove build artifacts
	rm -rf dist/ coverage.txt core/coverage.txt
	cd android && if [ -f "./gradlew" ]; then ./gradlew clean; fi
