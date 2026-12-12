---
name: design
description: Write an implementation design for one part of an agreed spec, have a subagent attack it for errors and excess, then proofread and show it to the user. Use when the user asks to design (設計) a component before implementing it.
---

# Design

The spec says *what*; the design says *how*, in terms of the actual libraries and APIs.
v1 is minimal: no options, modes, helper features, or checks that nothing concrete needs.

1. **Read the spec section** the design must satisfy, and the file formats it reads or
   writes. If there is no agreed spec, write one first with `/itto:spec`.
2. **Run the real thing.** Install the pinned library versions into the scratchpad and
   call the APIs the design will use. Record surprises (values that differ from the
   spec's examples, fuzzy lookups, array vs scalar returns, float noise). Do not write
   a design from memory of an API.
3. **Write the draft in the scratchpad**, not in the repository. Map each output field
   to the exact call that produces it. State only what an implementer would otherwise
   have to guess.
4. **Adversarial review by a subagent.** Give it the draft, the spec, the library
   source and the environment from step 2, and forbid it to edit them. Ask it to:
   - verify every API claim by reading source and running code;
   - check every numbered step of the spec is covered and nothing contradicts it;
   - for every section, sentence and check, ask "what breaks if this is deleted?" and
     recommend deletion if nothing concrete does;
   - check every name the design introduces or touches against the naming rules in
     this plugin's `naming.md` (also loaded at session start);
   - report terse findings tagged [誤り] / [削除/簡略化] / [欠落] with evidence.
5. **Apply findings with judgment.** Accept errors and deletions; keep a rejected
   finding only with a reason you can state to the user. Anything that changes the spec
   is the user's decision.
6. **Proofread**: cut sentences that defend the design rather than describe it.
7. **Show the user** the design, what the probe found, what the review changed, and the
   open decisions. Ask where it should live; prefer moving it into code comments over a
   separate doc that would restate the spec.
