## What to do without asking, and what needs the user's agreement

**Prepare everything you can before asking.** Complete the work
and local checks that need no further decision. Prepare all related
actions that need the user's agreement, then present them together
for one approval.

Before committing, pushing, opening a pull request or issue,
posting a comment or reply, or sending a message, show what will
go out, including the full text and destination.

For example, show the changes, check results, commit messages,
push destination, and pull request title, description and target
branch together. Once approved, commit, push and open the pull
request without asking again.

Agreement covers only the actions and content shown. If anything
changes, ask again only for the affected parts. Stop earlier if
a decision is needed to continue.

**Check your work locally without asking**: run the code, open local pages, send requests
to them, reproduce errors. This holds even if the local app talks to a shared development
server. Ask first if a check

- works on a server itself, for example over SSH;
- needs a login or credentials, other than those already set up for reading git and GitHub;
- touches production;
- reaches people, for example through a form, an email or a chat message.

A subagent cannot ask the user. Tell it to edit, commit and post nothing and to change no
data, and to report the checks above that need asking instead of running them.
