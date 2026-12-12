---
name: design
description: Write the design (設計書) of one part of a project — the detailed decisions inside that part: data structures, names of types and interfaces, function signatures and contracts, not implementation — have a subagent attack it, then proofread and show it to the user. Use when the user asks to design (設計) a component before implementing it.
---

# Design

The design holds the detailed decisions inside one part, within what the spec fixes
for the whole project. A decision belongs in the spec instead if another part depends
on it, or if changing it changes what the output means rather than only its accuracy
or speed.
It fixes the shape the code must have:

- data structures: types, their fields and the invariants they hold;
- names of modules, types, interfaces and functions;
- function signatures (argument and return types) and contracts: preconditions, what is
  guaranteed on return, and how each failure is reported.

It does not say how a function does its work: no algorithm steps, library calls or
numeric tricks. Implementation must be free to change without the design changing.

If there is no agreed spec, write one first with `/itto:spec`. v1 is minimal: no type,
field, parameter or function that the spec does not need.

1. **Read the spec** for the part being designed.
2. **Check feasibility.** Where the design depends on an external library or format,
   install the pinned version in the scratchpad and confirm the needed data is
   reachable. What you learn about *how* goes into the implementation, not the design.
3. **Write the draft in the scratchpad**: the types, names, signatures and contracts
   above, and nothing else.
4. **Adversarial review by a subagent.** Give it the draft, the spec and anything from
   step 2, and forbid it to edit them. Ask it to:
   - check every input and output in the spec is covered by some signature;
   - check each contract is precise enough to test, and that every failure has a
     defined outcome;
   - flag implementation that leaked into the design;
   - flag any decision another part depends on, or that changes what the output means:
     it belongs in the spec;
   - for every type, field, parameter and function, ask "what breaks if this is
     deleted?" and recommend deletion if nothing concrete does;
   - check every name against the naming rules in this plugin's `naming.md`;
   - report terse findings tagged [誤り] / [実装の混入] / [削除/簡略化] / [欠落] with
     evidence.
5. **Apply findings with judgment.** Anything that changes the spec is the user's
   decision.
6. **Proofread**: cut sentences that defend the design rather than describe it.
7. **Show the user** the design, what the review changed, and the open decisions. Ask
   where it should live.
