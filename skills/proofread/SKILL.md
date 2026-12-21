---
name: proofread
description: Proofread (添削) a document so that a first-time reader understands it reading from the top — order, background and reasons, duplication — then fix the Japanese wording with the natural-japanese skill. Use when the user asks to proofread, 添削, 校正 or 推敲 a document, as the proofreading step of /istack:spec and /istack:design, and without being asked, once, before showing the user text that people outside this conversation will read: an issue, a pull request description, a report, meeting material, shared documentation, and, for wording only, a review comment or a reply to someone else. Not for commit messages, replies to the user in this chat, code comments or private notes.
---

# Proofread

Makes a document clear by the rules in `../../text-clarity.md`, and shows what it changed.

Do not add facts, opinions or certainty the document does not have. A change that
alters the meaning is a proposal for the user, not an edit.

Keep the structure, headings and fixed lines that a template or the calling skill
requires, even where a step below says otherwise.

For a short text, such as a review comment or a reply, do only steps 1, 4 and 5.

1. **Keep the original**, so that every change can be shown and undone. Copy the text to
   a temporary directory outside the working directory (the scratchpad, if the session
   has one) before the first edit, also when git tracks the file: it may hold changes that
   are not committed yet. If `/istack:attack` already kept one, use that.
2. **Read it once from the top as a first-time reader**, and note every place you had to
   stop.
3. **Check it against every rule in `../../text-clarity.md`** and fix what you found here
   and in step 2. Take a missing explanation from what the document already says.
4. **Wording.** For Japanese, apply the natural-japanese skill (quick mode unless the
   user asks for more).
5. **Show the user** the result and what changed. Compare with the original instead of
   listing the changes from memory, and number the changes and groups below in one
   sequence:
   - first, one by one, every explanation that was added, and every fact, reason or
     condition that was removed or moved, with where it went. Give each a reason in a few
     words and a `diff` code block, which colors removed and added lines:

     ```diff
     - the old sentence
     + the new sentence
     ```

   - then the changes of wording and order only, grouped by kind, with one example each.
     Show them all if the user asks;
   - separately, the proposals that were not applied because they would alter the meaning.

   If nothing was removed, say so. If the user has never seen the original, for example a
   draft you just wrote, show only what was removed and the proposals. If the user asks
   to see the changes in the whole text, make an HTML page that marks the changed
   characters in color.

   If the calling skill shows the text itself, do not show it twice: add these to what it
   shows.
6. **Undo what the user names** by its number, from the original. Keep the other changes,
   and check that the sentences around it still fit.
