---
name: review
description: Review a code change as a whole (レビュー) — its simplicity with /istack:review-simplicity, its bugs and side effects with /istack:review-bugs, and the agent's built-in code review (/code-review in Claude Code, codex review in Codex) — then fix what the user chooses. Use when the user asks to review a branch, a pull request or uncommitted changes without naming one kind of review, and as the review step of /istack:implement. Not for documents (/istack:attack).
---

# Review

Runs up to three reviews on the same change and turns their findings into one result.

1. **Decide the scope.** Use what the user names. Otherwise review the current branch
   against the branch it will be merged into, fetched first, including uncommitted
   changes. For a pull request, fetch its base and head commits. Keep the
   user's working tree unchanged. Use the same two commits for all reviews.
2. **Run the reviews** with that scope:
   - `/istack:review-simplicity` and `/istack:review-bugs`. Start both
     subagents before waiting for either;
   - the agent's built-in code review, as a second look for bugs. Check its findings in
     the code as well.
     - In Claude Code, `/code-review`. Tell it the scope, including uncommitted changes,
       and leave out `--fix` and `--comment`: the user decides what is fixed and posted.
       In step 4, its findings marked important, nit and pre-existing become Required,
       Nit and FYI.
     - In Codex, `codex review` with the option that matches the scope:
       `--base origin/<branch>` with the branch fetched in step 1, `--uncommitted` or
       `--commit <sha>`. `--base` does not see untracked files: in the same command that
       runs `codex review`, stage the new files that belong to the change, including
       files moved without `git mv`. Both need to run outside the sandbox, so the user
       approves them at once. Report which files were staged, and report untracked files
       whose place in the change is unclear under what could not be checked. In step 4,
       its findings marked P0 and P1 become Required; label those marked P2 and P3 by the
       definitions there.

       For a pull request, create a temporary detached git worktree
       at the head commit. Run `codex review --base <base-sha>`
       there without staging any files. Remove the temporary worktree
       when the review finishes or fails. Never force its removal.

     If the user declines the built-in review or it fails, continue
     with the other two reviews and report the reason under what
     could not be checked.
3. **Merge the findings.** Join those with one cause. Where reviews disagree, read the
   code and decide; correct behavior comes before simplicity.
4. **Label each finding**, with the labels of Google's code review guide:
   - **Required**: must be fixed before merging. The change breaks something, is unsafe,
     or clearly makes the code harder to follow or maintain;
   - **Nit**: a small point of polish that may be left as it is;
   - **Optional**: a good idea, but not needed;
   - **FYI**: not for this change: a problem that was there before, or something to
     consider later.

   Then mark each finding as **ready to fix**, if it stays within the agreed design and
   the code the change touches, or as **needs a decision**, if it changes the design, the
   intended behavior, or code outside the change. A change to the design goes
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
