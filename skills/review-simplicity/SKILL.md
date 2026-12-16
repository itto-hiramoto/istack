---
name: review-simplicity
description: Review only whether a code change is as simple as it could be (単純さ, 読みやすさ, 保守しやすさ) — special cases, tangled conditions, needless layers, logic in the wrong place, unclear names, and simpler versions the change missed — with a subagent. Use when the user asks about the simplicity, structure, maintainability or code quality of a change, and as part of /itto-skills:review. Reports only, unlike the built-in /simplify. Not for bugs (/itto-skills:review-bugs).
---

# Review simplicity

Finds where a change makes the code harder to follow than it needs to be, and the
simpler version it missed. It reports and edits nothing.

1. **Take the scope** from `/itto-skills:review`, or decide it as step 1 of
   `../review/SKILL.md` says.
2. **Run one subagent** that did not write the code, with the limits for subagents in
   `../../approval.md`. It knows nothing of this conversation. Give it:
   - the commands that show the diff, and the repository's path;
   - the absolute paths of this plugin's `simplicity.md` and `naming.md`, to read in full;
   - what the change is for, and the agreed design if there is one;
   - what the user has already decided, so that it does not reopen it.

   Ask it to:
   - read the changed files whole and the code that calls them, not only the diff;
   - look first for a restructuring that keeps the behavior and makes whole branches,
     helpers or layers unnecessary, and describe it concretely enough to judge;
   - then check the change against every rule in the two files, and against the design;
   - report only what the change adds or makes worse. A problem that was there before
     counts only if the change builds on it;
   - give for each finding the file and line, what it costs the reader, and the remedy,
     the most important first. Leave out matters of taste. Having no findings is a
     valid result.
3. **Check each finding yourself** in the code. Drop the ones that do not hold or whose
   remedy would change the behavior unintentionally.
4. **Hand the findings to `/itto-skills:review`**, or report them to the user if it did not
   call this skill.
