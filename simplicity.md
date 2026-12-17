## Simplicity

Code is simple when a reader can follow it with few things in mind. These rules judge how
simple a spec, a design or code is, not whether it works.

**Remove complexity instead of tidying it.** Before improving a branch, flag, mode,
helper or layer, ask what would make it unnecessary.

- A branch for one value, status, caller or endpoint usually means another part is
  wrong. Fix that part instead of adding the branch, even in another repository.
- A different data structure, a different owner, or one rule that covers every case may
  also make it unnecessary.
- Moving the complexity to another place does not count, and neither does a neater
  version of the same idea.

**Keep the flow plain.** A reader should not have to track conditions that have nothing
to do with what they are reading.

- A condition goes where its subject is handled, not into an unrelated flow that happens
  to pass by.
- The same condition in several places means a missing type, table or function.
- A boolean or optional parameter that switches what a function does means two
  functions.
- Direct code is better than a generic mechanism that hides a simple case.

**Make every layer earn its place.** A wrapper, helper or abstraction that only passes
things on goes away.

**Have one of each thing.** Two versions of the same thing drift apart.

- Use what the project already has instead of writing a second version.
- Logic copied to a second place becomes one shared function.

**Put each thing in the part that owns it.** A part should make sense without knowing
about the parts around it.

- A shared part knows nothing of any single feature.
- A part's internals do not show in what it returns.
- A self-contained part does not start depending on other parts or keeping state for
  them.

**Make types and boundaries say what is true.** A reader trusts what a type says.

- A field is optional only if it can really be missing.
- A cast, `any` or silent fallback that covers an unclear guarantee is replaced by making
  the guarantee explicit, or by failing.

**Keep related updates together and unrelated work apart.** How work is grouped should
follow how it depends on itself.

- Updates that belong together succeed or fail as one.
- Work that does not depend on other work does not wait for it, if that keeps the code
  as simple.

**Keep files readable.** A change that takes a file past about 1,000 lines splits it
first, unless the file is still clearly organized and splitting would scatter one
subject.
