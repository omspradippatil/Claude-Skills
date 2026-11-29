---
name: gsd-core
description: >-
  Activate this skill for complex features, multi-stage milestones, major refactoring, and
  long-running development tasks requiring disciplined phase loops (Discuss, Research, Plan, Execute, Verify)
  and persistent project state artifacts. Do not use for simple bug fixes or routine edits.
---

# GSD Core — Spec-Driven Complex Development Skill

Official upstream: [open-gsd/gsd-core](https://github.com/open-gsd/gsd-core) (MIT License, `v1.23.0`, commit `d945501`)

---

## Philosophy & Core Objective

"Git. Ship. Done."

Complex engineering tasks fail due to **context rot** (quality degradation as the context window fills), lack of shared memory across sessions, ambiguous plans, and skipping end-to-end verification.

GSD Core solves this with a disciplined, phase-bounded lifecycle backed by durable markdown artifacts and fresh-context subagent isolation (when supported), keeping the main orchestrating session lean.

---

## When to Activate

- Building non-trivial multi-file features, services, or releases (milestones).
- Major system refactoring or architectural migrations.
- Greenfield project initialization or brownfield onboarding with multi-phase roadmaps.
- Tasks spanning multiple engineering domains (e.g., API + UI + Database + Security).

### When NOT to Activate
- Single-line edits, typo fixes, or small localized bug fixes — use lightweight execution under `policies/engineering.md` (equivalent to `/gsd-quick`).
- Simple documentation edits or routine shell commands.
- Standalone research questions (use `agent-research`).

### Phase Scoping Rule
A good phase has a single-sentence goal, bounded ecosystem unknowns, parallelizable non-overlapping plans, and a clear testable definition of done. If a phase becomes too broad (e.g., "Build the entire auth system"), split it into smaller phases before planning.

---

## The Phase Loop

```
┌─────────┐     ┌──────────────┐     ┌──────┐     ┌─────────┐     ┌────────┐     ┌──────┐
│ Discuss │ ──► │ UI Design *  │ ──► │ Plan │ ──► │ Execute │ ──► │ Verify │ ──► │ Ship │
└─────────┘     └──────────────┘     └──────┘     └─────────┘     └────────┘     └──────┘
                 (* optional for UI-heavy phases)
```

### 1. Discuss
- Capture implementation decisions *how* to build before planning (libraries, error-handling, per-route vs global behavior, edge cases, explicit in-scope vs out-of-scope).
- Define concrete acceptance criteria and requirement IDs.
- Record decisions in `.planning/CONTEXT.md` (or equivalent phase context artifact) so planners, executors, and verifiers share one source of truth.

### 2. UI Design (Optional for Visual Phases)
- When UI ambiguity would cause divergent implementation choices, define layout, interaction, component states, and visual behavior in `.planning/UI-SPEC.md` before coding (coordinate with `ui-ux-pro-max` and `policies/frontend.md`).

### 3. Plan
- **Research**: Inspect the codebase, callers, and external dependencies; record findings in `.planning/RESEARCH.md`.
- **Decompose**: Break the phase into small, bounded `PLAN.md` files ordered into dependency waves (e.g., database ➔ backend API ➔ frontend UI ➔ integration tests), where parallel plans in the same wave touch non-overlapping files.
- **Plan-Check**: Verify plans cover all requirements and `CONTEXT.md` decisions, stay within declared write scopes, and fit cleanly in a fresh context window.

### 4. Execute
- Run bounded plans wave by wave. Where the host supports subagents, run heavy research/planning/execution in fresh-context subagents while the coordinator tracks state and merges results.
- Ground before mutating: read existing files, callers, and tests first.
- Stay strictly within each plan's declared write scope and apply Ponytail minimal engineering.
- Make atomic, clean commits per completed task or bounded unit when working in git.

### 5. Verify
- Verification is more than "some tests passed": check **requirement coverage**, **decision coverage** (`CONTEXT.md`), and **goal alignment** against executed evidence *after* the final mutation.
- For UI phases or critical flows, verify real interaction-level behavior (e.g., Playwright / browser verification) alongside unit/integration checks.
- Record results in `.planning/VERIFICATION.md`. If gaps remain (`gaps_found` or stale fingerprints after later edits), generate targeted fix plans rather than declaring done.

### 6. Ship
- Finalize PR / release checks (`policies/release.md` when shipping to production), archive phase artifacts, and update `.planning/STATE.md` and `ROADMAP.md` before moving to the next phase.

---

## Durable State Artifacts (Preventing Context Rot)

Persist project navigation and decisions in markdown files (such as `.planning/STATE.md`, `PROJECT.md`, `ROADMAP.md`, `CONTEXT.md`, `PLAN.md`, `VERIFICATION.md`):
1. **`STATE.md`**: Navigation layer recording the active milestone, current phase, completed/pending plans, and blockers. Read `STATE.md` first when resuming.
2. **Context Resets**: Flush decisions and state into durable files so a fresh session or subagent can resume cleanly with zero lost context.

---

## Integration with Repository Policies & Skills

- **Gravitas Core**: Governs the Six Reliability Invariants, task contracts, and fresh-evidence verification gates within every phase.
- **Domain Policies**: `policies/security.md`, `policies/seo.md`, `policies/frontend.md`, `policies/testing.md`, and `policies/engineering.md` remain authoritative.
- **Ponytail & Caveman**: Keep Phase 4 implementations minimal and status updates concise.
- **Optional Upstream CLI**: `npx @opengsd/gsd-core@latest` (`1.23.0`) provides the interactive multi-runtime upstream installer if explicitly requested by the user.
