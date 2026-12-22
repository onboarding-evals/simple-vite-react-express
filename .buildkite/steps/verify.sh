#!/usr/bin/env bash
#
# CI verification for simple-vite-react-express.
# Mirrors the checks run on pull requests (.github/workflows/ci.yml).
#
# `set -euo pipefail` guarantees fail-fast: if any check exits non-zero the
# script stops and the Buildkite step fails. No failure is ignored.
set -euo pipefail

node --version
npm ci
npx prisma generate      # generates the Prisma client from the schema; no DB connection
npm run lint
npm run format:check
npm run test:run
npm run build
