# project-kit

Get the files at [github.com/fbonds/project-kit](https://github.com/fbonds/project-kit).

For solo developers, not teams.

**#DeClaude.** On `agy-update` (2026-12-29), the template targets Antigravity CLI alone.
`template/CLAUDE.md` became `template/AGENTS.md`, with `Writing` kept at the end.
`template/HOWTOBUILD.md` and `template/HOWTOSAVESTATE.md` moved into `.agents/skills/`
alongside a new `resume` skill. `template/.claude/settings.json` was replaced by optional
zero-dependency hooks under `.agents/hooks.json` and `.agents/hooks/`. Rule 9 and
`save-state` now check `~/.gemini/config/` and cross-session notes. `NEXT.md` drops the
Claude Code compaction token rule. This repository's own root files remain on `CLAUDE.md`
during this branch, and the previous Claude Code template stays in git history.

You can build real software with an AI agent now. You can also lose a week to an agent that
says "done and verified" about something that was never checked.

project-kit is a small set of Markdown files and optional Antigravity CLI hooks. You copy
them into your repo, and your agent starts working like it has a release checklist and a long
memory. Nothing to install. Nothing to learn but two sentences.

Every session starts by telling you where things stand. You type "Read AGENTS.md and comply,"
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
hook blocks the usual commands that break both rules, and a startup hook shows the agent how
the branch stands against the remote before it opens your notes.

Your traps get written down once. Most projects have a dashboard that lags or a cache that
lies. The kit asks about them on day one, and logs each new one the session it bites you.

Your project isn't trapped in a chat window. The working state lives in files in the repo.
Switch machines, hand it to a friend, come back in a month. The repo knows where you were.

The prose gets better too. There's a writing section that steers the agent away from the
phrases that make text sound machine-written, so your README stops sounding like a brochure.

Delete any rule you won't enforce. Keep the rest.

Copy the template files into whatever you're building today, fill in the placeholders, start
your next session with "Read AGENTS.md and comply," and watch what it tells you.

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

In `template/`: root Markdown files, skills under `.agents/skills/`, and optional hooks
under `.agents/`.

**`AGENTS.md`** is discovered by Antigravity CLI from the working directory up to the repo
root and loaded on every session. It stays well under Antigravity's 24,000-byte per-file
rule cap (and shares a 20,000-token aggregate rules budget with global rules). Until the
placeholders are filled in, it opens with a paragraph that has the first session set up the
kit, and deletes itself when setup is done. It says to read `NEXT.md`, `DECISIONS.md` and
`TRAPS.md` before proposing anything, to treat their facts as dated, and to read all three
again after compaction because Antigravity has no `PreCompact` hook or `SessionStart`
`compact` matcher. It then holds the ten standards in full, each with its reason. Next is a
short shape for reporting a check. Below that sit the working rules: how to work, confirm
which repo you are in before acting, do not guess, and do not start queued work unprompted.
How to work includes saving state and starting a fresh session between unrelated tasks and
after two failed corrections. The writing section comes last, so it can be deleted without
anything else with it. The writing rules are preferences rather than checks, which is why
they are kept out of the standards.

**`.agents/skills/resume/SKILL.md`** is the session-start checklist: confirm the directory
and branch, read `NEXT.md`, `DECISIONS.md` and `TRAPS.md`, re-check the moving parts from
`NEXT.md`, check `~/.gemini/config/` and any cross-session notes, and report state before
editing anything.

**`.agents/skills/save-state/SKILL.md`** is the end-of-session procedure. Check the
external world now and record each fact with its date and method. Report when Antigravity's
sandbox blocks network checks. Write the results into the state files. Check global config
(`~/.gemini/config/`) and any cross-session notes against the repo, because they load
before any file does and a stale note outranks a correct state file. Commit only when asked,
and report what could not be verified. It also holds the index of what every file in the
repo is for, which is what stops a document written on Tuesday from being invisible by
Friday.

**`.agents/skills/build/SKILL.md`** is the procedure for new work. The agent asks one
question at a time, each with its recommended answer, until it can write a spec: what should
be true, what must not change, what is out of scope, the checks, small tasks, and anything
still open, marked as open. The owner approves the spec before any code (`/plan` can carry
this step; whether `--mode plan` hard-blocks edits was not tested). A fresh session builds
it a task at a time, each from a check shown failing first, and work of more than one task
gets two separate reviews via `invoke_subagent` with `TypeName: "research"`, one against the
spec and one against the standards. Because `research` subagents are read-only and cannot
run commands or tests, give them the diff and command output to inspect. A small fix keeps
only what must not change, a failing check first, and a run of the whole suite. `AGENTS.md`
names the command that runs the tests.

**`NEXT.md`** is the working state, and the only file that answers "where were we". The
template ships with its sections holding only instructions. The sections are In flight,
Queued, a section answering committed, pushed and released as three separate questions, and
Open. At the top is a block saying every fact below is dated, with the commands that re-check
the moving parts. It asks to be kept under 2,000 words by `wc -w`, so it stays cheap to read
in full at session start and after compaction.

**`DECISIONS.md`** holds what was decided and ruled out, with the reasons, and **`TRAPS.md`**
what has cost time before. A session reads both at the start, after `NEXT.md`. They change
slowly, so they are kept apart from the working state to keep each file short. `TRAPS.md`
ships with questions to answer and the rule for when a trap leaves, and `DECISIONS.md`
empty, with the bar an entry has to clear and the rule for changing a decision.

**`.agents/hooks.json`**, **`.agents/hooks/session-check.sh`** and
**`.agents/hooks/guard-git.sh`** are optional. `guard-git.sh` uses only POSIX `sh`, `awk`
and `grep`. `session-check.sh` uses `sh`, `awk`, `sed`, `tr` and `git`. Antigravity's
workspace `PreToolUse` hooks **fail open** on non-zero exit, missing binary, timeout or
invalid JSON, so `guard-git.sh` emits strict protojson `{"decision":"deny","reason":"..."}`
and exits `0` to block a command. For allowed commands it emits `{}` instead of explicitly
setting `"decision":"allow"`. Antigravity's hook docs say `decision` defaults to `"allow"`
and do not confirm whether `{}` preserves permission prompts; live behavior in `agy` was not
tested. Antigravity has no separate `permissions.deny` layer, so `guard-git.sh` covers `git
push` (including quoted `-C`, escaped spaces, `-c key="val with spaces"`, `--git-dir`,
`--work-tree` and line continuations), `git add -A`, combined short flags with `A`, `--all`,
`.` and `./`, and `git commit -a`, `-am` (including attached quotes) and `--all`.

`guard-git.sh` uses a small brace-depth `awk` scanner to read `toolCall.args.CommandLine`
rather than grepping raw stdin. It is not a full JSON parser, so a literal `"toolCall": {`
inside an earlier string field could confuse it, and it does not decode `\uXXXX` escapes. It
still misses git aliases and wrapper scripts. It also matches quoted or unquoted
non-command text inside `CommandLine`, such as a commit message or `echo` mentioning `git
push`.

`session-check.sh` runs on `SessionStart`. Antigravity runs hook commands inside `.agents/`,
so the script reads top-level `cwd` from stdin JSON and falls back to `..` when absent. It
tries `GIT_TERMINAL_PROMPT=0 git fetch -q origin` and prints `git status -sb`. It prints the
behind and unpushed counts against `'@{upstream}'`, or says the branch has no upstream. It
resolves the repo root via `git rev-parse --show-toplevel`, reads the `Updated` line from
`NEXT.md`, strips control characters (including ANSI color sequences), and returns the JSON
`injectSteps` payload.

Tested on 2026-12-29 against the installed files under `template/.agents/` with a scratch
script, `jq`, and temporary git repositories. `guard-git.sh` passed 43 cases (29 blocked, 14
allowed including `git add .gitignore`, `git add ./foo.txt`, `git commit --amend`,
`lastUserInput` decoys, missing `args`, `CommandLine` outside `args`, and empty or malformed
JSON). Against a broken guard that always printed `{}`, the script failed 29 cases and
exited `1`. Against a broken guard that always denied, it failed 14 cases and exited `1`.
`session-check.sh` passed with an upstream (`0` behind, `1` unpushed), quote and backslash
escaping in `NEXT.md`, `color.status=always` ANSI output, a subdirectory `cwd`, a fake `cwd`
in `lastUserInput`, and a branch with no upstream. Against a broken script emitting `{bad`,
`jq -e` failed with exit `5`. `template/.agents/hooks.json` passed `jq empty`, and a broken
copy `{bad` failed `jq empty` with exit `5`. Live execution inside Antigravity CLI's own hook
runner was not tested. Antigravity has no `PreCompact` hook or `SessionStart` `compact`
matcher.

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
9. Check global config and cross-session notes against the repo. They load first, so a wrong
   note outranks a correct state file.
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
cp /path/to/project-kit/template/AGENTS.md .
cp /path/to/project-kit/template/NEXT.md .
cp /path/to/project-kit/template/DECISIONS.md .
cp /path/to/project-kit/template/TRAPS.md .
mkdir -p .agents
cp -r /path/to/project-kit/template/.agents/skills .agents/
git add AGENTS.md NEXT.md DECISIONS.md TRAPS.md .agents/skills
git diff --cached --stat
git commit -m 'Add the working-state files'
```

Then start a session in the repo and tell it to read `AGENTS.md` and comply. While any
placeholder is left, the first paragraph of `AGENTS.md` has the session set up the kit before
anything else. It works out what it can from the repo, such as the project's name, the owner
from `git config user.name`, the test command from the build files and today's date, and puts
each value to you one at a time with its recommended answer. That covers the placeholders
`PROJECT`, `PROJECT_OWNER`, `PROJECT_TEST_COMMAND` and `YYYY-MM-DD`, and the fill-ins that
carry none: the command that checks what this project publishes or deploys, at the top of
`NEXT.md` and in `.agents/skills/save-state/SKILL.md`, and the project's own files list in
`save-state/SKILL.md`. It puts the questions in `TRAPS.md`
to you together, recommending "not known yet" where the repo cannot tell. It asks once
whether you will enforce every rule, and goes through them one at a time only if not. It
shows the diff, and on approval deletes its own setup paragraph. Then it asks what you are
building first, and starts the `.agents/skills/build/SKILL.md` interview if it is new work.
Setup is done when this prints nothing:

```
grep -n 'PROJECT\|YYYY-MM-DD' AGENTS.md NEXT.md DECISIONS.md TRAPS.md \
  .agents/skills/*/SKILL.md
```

Run the same grep once before that first session. If it prints nothing for `NEXT.md`,
`DECISIONS.md` or `TRAPS.md`, you copied this repository's own working files from its root
instead of the ones in `template/`. Those root files are this repository on its original
Claude Code layout, a small documentation project, and they are the only worked example here.

The optional hooks go in `.agents/`:

```
mkdir -p .agents/hooks
cp -n /path/to/project-kit/template/.agents/hooks.json .agents/
cp -n /path/to/project-kit/template/.agents/hooks/guard-git.sh .agents/hooks/
cp -n /path/to/project-kit/template/.agents/hooks/session-check.sh .agents/hooks/
chmod +x .agents/hooks/guard-git.sh .agents/hooks/session-check.sh
```

`cp -n` will not overwrite. If the repo already has `.agents/hooks.json`, merge the
`session-check` and `guard-git` entries into it by hand. `session-check.sh` assumes a
remote named `origin` and a line in `NEXT.md` starting `Updated`.

No live Antigravity command comparable to Claude Code's `/context all` was tested here to
confirm that `AGENTS.md` and the skills loaded. A session saying it has read `NEXT.md` is
its own claim; its first tool call shows whether it opened the file.

Start every session by telling it to read `AGENTS.md` and comply. End every session by
asking it to save state (`.agents/skills/save-state/SKILL.md` or `/save-state`). If the
conversation is compacted mid-session, tell it to read `AGENTS.md` again and comply, and to
re-read `NEXT.md`, `DECISIONS.md` and `TRAPS.md`.

Start a fresh session between unrelated tasks, and after two corrections on the same point
have not taken, rather than trying a third. Save state first, so the new session starts from
the files and not from a conversation full of the approach that failed.

Antigravity CLI features this template uses or notes. `run_command` runs in a terminal
sandbox by default (no network access and no writes outside the workspace and scratch
directories) unless the user approves bypassing it. Remote git checks and live site checks
may ask for approval. `/plan` can carry spec approval; whether `--mode plan` hard-blocks
edits was not tested. `invoke_subagent` with `TypeName: "research"` gives a read-only
reviewer with a separate context, but it cannot run commands or tests. Global config loads
from `~/.gemini/config/`, and rule 9 and step 3 of `save-state` check it against the repo.
Workspace `PreToolUse` hooks fail open. Antigravity has no `PreCompact` hook, no
`SessionStart` `compact` matcher, and no `permissions.deny` layer. Each was read from
Antigravity CLI's built-in docs on 2026-12-29.

Delete any rule you will not enforce. A rule nobody enforces teaches the next reader that the
rest are optional. Leave the gap in the numbering rather than closing it, so rule 7 still
means rule 7 when someone names it across projects.

The template is written for Antigravity CLI. For another agent, rename `AGENTS.md` to the
file that agent reads at the start of a session, and drop `.agents/` if the agent does not
read Antigravity skills or hooks. If the agent keeps no memories or global notes about your
repos, delete rule 9 and step 3 of `.agents/skills/save-state/SKILL.md`. The previous Claude
Code template (including `.claude/settings.json` and its test notes) remains in git history.

## The cold-session test

It checks whether the kit works on a session that did not help write it. The test is cheap
and it only happens if it is written down, so:

**The next time a session starts cold in a repo using this kit, the owner's first message is
"Read AGENTS.md and comply."** Nothing else: no context, no correction, no hint about what is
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

Cold-session runs since mid-September 2026 (using the earlier Claude Code template): dozens,
on most days of most weeks, including 29 and 30 October, across several private repositories
for different projects, all in development at the same time. All passed when the session
before had been told to save state and the new one was told to read `CLAUDE.md` and comply.
Each picked up where the last session left off. That is my report, and it lacks dates for
most runs, the repositories, which are private, and whether `NEXT.md` was stale at the time.

No cold-session runs on the Antigravity CLI template are recorded here yet.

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
excuses it rejects. The report shape in `template/AGENTS.md` keeps that requirement and adds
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
always finds some. `.agents/skills/build/SKILL.md` takes that sequence. Fetched on
2026-11-25. Fetched again on 2026-12-01, it also clears the session between unrelated tasks
and after two failed corrections, which How to use it takes, adding a save first. Its list of
what belongs in `CLAUDE.md` includes code that misleads, which `TRAPS.md` asks about.

**GitHub Spec Kit, "Specification-Driven Development".** The [guide][speckit] has tests
confirmed failing before any implementation, and marks what a spec leaves unsettled as
needing clarification. `.agents/skills/build/SKILL.md` takes the failing check first, and
the marker as its `Open:` lines. Fetched on 2026-11-25.

**Kiro, bugfix specs.** The [page][kiro-bug] gives a bug's spec a section for the behaviour
that must stay unchanged. `.agents/skills/build/SKILL.md` asks every spec, and every small
fix, what must not change. Fetched on 2026-11-25.

**BMad Method, "How BMad Works".** The [page][bmad] scales its process to the size of the
change, so that a small fix starts at the build, and says a later session treats whatever is
written as settled. `.agents/skills/build/SKILL.md` takes the scaling, and that reason for
marking open questions. Fetched on 2026-11-25.

**Harper Reed, "My LLM codegen workflow atm", 2025.** The [post][harper] builds a spec by
asking one question at a time, then plans from it. `.agents/skills/build/SKILL.md` takes the
one question at a time. Fetched on 2026-11-25.

**Matt Pocock, skills repository.** Its [ADR format][pocock-adr] records a decision only when
it would be costly to undo, would puzzle a later reader, and came from a choice between real
alternatives. The template's `DECISIONS.md` took the idea of a bar from it. Its own test is
what a later session would get wrong without the entry, so that a cheap option the owner
rejected still goes in. Its [grilling skill][pocock-grill] gives every question a recommended
answer that "yes" accepts, and looks up facts rather than asking for them.
`.agents/skills/build/SKILL.md` takes both, and keeps one question at a time where the skill
asks several. Its [code review skill][pocock-review] runs a review against the spec and one
against the written standards in separate subagents, and keeps their reports apart.
`.agents/skills/build/SKILL.md` takes the second review and the separation. Fetched on
2026-12-01, and the links are pinned to the commit read.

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
about it before pasting an `AGENTS.md` into a project.
