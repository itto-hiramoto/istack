---
name: review
description: Review a code change as a whole (レビュー) — its simplicity with /istack:review-simplicity, its bugs and side effects with /istack:review-bugs, and Claude Code's built-in /code-review — then fix what the user chooses. Use when the user asks to review a branch, a pull request or uncommitted changes without naming one kind of review, and as the review step of /istack:implement. Not for documents (/istack:attack).
---

# Review

Runs three reviews on the same change and turns their findings into one result.

1. **Decide the scope.** Use what the user names. Otherwise review the current branch
   against the branch it will be merged into, fetched first, including uncommitted
   changes. For a pull request, read its diff and files without checking it out.
2. **Run the three reviews** with that scope:
   - `/istack:review-simplicity` and `/istack:review-bugs`. Start both
     subagents before waiting for either;
   - Claude Code's built-in `/code-review`, as a second look for bugs. Tell it the scope,
     including uncommitted changes, and leave out `--fix` and `--comment`: the
     user decides what is fixed and posted. Check its findings in the code as well.
3. **Merge the findings.** Join those with one cause. Where reviews disagree, read the
   code and decide; correct behavior comes before simplicity.
4. **Label each finding**, with the labels of Google's code review guide:
   - **Required**: must be fixed before merging. The change breaks something, is unsafe,
     or clearly makes the code harder to follow or maintain;
   - **Nit**: a small point of polish that may be left as it is;
   - **Optional**: a good idea, but not needed;
   - **FYI**: not for this change: a problem that was there before, or something to
     consider later.

   The built-in `/code-review`'s important, nit and pre-existing findings become Required,
   Nit and FYI. Then mark each finding as **ready to fix**, if it stays within the agreed
   design and the code the change touches, or as **needs a decision**, if it changes the
   design, the intended behavior, or code outside the change. A change to the design goes
   back to `/istack:design`.
5. **Report to the user and stop.** Say first whether the change is ready to merge: it is
   if no finding is Required. Then list the findings by label in the order above, numbered
   through, the most important first within each label, each in a sentence or two with its
   file and line, the remedy, whether it is ready to fix or needs a decision, and whether
   you recommend it. Then the fact the change is safe because of, and what could not be
   checked. Change nothing yet.
6. **Fix what the user chooses**, then run the project's checks again and show what
   changed. In someone else's pull request, change nothing; write comments only if the
   user asks.
