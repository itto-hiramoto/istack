---
name: review
description: Review a code change as a whole (レビュー) — its simplicity with /itto-skills:review-simplicity, its bugs and side effects with /itto-skills:review-bugs, and Claude Code's built-in /code-review — then fix or propose. Use when the user asks to review a branch, a pull request or uncommitted changes without naming one kind of review, and as the review step of /itto-skills:implement. Not for documents (/itto-skills:attack).
---

# Review

Runs three reviews on the same change and turns their findings into one result.

1. **Decide the scope.** Use what the user names. Otherwise review the current branch
   against the branch it will be merged into, fetched first, including uncommitted
   changes. For a pull request, read its diff and files without checking it out.
2. **Run the three reviews** with that scope:
   - `/itto-skills:review-simplicity` and `/itto-skills:review-bugs`. Start both
     subagents before waiting for either;
   - Claude Code's built-in `/code-review`, as a second look for bugs. Tell it the scope,
     including uncommitted changes, and leave out `--fix` and `--comment`: fixing and
     posting are decided in step 4. Check its findings in the code as well.
3. **Merge the findings.** Join those with one cause. Where reviews disagree, read the
   code and decide; correct behavior comes before simplicity.
4. **Sort them:**
   - **fix**: stays within the agreed design and the code the change touches. Apply it
     only if the user asked for fixes or `/itto-skills:implement` called this skill, then run
     the project's checks again. Otherwise report it as ready to fix;
   - **propose**: changes the design, the intended behavior, or code outside the change.
     The user decides. A change to the design goes back to `/itto-skills:design`.

   In someone else's pull request, only propose, and post nothing unless the user asks.
5. **Report to the user**: first whether the change is ready to merge and, if not, what
   stands in the way; then what was fixed and what is proposed, the most important
   first, each in a sentence or two with its file and line; then the fact the change is
   safe because of, and what could not be checked.
