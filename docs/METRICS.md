# Development Metrics Dashboard

> Updated after each sprint/milestone or monthly, whichever comes first.
> Use `scripts/update-metrics.sh` to auto-populate CI data.

## Build Health
| Week | Builds | Pass | Fail | Pass Rate |
|------|--------|------|------|-----------|
| 2026-02-15 | 3 | 1 | 2 | 33% |

## Test Coverage
| Date | Statements | Branches | Functions | Lines |
|------|------------|----------|-----------|-------|
| 2026-02-15 | 75% | 0% | 100% | 75% |

## Security Findings
| Date | Critical | High | Medium | Low | Tool |
|------|----------|------|--------|-----|------|
| 2026-02-15 | 0 | 0 | 0 | 0 | eslint+semgrep+npm-audit |

## Feature Velocity
| ID | Title | Estimated | Actual | Variance |
|----|-------|-----------|--------|----------|
| FB-001 | Initialize DevSecOps framework | 2h | 1.5h | -30min |

## Trends & Notes
- 2026-02-15: Framework initialized. 2 of 3 builds failed due to workflow file issue (branches + branches-ignore conflict). Fixed in commit 8e30d7e. See FAILURES.md.
- 2026-02-15: Clean security scan — 0 findings across all SAST tools. Baseline established.
