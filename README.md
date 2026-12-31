# TripFrame

Collaborative trip planner. Work in progress.

The project currently contains only its foundation: a minimal API with a health
check, one integration test and the CI pipeline. There are no trip features yet.

## Requirements

- [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0)
- Bash (on Windows, use Git Bash)

## Run

```bash
dotnet run --project src/TripFrame.Api
curl http://localhost:5000/health
```

The response is `Healthy`.

## Verify

```bash
./verify.sh
```

This audits packages for known vulnerabilities, builds with analyzers, checks
formatting and runs the tests. CI runs the same script. To fix formatting, run
`dotnet format`.

## Documentation

- [Handoff](docs/handoff.md): current state and next steps
- [ADR 0001](docs/adr/0001-modular-monolith.md): modular monolith
