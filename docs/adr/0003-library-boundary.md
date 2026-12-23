# 0003. The calling app owns configuration

- Status: accepted
- Date: 2026-12-23

## Context

Several apps will use this library, each with its own settings, secrets and storage locations.

## Decision

The library takes configuration as arguments. Importing it reads no `.env` file or environment variable and starts no tracing or network call. Skills and memory locations are passed in.

## Alternatives considered

- Library-level settings read from the environment: apps would collide and tests would depend on the machine.

## Consequences

Callers wire a little more themselves.
