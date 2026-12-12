---
name: proofread
description: Proofread (添削) a document so that a first-time reader understands it reading from the top — order, background and reasons, duplication — then fix the Japanese wording with the natural-japanese skill. Use when the user asks to proofread, 添削, 校正 or 推敲 a document, and as the proofreading step of /itto:spec and /itto:design.
---

# Proofread

What matters most: a reader who has never seen the document understands it by reading
from the top down.

Do not add facts, opinions or certainty the document does not have. A change that
alters the meaning is a proposal for the user, not an edit.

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
   needs their decision.
