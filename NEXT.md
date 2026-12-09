# Where we are

**This is project-kit's own working state, filled in for this repository. It is not the
template.** To use the kit in another repo, copy the files in `template/`.

> **Read this before acting on anything below.** Every fact in this file is dated and may
> be stale. It records what was true when it was checked, not what is true now. The owner
> pushes, and GitHub moves without a commit here to show it, so re-check first:
>
> ```sh
> git ls-remote --heads --tags origin                    # what GitHub actually has
> git fetch -q origin && git rev-list --left-right --count '@{upstream}...HEAD'   # current branch: left = behind, right = unpushed
> git status -sb
> gh api repos/fbonds/project-kit/activity --jq '.[] | [.timestamp, .activity_type, .after[0:7]] | @tsv' | head
> gh issue list --state all; gh pr list --state all
> ```
>
> The activity log gives push times. A commit's own timestamp is when it was made, not when
> it reached GitHub, and the two have already been confused once here.
>
> The end-of-session procedure is `template/HOWTOSAVESTATE.md`. Stored memories load before
> any file and go stale the same way: check them against the repo rather than trusting them.

Updated 2026-12-09. Working state for project-kit. `README.md` is the public argument and
the only documentation, and the GitHub Pages site renders it. `template/` is the kit
itself. `docs/` is the record of results, indexed in `docs/README.md`. There is no design
document. The version 2 plan is `docs/version2-plan.md`, and this file holds what is queued.

Two more files hold what changes slowly, and a session reads both at the start, after this
one: `DECISIONS.md`, what was decided and rejected, and `TRAPS.md`, this repository's
failures against the standards and the traps it has hit. After compaction, re-read this
file: Claude Code re-injects `CLAUDE.md` then, and not this file.

## In flight

Nothing. On 2026-12-09 the September review's three structural suggestions were closed as not
taken (`d4fe50b`), as Decided records, which leaves no long-standing open question. The owner
deleted every branch but `main`, locally and on GitHub. What remains untested is tested by
the owner using the kit on real work: the Traps questions in setup, and everything in
`HOWTOBUILD.md` after a spec.

Before that, rule 1 covers checks, not direct reads, under the Decided entry of that name,
closing the open question the owner raised on 2026-11-06. It was worked on the branch
`rule1-scope` from 2026-12-04. `DECISIONS.md` measured 5k tokens on 2026-12-04, so on
2026-12-07, with the owner's approval, four Decided entries were shortened to what is in
force, each pointing at `git show 69d2da0:DECISIONS.md` for the longer text, taking the file
to 2,192 words. `main` was fast-forwarded to `7c43c1f`, and the owner pushed it on
2026-12-08. The README's pitch and the GitHub description were re-read against the change and
need no change, by this session's reading; the owner may read the description more strictly.

The start-date fix before it was published: `208f0ff` changed the README to "since
mid-September 2026", the owner pushed `main` to `f981d17` on 2026-12-04, and Pages built
`f981d17` at 16:31:21 UTC. A cache-busted fetch of the live page found "since mid-September
2026" once and no "16 September".

The work before it, the first session setting up the kit, is merged and published. It was
worked on the branch `setup-prompt` from 2026-12-01, under the Decided entry "The first
session sets up the kit", and `main` was fast-forwarded to `bddb20f`, which the owner pushed
on 2026-12-02. The owner ran the setup in two scratch repositories, `~/setuptest-2026-12-01`
and `~/setuptest2-2026-12-01`, both since deleted. In both the grep printed nothing after
setup. The second ran the version with one question on the rules and the closing question,
then the `HOWTOBUILD.md` interview, which produced a spec with three `Open:` lines before the
owner stopped the test. The chess game it specified was a test scenario only and will not be
built. Not run: the Traps questions, added to setup after both runs, and everything in
`HOWTOBUILD.md` after a spec.

Version 2 was finished and published on 2026-12-01: `main` was fast-forwarded from `2f30d9f`
to `e6044f6`, and the owner pushed it. It was worked on the `version2` branch from
2026-11-21, under the Decided entry "project-kit is the owner's personal methodology", and
every one of the 22 gaps in `docs/version2-plan.md` is closed or marked not taken. What each
source says is in `docs/research-2026-11-23-sources.md`, and the plan says what each gap
still leaves untested. The owner uses the kit on real work and tests it by hand, as Decided
records.

## Queued, unscheduled, and not to be started unprompted

**Record the first real `HOWTOBUILD.md` run** (2026-12-09, owner's acceptance). Version 2 is
complete as designed. When the owner first takes a real feature through `HOWTOBUILD.md` to
done, add one line to the README's Results saying what ran: the fresh build session, the
failing check first on each task, and the two reviews, with what each found. Until then the
build half is untested.

**Recording cold-session runs.** The README defines the test. The owner reported on
2026-10-26 that it has been run at least once a week since 2026-09-17, in repositories using
the kit, all passing, and on 2026-10-30 that it has been used dozens of times and "works
flawlessly", with the condition that the session before it was told to save state before
quitting. Later the same day the owner added that the runs happen on most days of most weeks,
including 29 and 30 October, across several private repositories for different projects
developed at the same time, and that each picked up where the last session left off. The
README's Results records all of it as attested. No run was recorded with its repository or
with whether `NEXT.md` was stale. On 2026-11-06 the owner said none of those details exist or
will be supplied. The README's start date became 16 September in `e2a3eb4`, which conflicted
with `docs/result-2026-09-17-claim-review.md`, written 17 September, saying at line 19 that
the test "has still not been run". On 2026-12-03 the owner, unsure of the exact day, chose
"since mid-September 2026" for the README. No run lines get written for them, as Decided
records.

## Committed, pushed, released: three separate questions

As of 2026-12-09 19:16 UTC, re-checked against the remote at that time.

**Uncommitted.** Nothing apart from this save's edits, which are in the commit carrying them.

**Unpushed.** Answer it with `git rev-list --left-right --count '@{upstream}...HEAD'` after a
fetch, or `git ls-remote --heads origin` when the remote-tracking ref may be stale. Snapshot,
not to be trusted: GitHub had only `main`, at `d4fe50b`, and local `main` was the only
branch. Unpushed on `main`: the commit carrying this sentence. `setup-prompt` and `version2`
were deleted from GitHub at 19:16:15 UTC on 2026-12-09, read from the activity log, and every
other branch was deleted locally the same day, all after confirming each was in `main`. The
owner pushes, so this moves with no commit here to record it. A commit ID written into this
file is the ID at the time of writing, and a rebase replaces it.

**Unreleased.** Nothing is released separately. Pushed to `main` is published. Last
published: `d4fe50b`, pushed to `main` at 17:24:34 UTC on 2026-12-09, which changed only
`DECISIONS.md` and this file. The README the site renders is the one in `7c43c1f`. Read from
the activity log, with the IDs from `git ls-remote`. No tags, no GitHub releases, no issues
and no pull requests, each read at the time above.

The GitHub Pages site at https://fbonds.github.io/project-kit/ is set to `main`, `/ (root)`.
The push of `bddb20f` started a Pages build at 17:47:41 UTC during a GitHub Actions outage,
which GitHub's status page reported as a major outage of Actions. That build stayed
`building` with no `pages-build-deployment` run for over five hours, including after the
status page showed Actions operational at 20:02 UTC. On the owner's approval, `gh api -X POST
repos/fbonds/project-kit/pages/builds` requested a new build at about 22:56 UTC, and it was
`built` on `bddb20f` at 22:56:59 UTC, read from the Pages API and the run list. The page,
fetched with a cache buster at about 22:57 UTC, had the README's 10 headings in order, the
title "project-kit | A solo methodology for Claude Code", and the new setup text. Its words
matched the README's once curly apostrophes were normalised, apart from the numbers 1 to 10,
which the page renders as list markers, and the theme's footer and heading anchors. A planted
one-word change to the README copy was reported as a difference. `NEXT.md` and `DECISIONS.md`
returned 404. Not done: viewing the page in a browser. The latest build was `built` on
`7c43c1f` at 23:39:53 UTC on 2026-12-08, read from the Pages API, and a cache-busted fetch
then found the new sentence "A direct read of the artifact, quoted, is not a check". The
latest build, read at the time above, was `built` on `d4fe50b` at 17:25:08 UTC on 2026-12-09;
the page was not fetched after it, because that commit changed no published file.

**Outside the repository.** The GitHub description and topics change with no commit here. On
2026-12-01, just after the push to `main` at 18:10:30 UTC and with the owner's approval, the
description was changed to "For solo developers, not teams. Six Markdown files for Claude
Code, and an optional settings file. Start each session with one sentence and the agent
reports where your project stands. Nothing counts as verified until it has shown the check
can fail.", and read back from the API. It had said "Three Markdown files" since 2026-11-18.
The site's description in `_config.yml` is "A solo methodology for Claude Code", the owner's
wording from 2026-12-01, replacing "A solo vibe coding methodology", and it appears in the
browser tab after the title. The topics, read at the time above, are `ai-assisted-coding`,
`claude-code`, `claude-md` and `developer-workflow`. github.com/fbonds/project-kit-harness
still lists the harness as queued in its own `NEXT.md`, and only the owner can change or
archive it.

## Open, not blocking

**`TRAPS.md` and `DECISIONS.md` are at their limit.** On 2026-12-04, `/context` in
`~/measure-2026-12-04`, a folder under the home directory holding copies of the three files,
measured `DECISIONS.md` at 5k tokens for 2,342 words, `TRAPS.md` at 4.9k for 2,478 words, and
this file at 3.7k for 1,667 words, the versions in `69d2da0`. `DECISIONS.md` was shortened to
2,192 words on 2026-12-07 and is 2,309 words after the entry of 2026-12-09, about 4.85k
tokens by estimate, not measured. The folder was deleted on 2026-12-07, after its copies were
confirmed unchanged. No trap qualifies to leave `TRAPS.md`, so the next trap will push it
past 5,000, and the second part of the rule in the Decided entry then lets a trap be cut to
its "Recognise it" line. One trap from 2026-12-02 is waiting for room and is written here
instead: a Pages build can stay `building` after a GitHub Actions outage with no
`pages-build-deployment` run, and does not recover by itself; requesting a build with `gh api
-X POST repos/fbonds/project-kit/pages/builds` fixed it.

**Raised by the review, closed on 2026-12-09.** The three structural suggestions in
`docs/review-2026-09-17-original.md` are not taken, as Decided records. The vendor-neutral
note on the instruction file's name, which the follow-up exchange says the owner proposed,
was done in `973cf51`. The owner's own wording is not in this repository; the only version
here is the reviewer's paraphrase in `docs/review-2026-09-17-followup.md`.
