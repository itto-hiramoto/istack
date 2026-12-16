# skills

My skills and rules for Claude Code, installed as one plugin, `itto-skills`:

- `/itto-skills:spec`: write a project's spec with the user.
- `/itto-skills:design`: design one step of the spec, or a change described in an issue.
- `/itto-skills:implement`: implement what was designed and open a pull request for review.
- `/itto-skills:review`: review a code change with the two skills below and the built-in `/code-review`, then fix what the user chooses.
- `/itto-skills:review-simplicity`: review only whether a code change is as simple as it could be: special cases, tangled conditions, needless layers, comments that are hard to read.
- `/itto-skills:review-bugs`: review only whether a code change works and is safe: bugs, breakage elsewhere, security.
- `/itto-skills:attack`: have a subagent find what is wrong with a draft.
- `/itto-skills:proofread`: proofread a document and show what changed, so that single changes can be undone.
- `/itto-skills:dig`: explain something by going down into its background and coming back up.
- `/itto-skills:reflect`: turn what went wrong or was learned in a conversation into changes to the skills and rules.
- Naming rules, when to attack and proofread drafts, and what needs the user's agreement, added to every session by a `SessionStart` hook.

The skills are in `skills/`, and the rules are in `naming.md`, `when-to-proofread.md`, `approval.md`, `simplicity.md` and `text-clarity.md`. The last two are read only by the skills that use them.

Some of the skills and rules are based on other people's work: see `THIRD_PARTY_NOTICES.md`.

## Install

The repository is private: the machine needs git access to it (for example `gh auth login` and `gh auth setup-git`).

```
/plugin marketplace add itto-hiramoto/skills
/plugin install itto-skills@itto
```

`/itto-skills:proofread` uses the natural-japanese skill (MIT), installed from its own marketplace:

```
/plugin marketplace add coji/natural-japanese
/plugin install natural-japanese@natural-japanese
```
