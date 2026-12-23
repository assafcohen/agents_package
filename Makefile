.PHONY: install fmt lint type deps test check hooks

install:  ## Create the venv and install all dependencies
	uv sync

fmt:  ## Format and apply safe lint fixes
	uv run ruff format .
	uv run ruff check --fix .

lint:  ## Lint and verify formatting, no changes
	uv run ruff check .
	uv run ruff format --check .

type:  ## Strict type check
	uv run pyright

deps:  ## Unused, missing and transitive dependency check
	uv run deptry .

test:  ## Unit tests with coverage (skips tests marked live)
	uv run pytest -m "not live"

check: lint type deps test  ## Everything CI runs

hooks:  ## Install git pre-commit hooks
	uv run pre-commit install
