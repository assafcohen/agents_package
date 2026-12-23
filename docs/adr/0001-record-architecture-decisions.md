# 0001. Record architecture decisions

- Status: accepted
- Date: 2026-12-23

## Context

Decisions that are costly to reverse need their reasons kept next to the code.

## Decision

We record them as ADRs in `docs/adr/`, numbered in sequence from `0000-template.md`. One is required for a new dependency, a new module boundary, a data format or a public API shape, in the same PR. An accepted ADR is not edited; a new one supersedes it.

## Alternatives considered

- Commit messages and PR descriptions only: harder to find later.

## Consequences

Each such change carries a short document.
