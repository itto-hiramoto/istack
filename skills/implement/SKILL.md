---
name: implement
description: Implement one step of a spec, or a change agreed in an issue or in the conversation, from its agreed design (/itto-skills:design) — code, the tests and CI checks the design names, local checks, /itto-skills:review, then a pull request for the user to review. Use after the user agrees to a design, or when asked to implement (実装) something that has one.
---

# Implement

Implements one step exactly as its design says. The user reviews the code and merges.
"The spec" and "step" mean the same as in `/itto-skills:design`: the spec can be an issue or an
agreement in the conversation, and the step the whole change.

If the project has its own rules or skills for branches, commits, checks, reviews or
pull requests, follow them in the steps below, including any approval they require.

1. **Implement the design.** If the code needs a type, field, function or behavior the
   design does not have, stop and go back to `/itto-skills:design` instead of adding it. Do
   the same if it works only with a special case the design does not have. For what the
   design leaves open, follow `../../simplicity.md`.
2. **Add the tests and CI checks** the design names, if any.
3. **Run them locally**, together with the checks by hand from the design and the step's
   checks from the spec. Report what you ran and the result. For anything you could not
   run, tell the user how to run it.
4. **Review the change with `/itto-skills:review`**, which fixes what it can. Settle what it
   proposes with the user before going on.
5. **Write the commit messages and the pull request description**, and proofread the
   description with `/itto-skills:proofread`.
6. **Push the branch and open a pull request.** Never merge it: the user checks the code
   and merges. Show the user the pull request and what to look at.
7. **After the user merges**, take the next step of the spec to `/itto-skills:design`, or stop
   if there is none. If the step showed that the spec must change, go back to
   `/itto-skills:spec` first; for an issue or an agreement in the conversation, tell the user
   what must change.
