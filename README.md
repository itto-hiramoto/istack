# skills

My skills and rules for Claude Code, installed as one plugin, `itto-skills`:

- `/itto-skills:spec`: write a project's spec with the user.
- `/itto-skills:design`: design one step of the spec, or a change described in an issue.
- `/itto-skills:implement`: implement what was designed and open a pull request for review.
- `/itto-skills:attack`: have a subagent find what is wrong with a draft.
- `/itto-skills:proofread`: proofread a document.
- `/itto-skills:dig`: explain something by going down into its background and coming back up.
- Naming rules, and when to attack and proofread drafts, added to every session by a `SessionStart` hook.

The skills are in `skills/`, and the rules are in `naming.md` and `writing.md`.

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
