# Version 2 plan

The gaps the version 2 overhaul works through, on the `version2` branch. This file is edited
as gaps close, unlike the rest of `docs/`, which is a record. It was moved here from
`NEXT.md` on 2026-11-23, unchanged. In the gap text, "this file" means `NEXT.md`, and
"Decided" is now in `DECISIONS.md`.

**The version 2 overhaul, on the `version2` branch** (from 2026-11-21). The decision is under
Decided, "project-kit is the owner's personal methodology". The first seven gaps below were
found on 2026-11-18. On 2026-11-23 a research agent re-read the nine sources from their live
pages against gaps 1 to 8. Its report, with exact quotations and URLs, is
`docs/research-2026-11-23-sources.md`, and its header says which quotations were checked.
Gaps 9 to 17 come from that report. Gaps found during the work are added at the end with
their date.

1. Nothing in the kit covered building (found 2026-11-18, closed 2026-11-25).
   `template/HOWTOBUILD.md` (`094b894`) takes new work from an interview to an approved spec
   under `docs/specs/`, then to small tasks built in a fresh session, each starting from a
   check shown failing, with a review for multi-task work and a lighter path for small
   fixes. The README credits its sources (`c45bb4c`). Untested: it has not been used on real
   work, so whether it helps is not known.
2. Almost all of it was prose that Claude may decide does not apply (found 2026-11-18,
   closed 2026-11-30). Anthropic's best-practices page was read as saying that `CLAUDE.md`
   holds guidelines Claude may set aside, and that what must happen every time belongs in a
   hook, a deny rule or a managed setting. Under the Decided entry "Hooks enforce only rules
   with no exceptions" (`81796f7`), `template/.claude/settings.json` (`f991e94`) adds a
   PreToolUse hook that blocks a push, a SessionStart hook after compaction that says to
   re-read the three state files, and a PreCompact hook that tells the summary what to keep.
   Stop and SessionEnd hooks were rejected for the reasons in that entry, so both daily
   habits, "Read CLAUDE.md and comply" and "save state", still depend on the owner typing
   them. All four hooks ran in one session on 2026-11-26 and 2026-11-27, as the README
   records (`7369b42`).
3. The examples come from one project's release engineering, and the Traps questions, now in
   `template/TRAPS.md`, ask only about publishing: dashboards, registries, caches (partly
   closed 2026-11-25, closed 2026-12-01). `HOWTOBUILD.md` covers a fix that passes its own
   check and breaks something else, by asking every spec and small fix what must not change.
   `template/TRAPS.md` now asks which feature works only with what is on the developer's
   machine, and which code misleads. Examples from outside release engineering were not
   added: the template asks each project to replace the examples with its own failures, and
   an invented one would carry no failure behind it. The original gap also said a new builder
   may not recognise the release examples. That part was written for a reader who does not
   build, and is dropped.
4. The gap that approving a diff is a formality is dropped, because it was written for a
   reader who does not read diffs (closed 2026-12-01). What stayed was the tension it found:
   rule 10 asks for diff approval, and the README said "You can audit your agent without
   reading a line of code." That paragraph now says a check is audited by reading its
   report, and that changes come one diff at a time, each approved before the next
   (`2a9ac04`).
5. There is no measured evidence (closed 2026-12-01 as not taken, owner's decision). The
   README's Results are the owner's account of runs in private repositories. The 2026-11-18
   reading found no measured evidence for any of the nine sources either. The harness
   designed in github.com/fbonds/project-kit-harness was rejected for budget, as Decided
   records, and the owner tests the kit by using it.
6. The state file had no size limit (found 2026-11-18, closed 2026-11-24). Root `NEXT.md`
   measured about 13,000 tokens on 2026-11-23, against the 5,000 above which Claude Code
   brings a file back after compaction as a path only. It was split into `NEXT.md`,
   `DECISIONS.md` and `TRAPS.md` (`9d524e0`), the template followed (`127e5fc`), and the
   template's `NEXT.md` has a 2,000-word limit (`d122ebf`). To measure a file, copy it as the
   only `CLAUDE.md` in a new folder under the home directory, start a session there, and read
   its line in `/context all`. A copy under `/private/tmp/claude-501` does not load. Up to
   three files load at once, as `CLAUDE.md`, `CLAUDE.local.md` and `.claude/CLAUDE.md`.
   `/context` calls its figures estimates. Measured on 2026-11-24 at `4032610`:
   `template/CLAUDE.md` 2.9k tokens for 1,600 words, `template/HOWTOSAVESTATE.md` 2.4k for
   1,345, and `template/NEXT.md` 898 for 475.
7. The kit does not use what Claude Code provides: plan mode, checkpoints and `/rewind`,
   sandboxing, and auto memory, which the kit treats only as something that goes stale
   (closed 2026-12-01). Willison argues that approving every command makes an agent much less
   effective and that the answer is a sandbox. The five pages were re-read on 2026-12-01, and
   the README's How to use it now says what the kit does with each, including auto mode. The
   kit still takes no position on the sandbox: Willison's case is against approving every
   command, and the kit's approval is of each diff, not each command. The same reading found
   that plan mode does not hold edits in a terminal session where bypass permissions are
   available, and `HOWTOBUILD.md` now says so.
8. The re-check assumed `main` (found 2026-11-21, closed 2026-11-24). The re-check block,
   the Unpushed paragraph, the template's SessionStart hook, `template/NEXT.md` and
   `template/HOWTOSAVESTATE.md` all count the current branch against its upstream, and the
   README says so. The hook prints a line instead of a count on a branch with no upstream.
9. The deny rules stop only the usual spelling (found 2026-11-23, closed 2026-11-30). The
   README says so in How to use it. The permissions page names the alternative: a
   PreToolUse hook that inspects the full command text before it runs. The template has one
   (`f991e94`). It passed nine commands to block and eight to allow from three shells on
   2026-11-25, and blocked `git -C . push origin HEAD` in a session on 2026-11-26. It misses
   a git alias and a path in single quotes that contains a space, and the README says so.
10. `NEXT.md` did not survive compaction the way the root `CLAUDE.md` does (found
    2026-11-23, closed 2026-11-24). `CLAUDE.md`, which Claude Code re-injects after
    compaction, now tells the session to re-read `NEXT.md` then, here and in the template,
    and `NEXT.md` is kept under the size that comes back whole. On 2026-11-27 the
    template's SessionStart hook with no matcher ran after compaction, beside the one with
    the `compact` matcher. Still untested: whether a session follows the instruction, since
    no prompt was sent after that compaction.
11. Hooks do not run until the workspace trust dialog is accepted (found 2026-11-23, closed
    2026-11-30). The setup steps did not say that the SessionStart re-check is silent until
    then. The README's settings paragraph now says no hook runs until the dialog has been
    accepted (`f991e94`). Untested: no hook was run in a folder whose dialog had not been
    accepted.
12. Nothing checks that the instruction files loaded (found 2026-11-23, closed 2026-12-01).
    The kit asks Claude to say it has read `NEXT.md`, which is a claim. `/context all` lists
    the memory files that loaded, and the owner can run it. The README's How to use it now
    gives that check, with how it failed on 2026-12-01: a session started one folder above
    its files listed only `~/.claude/CLAUDE.md`.
13. No rule for when to start a fresh session (found 2026-11-23, partly closed 2026-11-25,
    closed 2026-12-01). `HOWTOBUILD.md` starts a fresh session for each build. The README's
    How to use it now starts one between unrelated tasks and after two corrections that did
    not take, as Anthropic's best practices advise, with a save state first.
14. No marker for an assumption written into a file (found 2026-11-23, partly closed
    2026-11-25, closed 2026-12-01). A spec under `HOWTOBUILD.md` marks what is unsettled
    with `Open:` lines. Step 2 of `HOWTOSAVESTATE.md` now asks for the same marker on
    anything assumed rather than settled in the state files.
15. No independent review step (found 2026-11-23, closed 2026-11-25). `HOWTOBUILD.md` has
    a second session or a subagent review multi-task work against its spec, for
    correctness. Untested. Gap 20 added a second review, against the standards.
16. The kit is written for `CLAUDE.md` only (found 2026-11-23, closed 2026-12-01 as already
    decided). Claude Code can read `AGENTS.md` as project instructions. The Decided entry
    "The kit stays written for Claude Code" covers this, and the README's How to use it
    says what to rename for an agent that reads another file (`973cf51`). Reopen it if the
    owner starts using a second tool.
17. Personal preferences may belong in `CLAUDE.local.md`, kept out of git (found 2026-11-23,
    closed 2026-12-01 as not taken, owner's decision). The report marks this as its own
    inference. It keeps one person's preferences out of a file a team shares, and the kit is
    for solo developers. Preferences that span projects go in the user's global
    `~/.claude/CLAUDE.md`, and the template's `CLAUDE.md` holds project rules.
18. No bar for what enters `DECISIONS.md` (found 2026-12-01, closed 2026-12-01). Gaps 18 to
    21 come from Matt Pocock's skills repository, github.com/mattpocock/skills, read at
    `fe3b143` on 2026-12-01 and not added to the research record. The template said what an
    entry holds and how it leaves, not what qualifies. That repository records a decision
    only when it is hard to reverse, surprising without context, and the result of a real
    trade-off. `template/DECISIONS.md` now has a bar of its own: an entry goes in when a
    later session would otherwise pitch a rejected option again, undo something deliberate,
    or break a constraint the files do not show. The Decided entry says why Pocock's bar was
    not taken as written. Not done: checking this repository's own entries against the bar.
19. The interview asks one question at a time (found 2026-12-01, closed 2026-12-01, owner's
    decision). `HOWTOBUILD.md` says why: each answer is about one thing, and the next
    question builds on it. That repository's `grilling` skill asks, in each round, every
    question whose prerequisites are settled, each with a recommended answer worded so that
    "yes" accepts it, and looks up facts rather than asking for them. The owner chose to
    keep one question at a time and take the other two: each question now carries a
    recommended answer, and the agent looks up what it can. Rounds of several questions
    were not taken.
20. No reviewer checks the diff against the ten standards (found 2026-12-01, closed
    2026-12-01). `HOWTOBUILD.md` asked its reviewer for gaps that affect correctness against
    the spec, and to skip style. That repository's `code-review` skill runs two reviewers in
    separate fresh subagents, one against the spec and one against the repository's written
    standards, and reports them side by side without merging, because a change can pass one
    and fail the other. `HOWTOBUILD.md` now has both reviews, read apart. Untested.
21. Three of the ten standards are headed as prohibitions (found 2026-12-01, closed
    2026-12-01 as not taken): rules 1, 2 and 8 in `template/CLAUDE.md`. That repository's
    `writing-for-agents` skill says a prohibition makes the forbidden behaviour more
    available, and to state the behaviour wanted instead, keeping a prohibition only for a
    hard guardrail and pairing it with the positive. That is the skill author's claim, and
    untested here. It waited on the harness to test it, and with the harness rejected,
    renaming three headings would rest on that claim alone and change what the README quotes.
22. `TRAPS.md` had no way for an entry to leave (found 2026-12-01, closed 2026-12-01). On
    2026-12-01 `/context` measured this repository's `TRAPS.md` at 4.9k tokens and
    `DECISIONS.md` at 4.8k, against the 5,000 that Claude Code brings back in full after
    compaction. `template/TRAPS.md` now says when a trap leaves, as the Decided entry
    records.
