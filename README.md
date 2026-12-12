# itto-plugins

Claude Code plugin marketplace with one plugin, `itto`:

- `/itto:spec`: write the spec (decisions every part builds on: shared conventions and the model that fixes what the output means) with the user, keeping v1 minimal, and have a subagent review it adversarially.
- `/itto:design`: write the design of one part (its detailed decisions: data structures, names, signatures and contracts; no implementation), have a subagent review it adversarially, then proofread and show it.
- Naming rules (`plugins/itto/naming.md`), added to every session by a `SessionStart` hook.

## Install

```
/plugin marketplace add itto-hiramoto/itto-plugins
/plugin install itto@itto-plugins
```

The repository is private: the machine needs git access to it (for example `gh auth login` and `gh auth setup-git`).
