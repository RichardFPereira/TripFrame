# Handoff

Update this file in every PR.

## Current state

- `GET /health` is the only endpoint, covered by one integration test.
- `./verify.sh` runs all checks, locally and in CI.
- There are no trip features, database, authentication, frontend or containers.

## Next steps

1. Make the `verify` check required for `main` in the repository rules.
2. Choose the first feature and create its module, following
   [ADR 0001](adr/0001-modular-monolith.md).

## Open decisions

- License: none yet, so default copyright applies.
- Dependency updates: actions are pinned by SHA and do not update themselves.
  Dependabot is a candidate.
- PostgreSQL is the planned database. Data access will get its own ADR.
