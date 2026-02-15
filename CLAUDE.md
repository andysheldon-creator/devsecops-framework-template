# CLAUDE.md

## Project Overview

This workspace is a **DevSecOps framework template** used for:
- **Repository optimization** using Trunk and Branch methodology (forking, branching, iterating)
- **Platform development** (full-stack web platforms and services)
- **Bot creation** (automation bots, chat bots, trading bots, etc.)

Copy this framework into each new repo to get security scanning, automated testing, metrics, and failure tracking out of the box.

## Workflow Preferences

### Trunk and Branch Method
- Work from forks of existing repos; optimize and improve code before proposing changes upstream
- Use feature branches for all changes; keep `main`/`master` clean
- Commit messages should be clear and describe the "why" behind changes
- PRs should be focused and atomic — one concern per PR

### General Conventions
- Prefer simple, readable code over clever abstractions
- Keep dependencies minimal — only add what's truly needed
- Write code that is easy to fork and extend
- Document non-obvious decisions inline with brief comments

### Git Workflow
- Branch naming: `feature/`, `fix/`, `bot/`, `platform/` prefixes
- Always pull latest from upstream before starting work
- Squash merge when cleaning up experimental branches

## Tech Stack

- **Language:** TypeScript / JavaScript
- **Testing:** Jest (unit), Playwright (E2E)
- **Security:** ESLint security plugins, Semgrep, OWASP ZAP, npm audit
- **CI/CD:** GitHub Actions
- **Infrastructure:** Per-project (Vercel, Railway, Docker, etc.)

## DevSecOps Pipeline

Every check-in triggers a gated pipeline:

**Feature branch push (fast ~3-5 min):**
`lint → SAST → unit tests → build`

**PR to main (thorough ~15-25 min):**
`lint → SAST → unit tests → build → deploy staging → DAST + E2E`

**Weekly (Monday 6am UTC):**
Full SAST with OWASP Top 10 + CWE Top 25 rulesets, plus DAST.

Critical/high security findings block merge.

## Key Files

| File | Purpose |
|------|---------|
| `.github/workflows/ci.yml` | Main 7-stage CI pipeline |
| `.github/workflows/security.yml` | Weekly security audit + manual trigger |
| `config/eslint-security.js` | ESLint with security + secrets detection |
| `config/jest.config.js` | Jest config with coverage thresholds |
| `config/playwright.config.ts` | E2E test config |
| `config/zap-config.yml` | OWASP ZAP DAST config |
| `docs/BACKLOG.md` | Feature backlog with time tracking |
| `docs/METRICS.md` | Build health, coverage, security metrics |
| `docs/FAILURES.md` | Post-mortem failure log — learn and prevent |
| `docs/RUNBOOK.md` | How to use and adapt this framework |

## Failure Discipline

Every failure gets logged in `docs/FAILURES.md`:
1. Immediate stub when failure is discovered
2. Root cause analysis after fix
3. Prevention measure must link to a concrete change
4. Periodic review to identify patterns → create backlog items

We learn from every failure and never make the same mistake twice.

## Project-Specific Notes

<!-- Add per-project sections below as new repos/platforms/bots are started -->
