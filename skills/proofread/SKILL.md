---
name: proofread
description: Proofread (添削) a document so that a first-time reader understands it reading from the top — order, background and reasons, duplication — then fix the Japanese wording with the natural-japanese skill. Use when the user asks to proofread, 添削, 校正 or 推敲 a document, as the proofreading step of /itto-skills:spec and /itto-skills:design, and without being asked, once, before showing the user (or, if it is not shown, before publishing) text that people outside this conversation will read: an issue, a pull request description, a report, meeting material, shared documentation, and, for wording only, a review comment or a reply to someone else. Not for commit messages, replies to the user in this chat, code comments or private notes.
---

# Proofread

What matters most: a reader who has never seen the document understands it by reading
from the top down.

Do not add facts, opinions or certainty the document does not have. A change that
alters the meaning is a proposal for the user, not an edit.

Keep the structure, headings and fixed lines that a template or the calling skill
requires, even where a step below says otherwise.

For a short text, such as a review comment or a reply, do only steps 4 and 5.

1. **Read it once from the top as a first-time reader.** Note every place you had to
   stop: a term used before it is explained, a reference to something further down, a
   detail before the overview it belongs to, a step whose purpose is unclear. Fix the
   order or add the missing explanation from what the document already says.
2. **Background and reasons.** Keep a reason or piece of history in the body only if it
   helps the reader understand what is described. If it is there only to keep a record,
   move it to a supplement (補足) at the end, or out of the document if the project
   keeps such records elsewhere (for example commit messages).
3. **Remove duplication.** State each fact once, in the place closest to what it
   describes. Elsewhere, refer to it or drop it. This includes facts repeated across
   files.
4. **Wording.** For Japanese, apply the natural-japanese skill (quick mode unless the
   user asks for more). Keep the document's terms consistent: one thing, one word.
5. **Show the user** the result and, separately, any change that alters meaning or
   needs their decision. If the calling skill shows the text itself, do not show it
   twice: add these to what it shows. If it never shows the text, continue, and report
   them with its result.
