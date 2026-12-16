---
name: implement
description: Implement one step of a spec from its agreed design (/itto:design) — code, the tests and CI checks the design names, local checks, /code-review, then a pull request for the user to review. Use after the user agrees to a step's design, or when asked to implement (実装) a designed step.
---

# Implement

Implements one step exactly as its design says. The user reviews the code and merges.

1. **Implement the design.** If the code needs a type, field, function or behavior the
   design does not have, stop and go back to `/itto:design` instead of adding it.
2. **Add the tests and CI checks** the design names.
3. **Run them locally**, together with the step's checks from the spec. Report what you
   ran and the result, including anything you could not run.
4. **Review the change with `/code-review`** and fix what it finds.
5. **Write the commit messages and the pull request description**, and proofread the
   description with `/itto:proofread`.
6. **Push the branch and open a pull request.** Never merge it: the user checks the code
   and merges. Show the user the pull request and what to look at.
7. **After the user merges**, take the next step of the spec to `/itto:design`. If the
   step showed that the spec must change, go back to `/itto:spec` first.
