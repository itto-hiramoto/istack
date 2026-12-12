# itto-plugins

Claude Code plugin marketplace with one plugin, `itto`:

- `/itto:spec`: write the spec (decisions every part builds on: shared conventions and the model that fixes what the output means) with the user, keeping v1 minimal, and have a subagent review it adversarially.
- `/itto:design`: write the design of one part (its detailed decisions: data structures, names, signatures and contracts; no implementation), have a subagent review it adversarially, then proofread and show it.
- `/itto:proofread`: proofread a document so a first-time reader understands it from the top; Japanese wording via the natural-japanese skill.
- Naming rules (`plugins/itto/naming.md`), added to every session by a `SessionStart` hook.

## Install

```
/plugin marketplace add itto-hiramoto/itto-plugins
/plugin install itto@itto-plugins
```

`/itto:proofread` uses the natural-japanese skill (MIT), installed from its own marketplace:

```
/plugin marketplace add coji/natural-japanese
/plugin install natural-japanese@natural-japanese
```

The repository is private: the machine needs git access to it (for example `gh auth login` and `gh auth setup-git`).
