# istack

[![check](https://github.com/itto-hiramoto/istack/actions/workflows/check.yml/badge.svg?branch=main)](https://github.com/itto-hiramoto/istack/actions/workflows/check.yml)

Skills and rules for Claude Code and Codex, for any codebase, from legacy to modern. Ship only what you understand.

- **It works with or without tests and CI.** Where a project has them, the design says which to add. Where it has none, the design says how to check the change by hand.
- **You see everything before it goes out.** The agent stops for your agreement before it commits, pushes or posts.

## How it works

A new project starts from a spec, a change to an existing project from an issue:

```
spec → design → implement → you merge
```

1. `/istack:spec` writes down, with you, the decisions every part builds on, and splits the work into steps.
2. `/istack:design` works out one step, or the change in an issue: types, names, signatures and contracts. You agree to it before any code is written.
3. `/istack:implement` writes the code, runs it and has it reviewed. You choose which findings to fix, and it opens a pull request when you agree.

## Skills

For code:

- `/istack:spec`: write a project's spec.
- `/istack:design`: design one step of the spec, or a change described in an issue.
- `/istack:implement`: implement what was designed and open a pull request.
- `/istack:review`: review a change with the two skills below and the agent's built-in review (`/code-review` in Claude Code, `codex review` in Codex), then fix what you choose.
- `/istack:review-simplicity`: check only whether a change is as simple as it could be: special cases, tangled conditions, needless layers, comments that are hard to read.
- `/istack:review-bugs`: check only whether a change works and is safe: bugs, breakage elsewhere, security.

For documents:

- `/istack:attack`: have a subagent find what is wrong with a draft.
- `/istack:proofread`: make a document clear to a first-time reader and show what changed, so that you can undo single changes. The wording step is for Japanese.

For understanding:

- `/istack:dig`: explain something by going down into its background and coming back up.
- `/istack:reflect`: turn what went wrong in a conversation into changes to the skills and rules.

## Rules

A `SessionStart` hook adds these to every session, in every project where the plugin is enabled:

- `naming.md`: how to name things in code.
- `proofreading.md`: when to attack and proofread a draft.
- `approval.md`: what the agent may do without asking, and what needs your agreement.

These are read only by the skills that use them:

- `simplicity.md`: what makes code and designs simple.
- `text-clarity.md`: what makes a text clear.

All of these rules guide the agent but do not block anything. To be asked before every push, for example, also set a permission rule in Claude Code, or a rule in `~/.codex/rules/` in Codex.

## Install

For Japanese text, `/istack:proofread` uses the natural-japanese skill (MIT), installed from its own marketplace. Install it along with istack.

### Claude Code

```
/plugin marketplace add itto-hiramoto/istack
/plugin install istack@itto-hiramoto
/plugin marketplace add coji/natural-japanese
/plugin install natural-japanese@natural-japanese
```

### Codex

```
codex plugin marketplace add itto-hiramoto/istack
codex plugin add istack@itto-hiramoto
codex plugin marketplace add coji/natural-japanese
codex plugin add natural-japanese@natural-japanese
```

Codex asks you to trust the plugin's hook in your first session. Until you do, the rules above are not loaded.

In Codex, call a skill with `$` in place of `/`: `$istack:design`.

## License

MIT. Some of the skills and rules are based on other people's work: see `THIRD_PARTY_NOTICES.md`.
