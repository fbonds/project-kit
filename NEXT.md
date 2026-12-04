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

Updated 2026-12-04. Working state for project-kit. `README.md` is the public argument and
the only documentation, and the GitHub Pages site renders it. `template/` is the kit
itself. `docs/` is the record of results, indexed in `docs/README.md`. There is no design
document. The version 2 plan is `docs/version2-plan.md`, and this file holds what is queued.

Two more files hold what changes slowly, and a session reads both at the start, after this
one: `DECISIONS.md`, what was decided and rejected, and `TRAPS.md`, this repository's
failures against the standards and the traps it has hit. After compaction, re-read this
file: Claude Code re-injects `CLAUDE.md` then, and not this file.

## In flight

**The README's start date for the cold-session runs**, from 2026-12-03, on the local branch
`start-date`. `208f0ff` changes "since 16 September 2026" to "since mid-September 2026", the
owner's choice, and `main` was fast-forwarded to it locally. Not pushed, so the site still
says 16 September. After the push: confirm the Pages build and that the live page says
mid-September. Of the long-standing open questions, the owner chose this one first.
Recommended next and not yet agreed: whether rule 1 needs scoping.

The work before it, the first session setting up the kit, is merged and published. It was
worked on the branch `setup-prompt` from 2026-12-01, under the Decided entry "The first
session sets up the kit", and the owner fast-forwarded `main` to `bddb20f` and pushed it on
2026-12-02. The owner ran the setup in two scratch repositories, `~/setuptest-2026-12-01` and
`~/setuptest2-2026-12-01`, both since deleted. In both the grep printed nothing after setup.
The second ran the version with one question on the rules and the closing question, then the
`HOWTOBUILD.md` interview, which produced a spec with three `Open:` lines before the owner
stopped the test. The chess game it specified was a test scenario only and will not be built.
Not run: the Traps questions, added to setup after both runs, and everything in
`HOWTOBUILD.md` after a spec.

Version 2 was finished and published on 2026-12-01: the owner fast-forwarded `main` from
`2f30d9f` to `e6044f6`. It was worked on the `version2` branch from 2026-11-21, under the
Decided entry "project-kit is the owner's personal methodology", and every one of the 22 gaps
in `docs/version2-plan.md` is closed or marked not taken. What each source says is in
`docs/research-2026-11-23-sources.md`, and the plan says what each gap still leaves untested.
The owner uses the kit on real work and tests it by hand, as Decided records.

## Queued, unscheduled, and not to be started unprompted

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

As of 2026-12-04 00:40 UTC, re-checked against the remote at that time.

**Uncommitted.** Nothing apart from this save's edits, which are in the commit carrying them.

**Unpushed.** Answer it with `git rev-list --left-right --count '@{upstream}...HEAD'` after a
fetch, on each branch, or `git ls-remote --heads origin` when the remote-tracking ref may be
stale. Snapshot, not to be trusted: GitHub had `main` at `f6b03db`, `setup-prompt` at
`c900a69` and `version2` at `04ee41e`. Unpushed on `main`: `208f0ff` and the commit carrying
this sentence. Local `start-date` is at `208f0ff` and was never pushed. Local `setup-prompt`
and `version2` are ahead of GitHub's copies. All three are merged into `main` and no longer
worked on, and whether to delete them is the owner's call. The owner pushes, so this moves
with no commit here to record it. A commit ID written into this file is the ID at the time of
writing, and a rebase replaces it.

**Unreleased.** Nothing is released separately. Pushed to `main` is published. Last
published: `f6b03db`, pushed to `main` at 00:39:26 UTC on 2026-12-03, which changed only this
file. The README the site renders is the one in `bddb20f`. Both read from the activity log,
with the IDs from `git ls-remote`. No tags, no GitHub releases, no issues and no pull
requests, each read at the time above.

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
returned 404. Not done: viewing the page in a browser. The latest build, read at the time
above, was `built` on `f6b03db` at 00:40:01 UTC on 2026-12-03; the page was not fetched after
it, because that commit changed no published file.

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

**`TRAPS.md` and `DECISIONS.md` are near their limit.** On 2026-12-01, `/context` in a new
folder under the home directory measured `TRAPS.md` at 4.9k tokens for 2,478 words,
`DECISIONS.md` at 4.8k for 2,279 words, and this file at 3.5k for 1,563 words. A session
started from the home directory itself loaded none of the copies, and `! pwd` showed why.
`DECISIONS.md` was then shortened to 2,239 words, not measured since. No trap qualifies to
leave `TRAPS.md`, so the next trap will push it past 5,000. The second part of the rule in
the Decided entry then lets a trap be cut to its "Recognise it" line. One trap from
2026-12-02 is waiting for room and is written here instead: a Pages build can stay `building`
after a GitHub Actions outage with no `pages-build-deployment` run, and does not recover by
itself; requesting a build with `gh api -X POST repos/fbonds/project-kit/pages/builds` fixed
it.

**Raised by the review, not decided:** whether the memory rule should generalise to any
external context, whether rule 10 belongs in a separate operating-policy section, and whether
the ten should split into always-on rules and procedures. The vendor-neutral note on the
instruction file's name, which the follow-up exchange says the owner proposed, was done in
`973cf51`. The owner's own wording is not in this repository. The only version here is the
reviewer's paraphrase in `docs/review-2026-09-17-followup.md`. None of the other three is
queued.

**Whether rule 1 needs scoping** (raised by the owner on 2026-11-06, undecided). Rule 1 does
not say how it applies to a direct read of the artifact, such as opening a file to confirm a
line, where there is nothing to break. Under the report shape in `template/CLAUDE.md`, every
such read reports "not shown failing" and counts as unverified. Rule 1 and the shape stay as
they are until this is decided. The README's pitch and the GitHub description both depend on
rule 1 as written, so a change to its scope means re-reading both.
