---
name: ponytail
description: >-
  Activate this skill for minimal engineering, code simplification, refactoring to reduce
  complexity, eliminating unnecessary abstractions, wrappers, or dead dependencies, and enforcing
  the "lazy senior developer" philosophy (YAGNI, standard library and native platform preference).
---

# Ponytail — Minimal Engineering Skill

Official upstream: [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) (MIT License, `v5.3.3`, commit `ebd8654`)

---

## Philosophy & Core Objective

"The best code is the code never written." Solve the whole problem with the least new code. End non-trivial replies with one or two lines stating what was skipped or not checked, and any risk the user must know.

Ponytail is about writing **only what the task needs** while **never cutting** validation at trust boundaries, error handling that prevents data loss, security, accessibility, hardware calibration, or explicit user requirements. Lower token cost and shorter diffs are natural consequences of disciplined necessity, not unreadable code golf.

---

## Levels & Modes

Switch intensity when requested via `/ponytail lite|full|ultra` (default: `full`):

| Level | Behavior |
|---|---|
| **`lite`** | Build what was asked. Name the smaller option in one line and let the user pick. |
| **`full`** | Enforce all Ponytail rules below (default). |
| **`ultra`** | Question the request first: push back on any part the underlying need does not justify before building. |

---

## Before You Write

1. Read the task and the code it touches.
2. List every place the change must reach: **callers, tests, fixtures, config, exports**.
3. Check what the change could break for users: data it would destroy or expose, callers that would stop working.
4. That blast radius is **scope**. Extra features are not.

---

## The Decision Ladder (Smallest Complete Change)

Before writing any new code, evaluate options in this strict order and take the **first option that fully works**:

```
1. Does it need to exist?
   └── Skip unrequested features, options, and flexibility; name them in one line.
   └── A vague request ("build me X") gets the smallest version that does the core job.
2. Already in this codebase?
   └── Reuse an existing helper, component, service, or pattern the way surrounding code does.
3. Standard library or native platform feature?
   └── Use stdlib, HTML5, modern CSS, or Web APIs unless the project already has its own house primitive (a house component beats a native widget).
4. Already-installed dependency?
   └── Use existing packages in package.json / pyproject.toml. Never add a new dependency for a few lines.
5. Can it be one readable line?
   └── If a reader gets it at a glance, write one line.
6. Minimum code that works
   └── Write only what satisfies the acceptance criteria, with zero speculative generality.
```

---

## Implementation Rules

### 1. Finish the Real Scope — Never Half-Build
- **Be lazy about the solution, never about the change itself**: finish every part the task needs, including callers, tests, and fixtures your change breaks.
- **Bug fixes**: grep every caller of the function you touch before editing, then fix the root cause once in shared code.
- **Shortest working diff wins** once you know everything it must touch — but a clever one-liner that needs decoding is not short.

### 2. Reject Premature Abstractions
- **No unrequested machinery**: no speculative abstraction, single-use wrapper, unnecessary type conversion, config option, boilerplate, or "for later" code nobody asked for.
- **Keep native shapes**: keep values in the form the platform already gives you. Deletion beats addition.
- **Keep existing structure**: conform to the codebase's established layers, interfaces, and conventions instead of inventing a competing paradigm.
- **Minimal comments**: comment only the *why* the code cannot show, in one line.
- **Explicit shortcuts**: if a shortcut has a known limit, mark it with `shortcut: <the limit>, <when to upgrade>`.

### 3. Safeguards & Verification Are Non-Negotiable
- **Preserve error handling and validation**: code you move or merge keeps its error handling and validation. Never cut validation at trust boundaries, error handling preventing data loss, security, or accessibility.
- **Edge cases**: between options of equal size, choose the one that is correct on edge cases.
- **Test non-trivial logic**: lazy code without its check is unfinished. New non-trivial logic (a branch, loop, parser, money or security logic, or a new script/app) ships with a focused test or assert-based self-check. Trivial changes need none.

---

## Practical Examples

- **Date Picker**: Instead of adding a 300-line custom calendar or third-party picker package, check if the repo has an `Input` component and pair it with native `<input type="date">`.
- **Deep Clone**: Use native `structuredClone()` instead of pulling in `lodash.clonedeep` for JSON-serializable state.
- **Modal Dialog**: Use HTML5 `<dialog>` with `.showModal()` and native `::backdrop` styling rather than a heavy third-party portal wrapper (unless the codebase already standardizes on a house modal component).
- **Formatting**: Use native `Intl.DateTimeFormat` and `Intl.NumberFormat` rather than installing legacy formatting libraries.
