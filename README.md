# istack

My skills and rules for Claude Code. Understand it before shipping it.

Made to work in legacy projects too, where there may be no tests and no CI to catch a mistake:

- **It does not need tests or CI.** Where a project has none, the design says how to check the change by hand instead of adding them.
- **You see everything before it goes out.** Claude stops for your agreement before it commits, pushes or posts.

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
- `/istack:review`: review a change with the two skills below and the built-in `/code-review`, then fix what you choose.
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
- `approval.md`: what Claude may do without asking, and what needs your agreement.

These are read only by the skills that use them:

- `simplicity.md`: what makes code and designs simple.
- `text-clarity.md`: what makes a text clear.

All of these rules guide Claude but do not block anything. To be asked before every push, for example, also set a permission rule in Claude Code.

## Install

```
/plugin marketplace add itto-hiramoto/istack
/plugin install istack@itto-hiramoto
```

For Japanese text, `/istack:proofread` uses the natural-japanese skill (MIT), installed from its own marketplace:

```
/plugin marketplace add coji/natural-japanese
/plugin install natural-japanese@natural-japanese
```

## License

MIT. Some of the skills and rules are based on other people's work: see `THIRD_PARTY_NOTICES.md`.
