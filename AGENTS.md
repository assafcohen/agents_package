# agents-package

A library that wraps deepagents agent construction, tools and skills so other apps can reuse them. Scaffold stage: the modules are stubs.

## Commands

| Task | Command |
|---|---|
| Set up | `uv sync && make hooks && git config commit.template .gitmessage` |
| Run all checks | `make check` (lint, types, dependency check, tests) |
| Test | `make test` |
| Single test | `uv run pytest tests/test_smoke.py::test_module_imports --no-cov` |
| Format and safe fixes | `make fmt` |
| Lint | `make lint` |
| Type check | `make type` |
| Dependency check | `make deps` |
| Build | `uv build` |

Run `make check` before calling work done. CI runs the same checks on Python 3.12 and 3.13.

## Layout

- `src/agents_package/` the library
- `tests/` unit tests
- `docs/adr/` architecture decisions

## Conventions

- Public names are exported from `agents_package/__init__.py` via `__all__`; everything else is internal.
- The calling app owns settings and secrets. Importing the library reads no `.env` file or environment variable and starts no tracing or network call.
- Paths (skills, memory) are arguments from the caller, never derived from this package's location.
- Module stubs mark where code belongs: fill the stub, or move or delete it in the same PR. Keep the module docstring true.
- Tests that call a real model or external API carry `@pytest.mark.live`.
- When a dependency gets its first import, remove it from the deptry `DEP002` ignore list in `pyproject.toml`.
- Dependencies: `uv add` / `uv add --dev`; never edit `uv.lock` by hand.
- The deepagents API moves quickly. Check the current docs before using a feature for the first time: https://docs.langchain.com/oss/python/deepagents/overview

## Workflow

- Commits follow Conventional Commits: `type(scope): subject`. See `.gitmessage`.
- PR descriptions follow `.github/pull_request_template.md`; the PR title is also a Conventional Commit subject.
- User-visible changes add a line under `## [Unreleased]` in CHANGELOG.md, in the same PR.
- A decision that is costly to reverse (new dependency, new module boundary, data format, public API shape) gets an ADR in `docs/adr/`, in the same PR. Copy `0000-template.md`, take the next number, never edit an accepted ADR; supersede it.
- Add or update tests with every behaviour change.

## Boundaries

- Ask before adding a dependency, changing public API, or changing CI.
- Don't weaken a check (ignore rule, skip, `noqa`) to get green without saying so in the PR description.

## Agent rule files

Scoped rules live in `.claude/rules/` and `.cursor/rules/` with identical bodies. Change both together.
