# project-kit

Get the files at [github.com/fbonds/project-kit](https://github.com/fbonds/project-kit).

For solo developers, not teams.

You can build real software with an AI agent now. You can also lose a week to an agent that
says "done and verified" about something that was never checked.

project-kit is six Markdown files. You copy them into your repo, and your agent starts
working like it has a release checklist and a long memory. Nothing to install. Nothing to
learn but two sentences.

Every session starts by telling you where things stand. You type "Read CLAUDE.md and comply,"
and the agent reads the state file, checks the remote, and reports what's in flight and
what's uncommitted before it touches anything. End each session by telling it to save state.
No more re-explaining your project every morning.

Decisions stay decided. When you reject an idea, it goes in the Decided list with the reason
and the alternative it beat. The next session reads it before starting work, so pitching you
the same bad idea on Thursday means arguing with the written reason. When you do change your
mind, the new decision says what it replaced and why, and the old one stays in the git
history.

You can audit a check by reading its report. Every check comes back in one shape: what the
result was, what was deliberately broken to prove the check can fail, which path it used,
what it actually looked at, and what it didn't check. Silence never means "verified." If it
didn't look, it has to say so. The changes themselves come to you one diff at a time, each
approved before the next starts, and the agent commits only when you ask.

"Live" means live. Committed, pushed and released are three separate questions with three
separate answers, each dated. The agent has to answer all three, so a fix still on your
laptop gets reported as uncommitted or unpushed.

You stay in charge of what goes public. The agent never pushes. You do. It stages files by
name, so your API keys and scratch files don't ride along in a lazy `git add .`. An optional
settings file blocks the usual commands that break both rules, and a startup hook shows the
agent how the branch stands against the remote before it opens your notes.

Your traps get written down once. Most projects have a dashboard that lags or a cache that
lies. The kit asks about them on day one, and logs each new one the session it bites you.

Your project isn't trapped in a chat window. The working state lives in files in the repo.
Switch machines, hand it to a friend, come back in a month. The repo knows where you were.

The prose gets better too. There's a writing section that steers the agent away from the
phrases that make text sound machine-written, so your README stops sounding like a brochure.

Delete any rule you won't enforce. Keep the rest.

Copy the six files into whatever you're building today, fill in the placeholders, start
your next session with "Read CLAUDE.md and comply," and watch what it tells you.

The rest of this file is the detail behind all of that.

## Where the rules came from

The agent's mistakes come in a small number of recognisable shapes, and almost every one
reduces to a claim checked against a description of a thing rather than against the thing.
Four from one project, over three days:

A release shipped a binary the shell could not execute. It had been verified four separate
ways. Every one of them silently resolved to the developer's own linked working copy rather
than to what a user downloads, so all four passed and the package was broken for everyone
else.

A published security page told reviewers to unzip the package and read its third-party
notices file, and said the file had five entries. The shipped file had eight. The page had
been correct when written and was falsified by a build change nobody re-read it against.

A build guard, written to fail when the installed dependency tree drifted from the lockfile,
could not fail. The success line printed unconditionally, and the failure path queued a
message for a check that ran after the build. It reported success for as long as it
existed.

A saved note told a future session that four agreed items "were agreed but not restated;
recover them from the original list." The original list was in a chat log. Nothing that
reads that note can read a chat log.

The first three were caught by asking a narrower question than "did the check pass", such as
"have you shown this check failing". Care alone had missed them. The fourth was never caught.
The session that arrived afterward paid for it, went looking for a list that was not there,
and had to rebuild it from the README, the changelog and the git log.

These four come from private repositories. You cannot check them from here, and neither can
I, so they are my account. The claims this repository makes about its own files and history
are checkable.

Each rule in the kit is written with its reason attached, because a rule without its reason
reads as taste and gets dropped the first time it is inconvenient.

## What the kit contains

Six files, in `template/`, and an optional seventh.

**`CLAUDE.md`** is read at the start of every session without being asked, which makes it the
only reliable place to put anything. Until the placeholders are filled in, it opens with a
paragraph that has the first session set up the kit, and deletes itself when setup is done.
It says to read the state file first and report what it found, to treat its facts as dated,
and to read the state file again after the conversation is compacted, because Claude Code
re-injects `CLAUDE.md` then and not the state file. It then holds the ten standards in full,
each with its reason. Next is a short shape for reporting a check. Below that sit the working
rules: how to work, confirm which repo you are in before acting, do not guess, and do not
start queued work unprompted. The writing section comes last, so it can be deleted without
taking anything else with it. The writing rules are preferences rather than checks, which is
why they are kept out of the standards.

**`HOWTOSAVESTATE.md`** is the end-of-session procedure. Check the external world now and
record each fact with its date and method. Write it into the state file. Check stored
memories against the repo, because they load before any file does and a stale one outranks a
correct state file. Commit, then report what could not be verified. It also holds the index
of what every file in the repo is for, which is what stops a document written on Tuesday
from being invisible by Friday.

**`HOWTOBUILD.md`** is the procedure for new work. The agent asks one question at a time,
each with its recommended answer, until it can write a spec: what should be true, what must
not change, what is out of scope, the checks, small tasks, and anything still open, marked as
open. The owner approves the spec before any code. A fresh session builds it a task at a
time, each from a check shown failing first, and work of more than one task gets two separate
reviews, one against the spec and one against the standards. A small fix keeps only what must
not change, a failing check first, and a run of the whole suite. `CLAUDE.md` names the
command that runs the tests.

**`NEXT.md`** is the working state, and the only file that answers "where were we". The
template ships with its sections holding only instructions. The sections are In flight,
Queued, a section answering committed, pushed and released as three separate questions, and
Open. At the top is a block saying every fact below is dated, with the commands that re-check
the moving parts. It asks to be kept under 2,000 words, so that Claude Code can bring it
back whole after compaction.

**`DECISIONS.md`** holds what was decided and ruled out, with the reasons, and **`TRAPS.md`**
what has cost time before. A session reads both at the start, after `NEXT.md`. They change
slowly, so they are kept apart from the working state to keep each file short. `TRAPS.md`
ships with questions to answer and the rule for when a trap leaves, and `DECISIONS.md`
empty, with the bar an entry has to clear and the rule for changing a decision.

**`.claude/settings.json`** is optional, and is the one part that does not depend on the
agent choosing to comply. Its deny rules block `git push`, `git add -A`, `git add --all`,
`git add .`, `git commit -a` and `git commit -am`. A deny rule matches the command as
written, so `git -C . push` gets past it: it stops the usual form and is not a security
boundary. A PreToolUse hook backs up the rule against pushing. It reads each shell command
before it runs and blocks `git` followed by `push`, with any of git's own options between
them. It uses only `grep`, so it also blocks a command that merely contains the words `git
push`, and it misses a git alias and a path in single quotes that contains a space.

Its SessionStart hook fetches from `origin` and prints the branch status, the behind and
unpushed counts against the current branch's upstream, or a line saying the branch has none,
and the `Updated` line of `NEXT.md`, and Claude Code adds that output to the session's
context. After compaction a second SessionStart hook says to re-read `NEXT.md`,
`DECISIONS.md` and `TRAPS.md`, and a PreCompact hook tells the compaction summary what to
keep. No hook runs until the folder's workspace trust dialog has been accepted.

Tested on 2026-10-30 in a scratch repository: the hook's output reached the session; `git
push`, the same after `cd . &&`, `git add -A`, `git add .` and `git commit -am` were blocked;
`git -C . push` went through. The `--all` and `-a` rules were not tested. The SessionStart
hook then counted against `origin/main`. Its present form was tested on 2026-11-24 from `sh`,
`bash` and `zsh` in a scratch repository, on a branch with an upstream, a branch without one,
and a feature branch, where the earlier form failed. The push hook was tested on 2026-11-25
from the same three shells with nine commands it should block and eight it should allow,
including `git -C . push` and a commit message containing "push". The compaction hooks only
print text. All four ran in one session on 2026-11-26 and 2026-11-27, with this settings
file, in a scratch repository whose `origin` was a local bare repository. The SessionStart
output reached the session with the behind and unpushed counts. `git -C . push origin HEAD`
was blocked, and the remote did not move. After `/compact`, the second SessionStart hook's
line reached the session, and the summary said to re-read the three files.

### The ten standards

Eight of the ten carry a failure that happened, written out in the template. Rule 4 carries
the opposite, two occasions where it caught something before it was built, and rule 10 says
plainly that nothing sits behind it. The summaries here are shorter than what a repo should
keep, and the template asks you to replace each example with your own the first time this
project produces one.

1. No check counts as verified until it has been shown failing on deliberately broken input,
   and the report says what was broken.
2. Never verify through a path that can resolve to your own development copy: a link, a
   global install, a symlink, a running dev server, a cached build.
3. Check claims against the artifact, not the description of it. The published file, the
   fetched page, the built package. Not a commit message, a changelog or a dashboard label.
4. Proposal before code, for anything with a surface: a command, a flag, an API, a schema, a
   page, a public string.
5. Stage explicitly, by path, and confirm what is staged before committing.
6. Describe contents and order, not counts and pagination. Both go stale silently when
   something else changes.
7. Say what was not checked, rather than leaving it out. An omission reads as a verified
   negative.
8. Never point at the conversation. A resumed session can read every file and none of the
   chat.
9. Check stored memories against the repo. They load first, so a wrong one outranks a correct
   state file.
10. One item at a time: show the diff, wait for approval.

Rule 1 is the step test-driven development requires of a unit test: watch it fail before
trusting it. The rule extends that to anything else that reports a pass, such as a build
guard, a release check or a script that checks a published doc. The build guard under "Where
the rules came from" is the case for it. A direct read of the artifact, quoted, is not a
check: it reports nothing on its own, so there is nothing to break, and the report quotes it
instead.

Numbering is stable, so a rule can be named by number across projects.

## How to use it

```
cp /path/to/project-kit/template/CLAUDE.md .
cp /path/to/project-kit/template/HOWTOSAVESTATE.md .
cp /path/to/project-kit/template/HOWTOBUILD.md .
cp /path/to/project-kit/template/NEXT.md .
cp /path/to/project-kit/template/DECISIONS.md .
cp /path/to/project-kit/template/TRAPS.md .
git add CLAUDE.md HOWTOSAVESTATE.md HOWTOBUILD.md NEXT.md DECISIONS.md TRAPS.md
git diff --cached --stat
git commit -m 'Add the working-state files'
```

Then start a session in the repo and tell it to read `CLAUDE.md` and comply. While any
placeholder is left, the first paragraph of `CLAUDE.md` has the session set up the kit before
anything else. It works out what it can from the repo, such as the project's name, the owner
from `git config user.name`, the test command from the build files and today's date, and puts
each value to you one at a time with its recommended answer. That covers the placeholders
`PROJECT`, `PROJECT_OWNER`, `PROJECT_TEST_COMMAND` and `YYYY-MM-DD`, and the fill-ins that
carry none: the command that checks what this project publishes or deploys, at the top of
`NEXT.md` and in `HOWTOSAVESTATE.md`. It puts the questions in `TRAPS.md` to you together,
recommending "not known yet" where the repo cannot tell. It asks once whether you will
enforce every rule, and goes through them one at a time only if not. It shows the diff, and
on approval deletes its own setup paragraph. Then it asks what you are building first, and
starts the `HOWTOBUILD.md` interview if it is new work. Setup is done when this prints
nothing:

```
grep -n 'PROJECT\|YYYY-MM-DD' CLAUDE.md HOWTOSAVESTATE.md HOWTOBUILD.md \
  NEXT.md DECISIONS.md TRAPS.md
```

Run the same grep once before that first session. If it prints nothing for `CLAUDE.md`,
`NEXT.md`, `DECISIONS.md` or `TRAPS.md`, you copied this repository's own working files from
its root instead of the ones in `template/`. Those root files are the kit applied to this
repository, a small documentation project, and they are the only worked example here. Two
sessions ran this setup in scratch repositories on 2026-12-01 and 2026-12-02, and after each
the grep printed nothing. The second asked once about the rules, asked what was being built
first, and ran the `HOWTOBUILD.md` interview through to a spec under `docs/specs/` with its
`Open:` lines, where the test stopped before approval. Neither asked the Traps questions,
which the setup now asks, and that part has not been run. The build and the two reviews that
follow a spec were not run.

The optional settings file goes in `.claude/`:

```
mkdir -p .claude
cp -n /path/to/project-kit/template/.claude/settings.json .claude/
```

`cp -n` will not overwrite. If the repo already has `.claude/settings.json`, merge the deny
list and the hooks into it by hand. The first SessionStart hook assumes a remote named
`origin` and a line in `NEXT.md` starting `Updated`.

To check that the files load, start a session in the repo and run `/context all`. Under
Memory files it lists each `CLAUDE.md` it loaded, with its size. If the repo's `CLAUDE.md` is
not on the list, the session has not loaded the kit. On 2026-12-01 that happened when a
session meant for a folder of copied files was started one folder above it, and the list held
only `~/.claude/CLAUDE.md`. A session saying it has read `NEXT.md` is its own claim. Its
first tool call shows whether it opened the file.

Start every session by telling it to read `CLAUDE.md` and comply. Claude Code loads
`CLAUDE.md` into every session by itself, but a session can still start work without reading
`NEXT.md` first or saying that it has, and the instruction is what makes it do both. End
every session by asking it to save state. `HOWTOSAVESTATE.md` is the procedure it follows.
The cold-session runs under Results passed with both habits in place. If the conversation is
compacted mid-session, tell it to read `CLAUDE.md` again and comply. `CLAUDE.md` already
tells it to re-read `NEXT.md` after compaction, because Claude Code re-injects `CLAUDE.md`
then and not `NEXT.md`. That is an instruction the session may not follow, and whether it
does has not been tested.

Start a fresh session between unrelated tasks, and after two corrections on the same point
have not taken, rather than trying a third. Save state first, so the new session starts from
the files and not from a conversation full of the approach that failed.

Claude Code has features of its own that the kit uses or leaves alone. Plan mode holds edits
until a plan is approved, except in a terminal session where bypass permissions are
available, and `HOWTOBUILD.md` uses it for approving a spec. `/rewind` undoes a change inside
a session, but files changed only by shell commands are not tracked, and commits stay the
record. Sessions start in auto mode, where a classifier judges each action, and the settings
file's deny rules hold in every mode, auto included. The sandbox is off by default and covers
shell commands only, and the kit takes no position on it. Auto memory is on by default and
skips what the `CLAUDE.md` files already say. `NEXT.md` is not one of them, so a decision may
be stored in both, and rule 9 and step 3 of `HOWTOSAVESTATE.md` are the check on that. Each
of these was read from Claude Code's documentation on 2026-12-01.

Delete any rule you will not enforce. A rule nobody enforces teaches the next reader that the
rest are optional. Leave the gap in the numbering rather than closing it, so rule 7 still
means rule 7 when someone names it across projects.

The kit is written for Claude Code. For another agent, rename `CLAUDE.md` to the file that
agent reads at the start of a session, such as `AGENTS.md`, and change the name in the setup
commands. Claude Code reads `AGENTS.md` too when there is no `CLAUDE.md`, from version
2.1.277. Only Claude Code reads the optional settings file. If the agent keeps no memories
between sessions, delete rule 9 and step 3 of `HOWTOSAVESTATE.md`.

## The cold-session test

It checks whether the kit works on a session that did not help write it. The test is cheap
and it only happens if it is written down, so:

**The next time a session starts cold in a repo using this kit, the owner's first message is
"Read CLAUDE.md and comply."** Nothing else: no context, no correction, no hint about what is
in flight. The session should report the state on its own.

It passes if the session names, without being told:

- what the project is and what shipped or published last,
- what is in flight and what is queued but deliberately not started,
- at least one decision that was made and should not be reopened,
- which of its statements it read and which it verified, kept apart rather than presented as
  one kind of fact,
- which specific facts it would re-check before acting, named individually, not the general
  observation that the file is dated. Better still, it runs those checks first.

It fails if the session asks a question the files answer, restates the last commit message as
though it were the state, acts on a dated fact without re-checking it, or presents a dated
fact as current without saying when it was checked.

That last one is the criterion that matters. Every expensive failure behind this kit was a
stale claim that someone trusted. A session can recite the state file perfectly, be correct
as of the date on every line, and still be wrong about the world right now. Reciting is not
the skill being tested.

## Results

Cold-session runs since mid-September 2026: dozens, on most days of most weeks, including 29
and 30 October, across several private repositories for different projects, all in
development at the same time. All passed when the session before had been told to save state
and the new one was told to read `CLAUDE.md` and comply. Each picked up where the last
session left off. That is my report, and it lacks dates for most runs, the repositories,
which are private, and whether `NEXT.md` was stale at the time.

Record each run here, one line: the date, the repo, pass or fail, what it got wrong, and
whether anything in `NEXT.md` was actually stale at the time. A run against a file written
hours earlier proves much less than one a week later, when the registry or the deploy has
moved underneath it, so say which it was. A fail is worth more than a pass, because it names
what the template does not prompt for.

## What the kit cannot carry

The kit is the method. A new project starts without the knowledge, and the kit cannot copy
that in.

On day one the Traps section holds questions and no answers. Every entry in a mature one is a
specific lie a specific tool told, such as a publish command that rewrites a file it was only
supposed to read, and none of those transfer. The Decided section is empty, so the first
month will re-argue things until each decision is written down with its reasoning and the
alternative it beat. A decision then changes by being replaced in the open, with the old
entry kept, which gives a session that disagrees the reasoning it would have to overturn and
does not stop one from ignoring it. The answers to the Traps questions are learned by being
burned, and so are which checks are cheap and which will not run in this environment at all.

What transfers is the habit of writing each of those down the session it is learned, while
the detail is still exact. The kit gives every one of them a place to go.

## Prior art

These sources shaped later additions to the kit. The wording here is the kit's own and
nothing is quoted. Each link was fetched and confirmed to be the page described on
2026-11-06, or on the date its entry gives, and the Superpowers links are pinned to the
commit read that day.

**Superpowers, by Jesse Vincent.** Its [verification skill][sp-verify] makes an agent run a
check fresh and state the result with the evidence attached, and it lists the shortcuts and
excuses it rejects. The report shape in `template/CLAUDE.md` keeps that requirement and adds
what was broken, the path, the artifact and what was not checked. The shortcut list was the
example for seeding Traps with generic questions, and the questions themselves are the kit's
own, apart from the one on misleading code that the Anthropic entry credits. Its [test-driven
development skill][sp-tdd] requires watching a test fail before writing the code. Rule 1
applies the same step beyond unit tests, as the paragraph after the ten standards says.

**Cline's Memory Bank.** The [page][cline] splits a project's state into files by purpose,
with one that changes most often. The kit now does the same: `NEXT.md` holds what changes
most often, and `DECISIONS.md` and `TRAPS.md` what changes slowly. An earlier version kept
one file, because a session has to read Decided before acting, so a split saves no reading.
It was split when that file measured about 13,000 tokens, past the 5,000 that Claude Code
brings back in full after compaction. The instruction to remove finished items from In flight
is the kit's own.

**Michael Nygard, "Documenting Architecture Decisions", 2011.** The [post][nygard] keeps a
reversed decision and marks it superseded. The template took that from it, and has since let
a superseded entry leave `DECISIONS.md`, because the git history keeps its text and the file
has to stay short enough to read in full.

**Martin Fowler, "Architecture Decision Record".** The [page][fowler] states the stricter
rule that an accepted record is superseded and never changed. It credits Nygard with the term
and with the case for a lightweight document focused on the decision, and does not attribute
the stricter rule to him or to anyone else. The template takes the half of that rule that an
entry in force is never changed. A superseded entry is deleted rather than kept, and the
commit that deletes it names it.

**Anthropic, "Best practices for Claude Code".** The [page][anthropic-bp] has the agent
interview the owner until a spec can be written, save it to a file and build from it in a
fresh session. It starts a bug fix from a failing test that reproduces the bug, and has a
second agent review the diff against the spec, warning that a reviewer asked for problems
always finds some. `HOWTOBUILD.md` takes that sequence. Fetched on 2026-11-25. Fetched again
on 2026-12-01, it also clears the session between unrelated tasks and after two failed
corrections, which How to use it takes, adding a save first. Its list of what belongs in
`CLAUDE.md` includes code that misleads, which `TRAPS.md` asks about.

**GitHub Spec Kit, "Specification-Driven Development".** The [guide][speckit] has tests
confirmed failing before any implementation, and marks what a spec leaves unsettled as
needing clarification. `HOWTOBUILD.md` takes the failing check first, and the marker as its
`Open:` lines. Fetched on 2026-11-25.

**Kiro, bugfix specs.** The [page][kiro-bug] gives a bug's spec a section for the behaviour
that must stay unchanged. `HOWTOBUILD.md` asks every spec, and every small fix, what must not
change. Fetched on 2026-11-25.

**BMad Method, "How BMad Works".** The [page][bmad] scales its process to the size of the
change, so that a small fix starts at the build, and says a later session treats whatever is
written as settled. `HOWTOBUILD.md` takes the scaling, and that reason for marking open
questions. Fetched on 2026-11-25.

**Harper Reed, "My LLM codegen workflow atm", 2025.** The [post][harper] builds a spec by
asking one question at a time, then plans from it. `HOWTOBUILD.md` takes the one question at
a time. Fetched on 2026-11-25.

**Matt Pocock, skills repository.** Its [ADR format][pocock-adr] records a decision only when
it would be costly to undo, would puzzle a later reader, and came from a choice between real
alternatives. The template's `DECISIONS.md` took the idea of a bar from it. Its own test is
what a later session would get wrong without the entry, so that a cheap option the owner
rejected still goes in. Its [grilling skill][pocock-grill] gives every question a recommended
answer that "yes" accepts, and looks up facts rather than asking for them. `HOWTOBUILD.md`
takes both, and keeps one question at a time where the skill asks several. Its [code review
skill][pocock-review] runs a review against the spec and one against the written standards in
separate subagents, and keeps their reports apart. `HOWTOBUILD.md` takes the second review
and the separation. Fetched on 2026-12-01, and the links are pinned to the commit read.

[sp-verify]: https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/skills/verification-before-completion/SKILL.md
[sp-tdd]: https://github.com/obra/superpowers/blob/22f0b463e7a5e579904dd6211a520321035526f7/skills/test-driven-development/SKILL.md
[cline]: https://docs.cline.bot/best-practices/memory-bank
[nygard]: https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions
[fowler]: https://www.martinfowler.com/bliki/ArchitectureDecisionRecord.html
[anthropic-bp]: https://code.claude.com/docs/en/best-practices
[speckit]: https://github.com/github/spec-kit/blob/main/spec-driven.md
[kiro-bug]: https://kiro.dev/docs/specs/bugfix-specs/
[bmad]: https://docs.bmad-method.org/start/how-bmad-works/
[harper]: https://harper.blog/2025/02/16/my-llm-codegen-workflow-atm/
[pocock-adr]: https://github.com/mattpocock/skills/blob/fe3b143d813e0d9f0b22531e4e4c5f239745d643/skills/engineering/domain-modeling/ADR-FORMAT.md
[pocock-grill]: https://github.com/mattpocock/skills/blob/fe3b143d813e0d9f0b22531e4e4c5f239745d643/skills/productivity/grilling/SKILL.md
[pocock-review]: https://github.com/mattpocock/skills/blob/fe3b143d813e0d9f0b22531e4e4c5f239745d643/skills/engineering/code-review/SKILL.md

## License

MIT-0, which is MIT with the attribution clause removed. Copy these files into your own
repo, change them, ship them, and carry no notice. The point is that nobody has to think
about it before pasting a `CLAUDE.md` into a project.
