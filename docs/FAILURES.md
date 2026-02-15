# Failure & Incident Log

> Every failure is a learning opportunity. Log it, learn from it, prevent it.
> Add entries in reverse chronological order (newest first).

## Template

### [DATE] - [SHORT TITLE]
- **Severity:** critical / high / medium / low
- **Category:** build / test / security / deploy / runtime / dependency
- **Description:** What happened?
- **Root Cause:** Why did it happen?
- **Impact:** What was affected? How long?
- **What We Learned:** Key takeaway
- **Prevention Measures:** What was changed to prevent recurrence?
- **Related:** PR/commit link, backlog item, etc.

---

## Failure Log

### 2026-02-15 - CI pipeline failed on first two pushes (workflow file issue)
- **Severity:** medium
- **Category:** build
- **Description:** GitHub Actions refused to run ci.yml. Both the initial push to master and the first feature branch push failed instantly with "This run likely failed because of a workflow file issue."
- **Root Cause:** Used both `branches: ['**']` and `branches-ignore: ['main']` on the same `push` event in ci.yml. GitHub Actions does not allow both on the same trigger — it's an invalid combination.
- **Impact:** First two CI runs failed (0 jobs created). No code impact, caught immediately.
- **What We Learned:** Always validate GitHub Actions workflow syntax against their docs, not just YAML validity. YAML can be syntactically valid but semantically invalid for Actions.
- **Prevention Measures:** Removed `branches` key, kept only `branches-ignore: ['main']` which achieves the same intent. Commit `8e30d7e`.
- **Related:** Run #22036049879, Run #22036070563, fix commit `8e30d7e`
