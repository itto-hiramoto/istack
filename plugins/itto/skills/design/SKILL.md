---
name: design
description: Write the design (設計書) of one step of a spec — the detailed decisions the step needs inside the parts it touches: data structures, names of types and interfaces, function signatures and contracts, not implementation — have a subagent attack it, proofread it with /itto:proofread, then hand it to /itto:implement. Use when the user asks to design (設計) a component before implementing it.
---

# Design

A design covers one step of the spec's step list. It holds the detailed decisions the
step needs inside the parts (tools, components or modules) it touches. It fixes the
shape the code must have:

- data structures: types, their fields and the invariants they hold;
- names of modules, types, interfaces and functions;
- function signatures (argument and return types) and contracts: preconditions, what is
  guaranteed on return, and how each failure is reported;
- the tests and CI checks the step adds: which contracts and which of the spec's checks
  for the step they verify, and how CI runs them.

It leaves out two kinds of decision:

- how a function does its work: anything that can change without changing what the
  part returns, writes or reports. A decision visible from outside the part belongs in
  the design even if it looks like a detail;
- decisions that meet the spec's criteria in `../spec/SKILL.md`: they belong in the
  spec.

The goal is a design the user agrees to, not a file. For a task small enough to design
and implement in one session, write it in the conversation and implement it right after
the user agrees. Write a file only when the design must outlive the session.

If there is no agreed spec, write one first with `/itto:spec`. v1 is minimal: no type,
field, parameter or function that the spec does not need.

A step is as large as the user can understand and verify at once; it does not need to
be tiny.

1. **Read the spec** for the step being designed.
2. **Check feasibility.** Where the design depends on an external library or format,
   install the pinned version in the scratchpad and confirm the needed data is
   reachable. What you learn about *how* goes into the implementation, not the design.
3. **Write the draft**, in the conversation or, if it will become a file, in the
   scratchpad: the types, names, signatures and contracts above, and nothing else.
4. **Adversarial review by a subagent.** Give it the draft (inline if it is not a file),
   the spec and anything from step 2, and forbid it to edit them. Ask it to:
   - check every input and output in the spec is covered by some signature;
   - check the tests and CI checks cover every contract and the spec's checks for the
     step;
   - check each contract is precise enough to test, and that every failure has a
     defined outcome;
   - flag implementation that leaked into the design;
   - flag any decision that meets the spec's criteria: it belongs in the spec;
   - for every type, field, parameter and function, ask "what breaks if this is
     deleted?" and recommend deletion if nothing concrete does;
   - check every name against the naming rules in this plugin's `naming.md`;
   - report terse findings tagged [誤り] / [実装の混入] / [削除/簡略化] / [欠落] with
     evidence.
5. **Apply findings with judgment.** Anything that changes the spec is the user's
   decision.
6. **Proofread with `/itto:proofread`.** When it shows the user the result, include what
   the review changed and the open decisions. If the design becomes a file, ask where it
   should live.
7. **Hand it to `/itto:implement`** once the user agrees.
