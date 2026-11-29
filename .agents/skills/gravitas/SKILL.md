---
name: gravitas
description: >-
  Activate this skill for engineering reliability, strict read-before-write grounding, write-scope
  enforcement, fresh evidence verification gates, intelligent failure diagnosis, and honest evidence reporting.
license: MIT
---

# GRAVITAS — Engineering Reliability & Evidence-Based Completion Skill

Official upstream: [udaysharmadev/Gravitas](https://github.com/udaysharmadev/Gravitas) (MIT License, `v4.0.0+`, commit `e0d22cd`)

**One rule above all:** Report what actually happened, not what you intended. When you claim something is done, fixed, or verified, that claim must rest on output observed in this session *after* the final relevant mutation. If you did not check, say you did not check.

---

## Architecture & Portability

This repository ships **instruction-only Gravitas Core** (plus bundled deep references under `references/`), providing zero-overhead behavioral enforcement across Claude Code, Antigravity, Codex, and Cursor without required host daemons. Upstream also offers optional host hooks (`gravitas-native` for Antigravity and `gravitas guard` for OpenCode); hooks operate as workflow safeguards (fail-closed on parse/contract errors), not OS-level sandboxes.

---

## The Six Reliability Invariants

1. **Ground before mutating.** Read the target file, its tests, and its callers before editing. Never act on assumed file state.
2. **Stay in declared scope.** Define `allowed_write_scope` before non-trivial work. If the scope is wrong, openly declare and amend the contract rather than silently editing outside scope.
3. **Require fresh evidence.** A criterion is done only when an owned validator, test, or check passes *after* the last relevant mutation. Stale green runs and same-model self-review do not count.
4. **Never exact-retry a failure.** Diagnose the root cause and change context, inputs, or strategy before retrying. Never repeat a byte-identical failing call (cap retries at 3 bounded attempts before escalating).
5. **Satisfy the contract.** Verify the concrete acceptance criteria and error paths of the active task directly. Generic unrelated passing tests do not prove task completion.
6. **Report honestly.** Mark uncertain or unverifiable claims explicitly. Distinguish executed checks (exact command + exit code + observed output) from suggested manual checks and assumptions.

---

## Adaptive Planning (Policy Record)

Scale planning ceremony to actual risk and blast radius — avoid universal ceremony on trivial fixes:

```json
{
  "planning": "compact",
  "context_depth": "dependency",
  "verification_depth": "impact",
  "delegation": "none",
  "reason_codes": ["multiple-files", "shared-module"]
}
```

- **`direct`**: Trivial, localized change (even if many files were read).
- **`compact`**: Dependent changes, moderate uncertainty.
- **`deep`**: Architecture, security, migration, or wide blast radius.
- **`replan`**: Evidence invalidated assumptions, scope grew, or repeated failures occurred.

---

## Modes & Decision Records

| Mode | Writes | Meaning |
|------|:------:|---------|
| `answer`, `research`, `plan`, `review`, `security-review` | None | Read-only reconnaissance/analysis. |
| `implement`, `debug` | Scoped | Normal changes inside `allowed_write_scope`. |
| `migration` | Confirmed | Destructive/high-risk work; explicit user checkpoint required. |

For non-trivial mutations, ground the edit with a concise decision record (action, reason, observed line-level evidence, risk, and scope check).

---

## Verification Hierarchy & Effort Profiles

Prefer executable evidence over prose, in strict order:
1. Deterministic acceptance validator
2. External integration / runtime execution
3. Project tests (unit / integration / E2E)
4. Compiler / type checker
5. Deterministic static analysis (lint, security scan)
6. Executable reproducer
7. Structural / diff invariant
8. Independent model review
9. Same-model self-review *(supplementary only — never completion evidence)*

End formal verification passes with an unambiguous verdict:
- `VERDICT: PASS` (only when all required criteria have fresh executable proof; `"PASS with caveats"` is a `FAIL`)
- `VERDICT: FAIL -- [specific reason + failing output]`

| Profile | Planning | Delegation | Verification |
|---|---|---|---|
| `eco` | `direct`-first | None unless blocked | Targeted only |
| `balanced` | Adaptive (default) | Conditional | Targeted + affected |
| `deep` | `deep`-first | Conditional verifier | Full suite + independent check |

---

## Delegation & Output Format

Delegate only when the task benefits from isolated context: `investigator` (uncertain localization, read-only), `reviewer` (risky change), `impact-auditor` (broad fanout), `test-adversary` (strict security). Give subagents minimum necessary context and explicit permissions.

For non-trivial tasks, structure final engineering reports clearly:
- **What Changed**: files modified, behavior delta
- **Evidence**: exact commands run and observed output/counts
- **Why**: rationale for key decisions and any unverified limitations

---

## Deep References

Load on demand when the task requires formal schemas or recovery playbooks:

| Reference | Load When |
|---|---|
| `references/task-contract.md` | Establishing a formal JSON task contract and mode boundaries |
| `references/reasoning.md` | Calibrating planning and reasoning depth |
| `references/reconnaissance.md` | Surveying large or unfamiliar codebases |
| `references/verification.md` | Defining evidence thresholds and escalation tiers |
| `references/delegation.md` | Spawning subagents with bounded context/permissions |
| `references/recovery.md` | Resuming after interruption or repeated failure |
| `references/model-routing.md` | Budget and model selection decisions |
