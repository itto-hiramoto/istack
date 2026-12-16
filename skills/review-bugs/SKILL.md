---
name: review-bugs
description: Review only whether a code change works and is safe (バグ, 影響範囲, セキュリティ) — bugs, breakage of code that uses what changed, also in other repositories, security holes, features shown to the wrong people, and changed setup or release steps — with a subagent. Use when the user asks to look for bugs, side effects or security problems in a change, and as part of /itto-skills:review. Not for simplicity (/itto-skills:review-simplicity).
---

# Review bugs

Finds what a change breaks, in itself and elsewhere. It reports and edits nothing.

1. **Take the scope** from `/itto-skills:review`, or decide it as step 1 of
   `../review/SKILL.md` says.
2. **Run one subagent** that did not write the code, and forbid it to edit anything or
   to change any environment or data. It knows nothing of this conversation. Give it:
   - the commands that show the diff, and the repository's path;
   - what the change is for, and the spec, issue or agreed design;
   - the project's rules (`AGENTS.md`, `CLAUDE.md`);
   - the repositories that use this one or that it uses, and where they are;
   - what the user has already decided, so that it does not reopen it.

   Ask it to look for:
   - **bugs**: follow each changed path with real values, including empty, missing,
     very large and malformed input, failures of what it calls, and repeated or
     simultaneous runs;
   - **breakage elsewhere**: for everything whose result, error, name or timing changed,
     find each user of it, also in other repositories, and check that it still works;
   - **security**: input that reaches a page, query, command, path or log unescaped or
     unchecked; missing permission checks; secrets or internal details that get out;
   - **exposure**: a feature that should appear only for some users, languages or
     environments, or behind a flag, and now appears elsewhere;
   - **setup and release**: new or renamed settings, ports, manual steps, or an order in
     which changes must go out;
   - **gaps**: what the spec or design asks for and the change does not do, and rules of
     the project it breaks.

   Then to name the fact the change is safe because of, if there is one, such as "this
   function is only called with a saved id", and to prove it: by a harmless run of the real
   code if possible, otherwise by the lines that show it.

   And to report this way:
   - only what the change causes or exposes;
   - not a breakage that is clearly the purpose of the change, unless its author seems
     unaware of a consequence;
   - for each finding the file and line, the input or situation that triggers it, what
     then happens, and how serious that is, without overstating it;
   - nothing that rests on an open "if" that reading or a harmless run could settle.
     What it could not settle, including an unproven fact from above, goes in a separate
     list of open points with the reason;
   - for a pull request, read its comments only after finishing its own review, then add
     the valid points it missed and say where they came from.

   Having no findings is a valid result.
3. **Check each finding yourself**: follow it in the code or reproduce it without
   touching shared environments, and drop the ones that do not hold.
4. **Hand the findings, the fact the change is safe because of and the open points to
   `/itto-skills:review`**, or report them to the user if it did not call this skill.
