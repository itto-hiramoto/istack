# itto-plugins

Claude Code plugin marketplace with one plugin, `itto`:

- `/itto:spec`: write an at-a-glance spec (what the project is, how it runs, what it uses) with the user, keeping v1 minimal, and have a subagent review it adversarially.
- `/itto:design`: write the design for part of a spec (data structures, names, signatures and contracts; no implementation), have a subagent review it adversarially, then proofread and show it.
- Naming rules (`plugins/itto/naming.md`), added to every session by a `SessionStart` hook.

## Install

```
/plugin marketplace add itto-hiramoto/itto-plugins
/plugin install itto@itto-plugins
```

The repository is private: the machine needs git access to it (for example `gh auth login` and `gh auth setup-git`).
