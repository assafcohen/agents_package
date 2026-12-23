# 0002. Toolchain

- Status: accepted
- Date: 2026-12-23

## Context

The library needs packaging and checks, and its first consumers already use a known toolchain.

## Decision

uv (packaging, `src/` layout), ruff, pyright in strict mode, pytest with coverage, deptry, pre-commit and GitHub Actions. Python 3.12 is the floor so that 3.12 apps can install it.

## Alternatives considered

- ty: the consuming project uses pyright; one type checker across both is simpler.
- Python 3.13 floor: excludes existing 3.12 apps.

## Consequences

CI runs on 3.12 and 3.13. Revisit the floor when no consumer is on 3.12.
