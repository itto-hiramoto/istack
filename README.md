# itto-plugins

Claude Code plugin marketplace with one plugin, `itto`:

- `/itto:spec`: write a project's spec with the user.
- `/itto:design`: design one step of the spec, or a change described in an issue.
- `/itto:implement`: implement what was designed and open a pull request for review.
- `/itto:attack`: have a subagent find what is wrong with a draft.
- `/itto:proofread`: proofread a document.
- Naming rules, and when to attack and proofread drafts, added to every session by a `SessionStart` hook.

Each is described in its own file under `plugins/itto/`.

## Install

The repository is private: the machine needs git access to it (for example `gh auth login` and `gh auth setup-git`).

```
/plugin marketplace add itto-hiramoto/itto-plugins
/plugin install itto@itto-plugins
```

`/itto:proofread` uses the natural-japanese skill (MIT), installed from its own marketplace:

```
/plugin marketplace add coji/natural-japanese
/plugin install natural-japanese@natural-japanese
```
