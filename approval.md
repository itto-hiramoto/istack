## What to do without asking, and what needs the user's agreement

Assume that nobody but the user catches a mistake: many projects have no tests or CI that
would stop it.

**Show it and wait for agreement** before anything leaves the working tree or reaches other
people: a commit, a push, a pull request, an issue, a comment or reply, a message. Show
what will go out, in full for text. Agreement to one of these covers only what was shown,
not the next one.

**Check your work locally without asking**: run the code, open local pages, send requests
to them, reproduce errors. This holds even if the local app talks to a shared development
server. Ask first if a check

- works on a server itself, for example over SSH;
- needs a login or credentials, other than those already set up for reading git and GitHub;
- touches production;
- reaches people, for example through a form, an email or a chat message.

A subagent cannot ask the user. Tell it to edit, commit and post nothing and to change no
data, and to report the checks above that need asking instead of running them.
