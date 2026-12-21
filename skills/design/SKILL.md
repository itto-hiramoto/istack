---
name: design
description: Write the design (設計書) of one step of a spec, or of a change agreed in an issue or in the conversation — the detailed decisions the step needs inside the parts it touches: data structures, names of types and interfaces, function signatures and contracts, not implementation — attack it with /istack:attack, proofread it with /istack:proofread, then hand it to /istack:implement. Use when the user asks to design (設計) a component or a change before implementing it, including from an issue.
---

# Design

A design starts from an agreement on what to build: a spec, an issue, or what the user
agreed to in the conversation. Below, "the spec" means whichever of these it starts
from, and "step" means one step of a spec's step list, or the whole change if there is
no such list.

A design covers one step. It holds the detailed decisions the step needs inside the
parts (tools, components or modules) it touches. It fixes the shape the code must have:

- data structures: types, their fields and the invariants they hold;
- names of modules, types, interfaces and functions;
- function signatures (argument and return types) and contracts: preconditions, what is
  guaranteed on return, and how each failure is reported;
- the tests and CI checks the step adds: which contracts and which of the spec's checks
  for the step they verify, and how CI runs them. If an existing project has no tests or
  no CI, do not introduce them: write how to check each contract by hand instead.

It leaves out two kinds of decision:

- how a function does its work: anything that can change without changing what the
  part returns, writes or reports. A decision visible from outside the part belongs in
  the design even if it looks like a detail;
- decisions that meet the criteria for a spec in `../spec/SKILL.md`: they belong in the
  spec. If the design starts from an issue or the conversation, follow what the existing
  code and the project's documents already decide, and bring any new one to the user.

In existing code, write only what the step adds or changes, and for each change what
happens to the code that already uses it.

The goal is a design the user agrees to, not a file. For a task small enough to design
and implement in one session, write it in the conversation and implement it right after
the user agrees. Write a file only when the design must outlive the session.

If a new project has no agreed spec, write one first with `/istack:spec`. A change to an
existing project does not need one. The design is minimal: no type, field, parameter or
function that the spec does not need.

A step is as large as the user can understand and verify at once; it does not need to
be tiny.

1. **Read the spec** for the step being designed. For an issue, read its comments too,
   and the existing code it touches. If it does not say what must work when the change is
   done and how to check it, ask the user, one decision at a time.
2. **Confirm the goal.** Say in one or two sentences, in your own words, which problem the
   user wants solved and what will be different afterwards, and wait for the user to
   confirm. An issue may describe a symptom and not say what matters most. Skip this if
   the user has already confirmed the goal, for example in an agreed spec.
3. **Find the simplest structure** that meets the spec, by the rules in
   `../../simplicity.md`. If the problem arises outside the step, for example in another
   repository, tell the user before designing around it. If it cannot be fixed there
   now, tell them what blocks the fix and what the workaround costs until then, and let
   them choose. A workaround names what will remove it, such as an issue; without that,
   treat it as permanent.
4. **Check what the design depends on.** For an external library or format, install the
   pinned version in a temporary directory outside the working directory (the scratchpad,
   if the session has one) and confirm the needed data is reachable. What you learn about
   *how* goes into the implementation, not the design.

   In existing code, also find the fact the design depends on most, such as "nothing else
   calls this" or "these two errors can be told apart". Prove it by running the code if
   `../../approval.md` allows it without asking, otherwise by reading it, including
   other repositories and open pull requests. If it stays unproven, the draft says so.
5. **Write the draft**, in the conversation or, if it will become a file, in a temporary
   directory outside the working directory (the scratchpad, if the session has one): the
   types, names, signatures and contracts above, and nothing else.
6. **Review the draft with `/istack:attack`**, giving it the spec, the existing code
   the step touches and anything from step 4. Add these checks:
   - check every input and output in the spec is covered by some signature;
   - check the tests and CI checks, or the checks by hand, cover every contract and the
     spec's checks for the step;
   - check each contract is precise enough to test, and that every failure has a
     defined outcome;
   - flag implementation that leaked into the design;
   - flag any decision that meets the criteria for a spec: it belongs in the spec, or goes
     to the user if there is none;
   - ask "what breaks if this is deleted?" of every type, field, parameter and function
     too;
   - check the design against `../../simplicity.md`, and look for a simpler structure that
     meets the same spec;
   - check every name against the naming rules in this plugin's `naming.md`.

   Add the tags [実装の混入] for implementation that leaked in and [複雑] for needless
   complexity. Anything that changes the spec is the user's decision.
7. **Proofread with `/istack:proofread`.** When it shows the user the result, include what
   the review changed and the open decisions. If the design becomes a file, ask where it
   should live.
8. **Hand it to `/istack:implement`** once the user agrees.
