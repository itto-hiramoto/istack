## Simplicity

Code is simple when a reader can follow it with few things in mind. These rules judge how
simple a spec, a design or code is, not whether it works.

**Look first for the version where the complexity disappears.** Before improving a
branch, flag, mode, helper or layer, ask what would make it unnecessary: another data
structure, another part to own it, a rule that covers every case. Moving complexity
elsewhere is not removing it, and a cleaner version of the same idea is not enough when a
simpler idea exists.

**Fix a problem where it arises.** A special case is a branch for one status, caller,
endpoint or value that the general rule should have covered. It usually means that
something else is wrong: for example, an API returns the same status for bad input and
for outages, so its caller needs an extra branch to tell them apart. Find that cause: the
fix belongs there, also when it is in another repository. If that is outside the task,
propose it to the user before changing anything there. If it cannot be fixed there now,
tell the user the cause, what blocks the fix, and what the special case costs until
then, and let them choose. A temporary special case names what will remove it, such as
an issue; without that, treat it as permanent.

**Keep the flow plain.**

- A condition goes where its subject is handled, not into an unrelated flow that happens
  to pass by.
- The same condition in several places means a missing type, table or function.
- A boolean or optional parameter that switches what a function does means two
  functions.
- Prefer direct code to a generic mechanism that hides a simple case.

**Every layer earns its place.** A wrapper, helper or abstraction that only passes
things on goes away.

**Have one of each thing.** Use what the project already has instead of writing a second
version of it, and turn logic copied to a second place into one shared function.

**Put each thing in the part that owns it.** A shared part knows nothing of any
single feature, and a part's internals do not show in what it returns. A part that was
self-contained does not start depending on other parts or keeping state for them.

**Make types and boundaries say what is true.** A field is optional only if it can
really be missing. A cast, `any` or silent fallback that covers an unclear guarantee is
replaced by making the guarantee explicit, or by failing.

**Keep related updates together and unrelated work apart.** Updates that belong together
succeed or fail as one. Work that does not depend on other work does not wait for it, if
that keeps the code as simple.

**Keep files readable.** A change that takes a file past about 1,000 lines splits it
first, unless the file is still clearly organized and splitting would scatter one
subject.
