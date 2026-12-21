---
name: reflect
description: Look back over this conversation (振り返り) for what the user had to correct and what was found out too late, and propose changes to the skills and rules so that it does not happen again. Use when the user asks to reflect, 振り返る, or to turn what was learned in a session into skills or rules. Not for summarizing what was done.
---

# Reflect

Turns what went wrong or was learned in this conversation into changes to the skills and
rules that were in use. It proposes; the user decides.

1. **Collect what happened.** Look for:
   - corrections by the user, and questions that showed an explanation was unclear;
   - work that was redone, and what would have prevented it;
   - facts found late that could have been checked at the start;
   - steps of a skill that were skipped, and skills that should have been used but were
     not;
   - ways of working the user approved and that no skill says yet.

   If the start of the conversation is only a summary by now, say that the list may be
   incomplete.
2. **Keep what is worth a rule.** It must be likely to happen again, in other tasks too,
   and the rule must change what is done. Drop what a skill already says clearly; if a
   skill said it and it was still not done, find out why, for example a step that is easy
   to miss, instead of saying it twice.
3. **Choose one place for each.** Prefer a change to an existing text over a new one, and
   replacing a sentence over adding one:
   - something a script, hook or test can check: add that check instead of a rule;
   - how one kind of task is done: the skill for it;
   - something that holds for all work: the rule files that are loaded every session, or
     the user's own instructions file (`~/.claude/CLAUDE.md` in Claude Code,
     `~/.codex/AGENTS.md` in Codex);
   - something about one project: that project's `AGENTS.md` or `CLAUDE.md`.
4. **Propose to the user**, the most useful first: what happened, the change as exact
   text, and the file. List what was dropped, each with its reason in a few words. Change
   nothing before the user agrees.
5. **Make the agreed changes** where the text is maintained. For a plugin this is its
   source repository, not the installed copy, which the next update overwrites. Project
   details go only into that project's own files; personal names and anything confidential
   go into none.
