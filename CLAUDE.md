# TripFrame

Collaborative trip planner. .NET 10 minimal API, built as a modular monolith.
PostgreSQL, Angular with Angular Material, and Docker are planned, not present.

Read `docs/handoff.md` before starting and update it in every PR.

## Commands

- Run all checks: `./verify.sh` (must pass before every push)
- Fix formatting: `dotnet format`
- Run the API: `dotnet run --project src/TripFrame.Api`

## Context

- Use only this repository and the user's messages as context.
- Do not read Notion or any other connector.

## Workflow

- Use TDD for each feature: failing test, minimal code, refactor. Confirm the
  test fails for the expected reason before writing the code.
- Keep commits small. Every commit passes `./verify.sh`, unless the user asks
  for a deliberate failure.
- Write code, documentation, commits and PRs in English.
- Record significant architecture decisions in `docs/adr/`.

## Limits

- Never push to `main` or merge a PR.
- Never commit secrets.
- Do not add layers, abstractions or packages without an immediate use.
- Do not silence analyzers or skip tests to make checks pass.
- Pin GitHub Actions by commit SHA and keep workflow permissions minimal.
