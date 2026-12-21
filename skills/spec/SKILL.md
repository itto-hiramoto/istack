---
name: spec
description: Write or revise the spec (仕様書) of a project with the user — the decisions every part builds on (shared conventions and the model that fixes what the output means), readable at a glance — keeping v1 minimal, attack it with /istack:attack, and finish with /istack:proofread. Use when the user asks for a spec or 仕様書, or wants to design a new project that has no agreed spec yet. Not needed for a change to an existing project that an issue describes: use /istack:design.
---

# Spec

The spec holds the decisions every step's design builds on. A reader should see at a
glance what the project is, how it runs from input to output, and what it uses. It is
agreed with the user.

The project is made of parts: tools, components or modules. A decision belongs in the
spec if either holds:

- more than one part depends on it;
- changing it changes what the output means (the model), not only its accuracy or speed.

Anything else is decided in the design of the step that needs it (`/istack:design`).

The goal is a spec the user agrees to, not a file. For a task small enough to specify,
design and implement in one session, write it in the conversation. Write a file only
when the spec must outlive the session, for example for later sessions or other people.

v1 is minimal: only what the user can fully understand and what the core result needs.
No options, modes, helper commands, or features nothing uses.

The spec itself is minimal too: it fixes only the decisions the criteria above require
and leaves everything else to the steps' designs. It grows with the project: it first
covers what the first working end-to-end version needs, and is extended as features are
added.

1. **Understand the goal with the user.** Ask, one decision at a time, until you can
   state the result in one sentence. Explain unfamiliar domain concepts from basics
   with small numeric examples. Do not decide for the user what they want. Then say the
   result and the problem it solves in your own words, and go on only when the user
   confirms it.
2. **Check facts before writing them.** For each external tool, library and data
   source the spec names: its role, version and license. Read the source or run it.
3. **Write the draft**, in the conversation or, if it will become a file, in a temporary
   directory outside the working directory (the scratchpad, if the session has one).
   Cover only what applies:
   - what the project does, in a few sentences;
   - the flow from input to output, and which tool or component does each step;
   - the technologies used and what each is used for;
   - what goes in and what comes out;
   - conventions more than one part relies on: formats of files passed between parts,
     units, coordinate systems, terms;
   - the model;
   - how to tell that the result is right;
   - the steps: the order in which the project is built, and for each step what works
     end to end when it is done and how to check it. A task small enough for one session
     has one step;
   - what v1 does not do (every extra that came up goes here, not into v1);
   - known limitations of the v1 result.
4. **Review the draft with `/istack:attack`**, giving it the sources from step 2. Add
   these checks:
   - check that a reader new to the project gets the overview at a glance;
   - flag any decision that meets neither criterion above: it belongs in the design of
     the step that needs it;
   - ask "what breaks if this is deleted?" of every feature too; one that can go moves
     to "does not do";
   - check the division into parts, and what passes between them, against
     `../../simplicity.md`: above all, flag a part or convention that exists only to work
     around another part;
   - check every name against the naming rules in this plugin's `naming.md`.

   Add the tags [詳細すぎ] for decisions that belong in a design and [複雑] for needless
   complexity. Anything that changes what is built is the user's decision.
5. **Finish with `/istack:proofread`.** When it shows the user the result, include what
   the review changed and the open decisions. If the spec becomes a file, commit it only
   after the user agrees. Then say what the first step is and ask whether to start it with
   `/istack:design`.
