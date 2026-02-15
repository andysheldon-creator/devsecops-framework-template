# Framework Runbook

## Quick Start
1. Copy this framework directory into your new repo
2. Run `npm install` to install all dev dependencies
3. Update `package.json` name, description, and version
4. Update `config/eslint-security.js` if you have project-specific paths to ignore
5. Push to GitHub - the pipeline will run automatically

## Adapting for Your Project Type

### For Optimized Forks
- Keep the upstream remote: `git remote add upstream <original-repo-url>`
- The SAST pipeline will catch security issues in the upstream code too
- Set DAST target URL to your staging deployment

### For Platforms (Web Apps / APIs)
- Set `STAGING_URL` secret in GitHub repo settings
- Configure `config/zap-config.yml` with your API endpoints
- Add E2E test specs in `tests/e2e/` for your routes
- Uncomment the `webServer` block in `playwright.config.ts`

### For Bots
- Set `BOT_STAGING_URL` or `WEBHOOK_URL` secret in GitHub repo settings
- DAST will scan the webhook/API endpoints
- Add bot-specific integration tests in `tests/e2e/`

## Pipeline Stages (in order)

1. **Lint** - ESLint with security plugins
2. **SAST** - Semgrep + npm audit
3. **Unit Tests** - Jest with coverage thresholds
4. **Build** - TypeScript compilation
5. **Deploy Staging** - (project-specific, uses secrets)
6. **DAST** - OWASP ZAP against staging
7. **E2E Tests** - Playwright against staging

Feature branch pushes run stages 1-4 only (fast feedback).
Pull requests to main run all 7 stages (full validation).

## Secrets Required

| Secret Name | Purpose | Where to Set |
|------------|---------|--------------|
| STAGING_URL | Target URL for DAST/E2E | GitHub repo settings > Secrets |
| DEPLOY_KEY or DEPLOY_TOKEN | Staging deployment auth | GitHub repo settings > Secrets |
| SEMGREP_APP_TOKEN | (Optional) Semgrep Cloud integration | GitHub repo settings > Secrets |

## npm Scripts

| Command | What It Does |
|---------|--------------|
| `npm run lint` | ESLint with security plugins |
| `npm run lint:fix` | Auto-fix lint issues |
| `npm test` | Run unit tests with coverage |
| `npm run test:coverage` | Run unit tests with full coverage report |
| `npm run test:e2e` | Run Playwright E2E tests |
| `npm run sast` | Run full SAST scan (ESLint + Semgrep + npm audit) |
| `npm run dast` | Run DAST scan (requires Docker + running target) |
| `npm run build` | TypeScript compilation |
| `npm run security:audit` | npm dependency audit |

## Updating Metrics

1. Run your tests: `npm run test:coverage`
2. Run the metrics script: `bash scripts/update-metrics.sh`
3. Copy the output rows into `docs/METRICS.md`
4. Commit the update

## Handling Failures

1. Pipeline fails or bug found → check GitHub Actions log
2. Create entry in `docs/FAILURES.md` immediately (even a stub)
3. Fix the issue
4. Fill in root cause and prevention in FAILURES.md
5. Commit FAILURES.md update alongside the fix
6. Ensure prevention measure links to a concrete change (new test, config rule, etc.)

## Coverage Thresholds

Starting thresholds (in `config/jest.config.js`):
- Branches: 60%
- Functions: 60%
- Lines: 70%
- Statements: 70%

Ratchet these up as the project matures. A good cadence:
- After 1 month: 70/70/80/80
- After 3 months: 80/80/85/85
- Mature project: 85/85/90/90
