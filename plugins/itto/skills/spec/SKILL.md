---
name: spec
description: Write or revise the spec (仕様書) for a project or feature with the user — what is built, its inputs, outputs and checks — keeping v1 minimal, then have a subagent attack it and show it to the user. Use when the user asks for a spec or 仕様書, or wants to design something that has no agreed spec yet.
---

# Spec

The spec says *what* is built: inputs, outputs, behavior and how to check it. It is
agreed with the user. *How* (which library call produces a value) belongs in a design
(`/itto:design`), not here, unless the user fixes it as part of the requirement.

v1 is minimal: only what the user can fully understand and what the core result needs.
No options, modes, helper commands, or fields nothing reads.

1. **Understand the goal with the user.** Ask, one decision at a time, until you can
   state the result in one sentence. Explain unfamiliar domain concepts from basics
   with small numeric examples. Do not decide for the user what they want.
2. **Check facts before writing them.** Formats, versions, licenses and behavior of
   external tools and data: read the source or run it. Cite what the spec depends on.
3. **Write the draft in the scratchpad**, covering only what applies:
   - the overall flow: what goes in, what comes out, which tool does each step;
   - every file format: each field with whether it is required, its meaning and unit;
   - processing steps precise enough that two implementers would produce the same
     result;
   - checks that verify the result (numeric where possible);
   - repository layout;
   - what v1 does not do (every extra that came up goes here, not into v1);
   - known limitations of the v1 result.
4. **Adversarial review by a subagent.** Give it the draft and the sources from step 2,
   and forbid it to edit them. Ask it to:
   - find ambiguity: any place where two implementers could reasonably differ;
   - find contradictions between sections and with the cited sources;
   - for every feature, field and sentence, ask "what breaks if this is deleted?" and
     recommend deletion or moving to "does not do" if nothing concrete does;
   - find *how* that leaked into the *what*;
   - check every name against the naming rules in this plugin's `naming.md`;
   - report terse findings tagged [誤り] / [曖昧] / [削除/簡略化] / [欠落] with evidence.
5. **Apply findings with judgment.** Anything that changes what is built is the user's
   decision: bring it to them rather than applying it.
6. **Proofread**: cut sentences that defend a decision rather than state it; the reasons
   go in the commit message.
7. **Show the user** the spec, what the review changed, and the open decisions. Commit it
   only after they agree.
