---
name: attack
description: Have a subagent attack a draft (批判的レビュー, 敵対的検証) — wrong facts, contradictions, things that can be deleted, things that are missing — then apply its findings with judgment. Use when the user asks to attack, 叩く or 批判的にレビュー a document or plan, as the review step of /itto-skills:spec and /itto-skills:design, and without being asked, once, before showing the user a draft issue. For other documents, only when asked. Not for reviewing code changes.
---

# Attack

Finds what is wrong with a draft before its readers do.

1. **Keep the original**, as step 1 of `../proofread/SKILL.md` says. If the text is
   proofread later, the same original is used there, so that changes from both show.
2. **Gather what the subagent needs.** It knows nothing of this conversation. Give it:
   - the draft (inline if it is not a file);
   - who reads it and what they should be able to do after reading it;
   - the sources its claims rest on: files, command output, links, related issues;
   - what the user has already decided, so that it does not reopen it;
   - the template or format the draft must follow, so that it does not flag required
     headings, fixed lines or sections left empty on purpose;
   - any extra checks the calling skill or the user names, with the text or absolute
     path of every rule they refer to.
3. **Run one subagent** with the limits for subagents in `../../approval.md`. Ask it to:
   - check each factual claim against the sources, and flag claims it cannot confirm
     and guesses written as facts;
   - find contradictions inside the draft and with the sources;
   - for every section and sentence, ask "what breaks if this is deleted?" and
     recommend deletion if nothing concrete does;
   - find what the reader needs and the draft does not say;
   - report terse findings tagged [誤り] / [削除/簡略化] / [欠落], or a tag the calling
     skill adds, each with evidence. Having no findings is a valid result.
4. **Apply the findings with judgment.** Check the evidence of each finding yourself
   before acting on it, and drop the ones that do not hold. Correct a fact when the
   source settles it. Anything that changes what the document decides, proposes or
   concludes is the user's decision: bring it to them rather than applying it.
   If the user or someone else wrote the text, change nothing yet: show every finding that
   holds, numbered, and apply the ones they choose.
5. **Report to the user** what changed, including corrected facts, and what they need to
   decide. If the text will also be proofread, do not report yet: run `/itto-skills:proofread`
   and include this in what it shows the user.
