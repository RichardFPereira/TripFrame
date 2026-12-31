#!/usr/bin/env bash
# Runs every check the project requires. CI runs this same script.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

echo "==> Restore and audit packages"
# --force re-runs the vulnerability audit even when nothing changed.
dotnet restore --force

echo "==> Build and run analyzers"
dotnet build --no-restore

echo "==> Check formatting"
dotnet format --no-restore --verify-no-changes

echo "==> Test"
dotnet test --no-build

echo "==> All checks passed"
