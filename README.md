# itto-plugins

Claude Code plugin marketplace with one plugin, `itto`:

- `/itto:spec`: write the spec (what is built) with the user, keeping v1 minimal, and have a subagent review it adversarially.

- `/itto:design`: write an implementation design for part of a spec, have a subagent review it adversarially, then proofread and show it.
- Naming rules (`plugins/itto/naming.md`), added to every session by a `SessionStart` hook.

## Install

```
/plugin marketplace add itto-hiramoto/itto-plugins
/plugin install itto@itto-plugins
```

The repository is private: the machine needs git access to it (for example `gh auth login` and `gh auth setup-git`).
