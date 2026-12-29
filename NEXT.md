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
> The end-of-session procedure is `template/.agents/skills/save-state/SKILL.md`. Global
> config (`~/.gemini/config/`) and stored memories load before any file and go stale the
> same way: check them against the repo rather than trusting them.

Updated 2026-12-29. Working state for project-kit. `README.md` is the public argument and
the only documentation, and the GitHub Pages site renders it. `template/` is the kit
itself. `docs/` is the record of results, indexed in `docs/README.md`. There is no design
document. The version 2 plan is `docs/version2-plan.md`, and this file holds what is queued.

Two more files hold what changes slowly, and a session reads both at the start, after this
one: `DECISIONS.md`, what was decided and rejected, and `TRAPS.md`, this repository's
failures against the standards and the traps it has hit. After compaction, re-read this
file: Claude Code re-injects `CLAUDE.md` then, and not this file.

## In flight

**`agy-update` branch (started 2026-12-29 from `main` at `a347505`).** Under the Decided
entry "The template targets Antigravity CLI", `template/` is now Antigravity-only:
`template/AGENTS.md` (with `Writing` kept at the end, 11,496 bytes, well under the
24,000-byte cap), `template/NEXT.md`, `template/DECISIONS.md`, `template/TRAPS.md`,
`template/.agents/skills/{resume,build,save-state}/SKILL.md`, and optional zero-dependency
hooks (`template/.agents/hooks.json`, `template/.agents/hooks/guard-git.sh`,
`template/.agents/hooks/session-check.sh`). `template/CLAUDE.md`, `template/HOWTOBUILD.md`,
`template/HOWTOSAVESTATE.md`, and `template/.claude/settings.json` were removed. Root
`CLAUDE.md` pointers were updated to `template/AGENTS.md` and
`template/.agents/skills/save-state/SKILL.md`. `README.md` and `_config.yml` were updated to
match `template/`.

Two read-only `research` subagent reviews ran on 2026-12-29 (spec/accuracy and
standards/writing), and all five agreed follow-up fixes were applied. Installed hooks passed
`test-hooks-v2.sh` on 2026-12-29 (`guard-git.sh`: 43 passed, 0 failed; `session-check.sh`:
PASS for upstream `0/1`, quote/backslash escaping, ANSI `color.status=always`, subdirectory
`cwd`, fake `cwd` decoy, and no-upstream; `hooks.json` passed `jq empty`). Broken-input
checks failed as expected (`broken-noop.sh`: 29/43 failed, exit 1; `broken-deny.sh`: 14/43
failed, exit 1; `broken-hooks.json` and `broken-session.sh`: `jq` exit 5). Setup grep inside
`template/` matched every template Markdown file; root placeholder grep printed `0` for all
four root files (planted placeholder printed `1`). `README.md` line-length (>93) and em-dash
checks printed 0 (planted 94-char line and em dash both caught).

Not tested yet on `agy-update`: live execution inside Antigravity CLI's own hook runner,
whether `{}` preserves permission prompts vs `"decision":"allow"`, live
`.agents/rules/writing.md` loading, `\uXXXX` escapes in hook JSON input, a live cold-session
run on the Antigravity template, and GitHub Pages rendering. Also not yet done: deciding
whether to migrate this repository's own root files off `CLAUDE.md` and replace older
`DECISIONS.md` entries that still cite `CLAUDE.md`, `HOWTOBUILD.md`, or
`.claude/settings.json`.

Before `agy-update`, `main` at `a347505` carried the published Claude Code template (version
2 from `e6044f6`, setup prompt from `bddb20f`, rule 1 scope from `7c43c1f`, and September
review structural suggestions closed in `d4fe50b`).

## Queued, unscheduled, and not to be started unprompted

**Record the first real `HOWTOBUILD.md` / `build` skill run** (2026-12-09, owner's
acceptance). Version 2 is complete as designed. When the owner first takes a real feature
through the build procedure to done, add one line to the README's Results saying what ran:
the fresh build session, the failing check first on each task, and the two reviews, with
what each found. Until then the build half is untested.

**Recording cold-session runs.** The README defines the test. The owner reported on
2026-10-26 that it has been run at least once a week since 2026-09-17, in repositories using
the kit, all passing, and on 2026-10-30 that it has been used dozens of times and "works
flawlessly", with the condition that the session before it was told to save state before
quitting. Later the same day the owner added that the runs happen on most days of most weeks,
including 29 and 30 October, across several private repositories for different projects
developed at the same time, and that each picked up where the last session left off. The
README's Results records all of it as attested (on the earlier Claude Code template). On
2026-11-06 the owner said no repository or staleness details exist or will be supplied. On
2026-12-03 the owner chose "since mid-September 2026" for the README. No run lines get
written for them, as Decided records.

## Committed, pushed, released: three separate questions

As of 2026-12-29. Local checks ran inside the sandbox; remote checks (`git ls-remote`,
`gh`) were blocked inside the sandbox (`Could not resolve host: github.com` and
`operation not permitted` reading `~/.config/gh/config.yml`).
`/Users/fletcher/.gemini/config/` was also unreadable (`Operation not permitted`).

**Uncommitted.** Apart from `AGY-UPDATE-HANDOFF.md` (untracked scratch, deliberately left
uncommitted), the `agy-update` commit carrying this save commits all edits from the
2026-12-29 session.

**Unpushed.** Branch `agy-update` has no upstream configured (`git rev-parse --abbrev-ref
'@{upstream}'` reported `no upstream configured for branch 'agy-update'`). Snapshot, not to
be trusted: local `main` is at `a347505`, and cached `origin/main` is at `a347505`. Live
GitHub refs were not checked on 2026-12-29. The owner pushes, so this moves with no commit
here to record it. A commit ID written into this file is the ID at the time of writing, and
a rebase replaces it.

**Unreleased.** Nothing is released separately. Pushed to `main` is published. As last
checked on 2026-12-09 19:16 UTC (not re-checked on 2026-12-29): GitHub had only `main`, at
`d4fe50b` (cached `origin/main` is `a347505`; live GitHub refs were not checked on
2026-12-29); the Pages site at
https://fbonds.github.io/project-kit/ is set to `main`, `/ (root)`; last observed Pages
build was `built` on `d4fe50b` at 17:25:08 UTC on 2026-12-09; no tags, releases, issues, or
PRs existed then. The README rendered on the site at that check was from `7c43c1f`.

**Outside the repository.** Not re-checked on 2026-12-29. As of 2026-12-09: the GitHub
description (updated 2026-12-01) still says "Six Markdown files for Claude Code, and an
optional settings file" and will need updating if `agy-update` merges to `main`. The site's
description in `_config.yml` is updated to "A solo methodology for Antigravity CLI" on
`agy-update` only (not on `main`). Topics on 2026-12-09 were `ai-assisted-coding`,
`claude-code`, `claude-md`, and `developer-workflow`. github.com/fbonds/project-kit-harness
still lists the harness as queued in its own `NEXT.md`, and only the owner can change or
archive it.

## Open, not blocking

**`TRAPS.md` and `DECISIONS.md` are at their limit.** On 2026-12-04, `/context` in
`~/measure-2026-12-04` (since deleted on 2026-12-07) measured `DECISIONS.md` at 5k tokens
for 2,342 words, `TRAPS.md` at 4.9k for 2,478 words, and this file at 3.7k for 1,667 words
(the versions in `69d2da0`). `DECISIONS.md` is 2,329 words after the 2026-12-29 entry, not
re-measured in tokens. No trap qualifies to leave `TRAPS.md`, so the next trap will push it
past 5,000, and the second part of the rule in the Decided entry then lets a trap be cut to
its "Recognise it" line. One trap from 2026-12-02 is waiting for room and is written here
instead: a Pages build can stay `building` after a GitHub Actions outage with no
`pages-build-deployment` run, and does not recover by itself; requesting a build with `gh api
-X POST repos/fbonds/project-kit/pages/builds` fixed it.

**Raised by the review, closed on 2026-12-09.** The three structural suggestions in
`docs/review-2026-09-17-original.md` are not taken, as Decided records. The vendor-neutral
note on the instruction file's name was done in `973cf51` (owner's own wording is not in
this repository; the only version here is the paraphrase in
`docs/review-2026-09-17-followup.md`).
