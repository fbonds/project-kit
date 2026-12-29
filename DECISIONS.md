# Decisions

**This is project-kit's own record of decisions, filled in for this repository. It is not
the template.** It was moved here from `NEXT.md` on 2026-11-23, as the last entry below
records, and the entries were moved unchanged. In an entry written before 2026-11-23, "this
file" means `NEXT.md`.

## Decided, do not redo

**Superseded entries leave this file, from 2026-11-23** (owner's decision). An entry in
force is not rewritten. To change a decision, get the owner's approval, then add a new entry
with its date, its reasoning and what it replaces, and delete the entry it replaces in the
same commit. The git history keeps the old text. An entry still here that names a removed
one is left as written. `template/DECISIONS.md` carries the same rule. Shortened on
2026-12-01 to make room here. The longer entry is in `git show d305b6a:DECISIONS.md`.

**The review's model and vendor are not named in the prose**, because naming them turns a
methodology note into a model comparison. That is a scope, not anonymity: the stripped
tracking parameter that named the vendor is still in the diff of `e6dbdb9`, in a public
repository, and the files now say so. Rewriting the history to remove it was rejected: it
would change every commit ID from `e6dbdb9` onward, invalidate the IDs cited throughout
these files, need a force push, and still not reach clones, forks or caches.

**The README's four failures, under "Where the rules came from", are stated as attested,
not checkable.** They happened in a private repository (`70aa935`).

**The template's exception sentences say "in this template".** A sentence naming rules 4
and 10 as exceptions goes stale in every copy once its examples are replaced, and that
sentence is not itself an example, so replacing examples does not fix it (`239226f`).

**The README tells the guard, and the template tells the test of the guard.** Two moments in
one attested incident: the guard could not fail, and separately a test of that guard ran
against a stale build and reported a pass. The README's "someone broke the tree on purpose"
clause was cut, because it belongs to the test rather than to the guard.

**How the first three failures were caught is left partly unsaid.** The release was caught
by asking whether the check had been shown failing, and the notices count by opening the
published file. No single question covers all three, so the README keeps "such as" and no
question is invented for the third.

**No `claudeMdExcludes` setting for `template/CLAUDE.md`.** Claude Code loads a
subdirectory's `CLAUDE.md` when a session reads files there, so a session editing
`template/` gets both files. Excluding it was rejected: it mitigates something that has not
happened, and whether it took effect cannot be observed from inside a session. If a session
working on `template/` misbehaves because both loaded, that goes in Traps with the detail.

**No `HOWTOSAVESTATE.md` at the root, and the writing rules are a pointer.** Both would be
second copies of files in `template/`, and two copies of a fact drift. The root `CLAUDE.md`
points at `template/HOWTOSAVESTATE.md` and at the Writing section of `template/CLAUDE.md`.

**The settings file is optional and lives only in `template/`.** It is the one part of the
kit that enforces anything without the agent's cooperation. A deny rule matches command
text, so it stops the usual form of a command and not every form, and the README says so.
There is no root copy, for the reason there is no root `HOWTOSAVESTATE.md` (`e1c68ed`).

**The README no longer mentions the September review, and `docs/` carries all of it.**
`e473d0a` cut it to one paragraph, and `5e3415c` removed that.

**The README presents the kit as complete** (2026-10-31, owner's decision). The claim-review
test, never run, and "What I am asking for", which invited issues and pull requests, were
removed. The result and both reviews stay in `docs/` as the record.

**The README's opening speaks to the reader as a pitch** (2026-11-06, owner's decision). It
replaces "The README speaks in the owner's first person and states the private-repository
caveat once". The opening should make a newcomer want to try the kit and find out for
themselves how it works. The reference half, from "Where the rules came from" on, keeps the
owner's first person and the single private-repository caveat. The opening it replaced,
including the Before and after section, is at `b9b192e:README.md`.

**Never push, in every file** (2026-11-12, owner's decision). Rule 10 in `template/NEXT.md`
said "Commit and push only when asked", which allowed a push when asked, against "Never
push" in `template/CLAUDE.md`, `template/HOWTOSAVESTATE.md` and the README. Rule 10 now says
the owner pushes.

**The GitHub Pages site is `README.md` alone** (2026-11-12, owner's decision). It is
published from the root with every other file excluded in `_config.yml`, so there is no
second copy to drift. The style files are copied from `fbonds/vibe-coding-howto`. A copy in
`/docs` was rejected, because `/docs` is the record.

**The README's first line links the repository with an absolute URL** (2026-11-12, owner's
decision, `7d77342`). The site has no other way to reach the files. On GitHub the link points
at the page the reader is on, which is redundant there and left in, because the site has no
text of its own. A relative link was rejected: when the page is framed, the script in
`_includes/head-custom.html` only sends links to another host to a new tab, so a relative
link would open the repository inside the frame.

**A five-item proposal from a benchmark article was not taken** (2026-11-18, owner's
decision). It would have amended rules 1 and 4, added guidance on thinking effort, written
an evaluation plan in `docs/`, and queued a word budget for `NEXT.md`. Four of the five
conflicted with something already decided, published or open, and the owner said not to do
any of it and to forget the article. Shortened on 2026-12-01 to make room here. The longer
entry is in `git show d305b6a:DECISIONS.md`.

**The template takes the same shape as this repository** (2026-11-23, owner's decision).
`CLAUDE.md` carries the ten standards in full, because Claude Code re-injects it after
compaction. `NEXT.md` holds current state under 2,000 words by `wc -w`, and `DECISIONS.md`
and `TRAPS.md` hold what changes slowly. Each template file carries a placeholder, so the
setup grep still catches a root file copied by mistake. Shortened on 2026-12-04 to make room
here. The longer entry is in `git show 69d2da0:DECISIONS.md`.

**Root working files use the names the kit tells users to use** (2026-11-23, owner's
decision): `CLAUDE.md`, `NEXT.md`, `DECISIONS.md` and `TRAPS.md`. Each opens with a visible
notice that it is not the template, because Claude Code strips HTML comments, and none holds
a placeholder string. Renaming them, or moving `CLAUDE.md` to `.claude/CLAUDE.md`, was
rejected: the repository would not use its own kit as written. Shortened on 2026-12-04 to
make room here. The longer entry is in `git show 69d2da0:DECISIONS.md`.

**Closed entries leave this file when it nears its limit, from 2026-11-23** (owner's
decision). An entry about a closed matter, whose substance a file in `docs/` already records,
may be deleted when this file nears 5,000 tokens, and the commit names the file that covers
it. Shortened on 2026-12-04 to make room here. The longer entry is in
`git show 69d2da0:DECISIONS.md`.

**Credit lives in the README only** (2026-11-24, owner's decision). The template files are
copied under MIT-0 with no notice required, and nothing in them is quoted from any source.
Each source is credited only for what it says: Nygard for marking a reversed decision
superseded, Fowler for the rule that an accepted record is never changed, and Cline for
splitting state into files by how often they change, which the kit took on 2026-11-23 after
first rejecting it. This replaces the 2026-11-06 entry of the same name, which credited Cline
for a split looked at and not taken.

**The kit gets a building procedure, `HOWTOBUILD.md`** (2026-11-24, owner's decision). It
takes an idea through an interview to a dated spec under `docs/specs/`, approved before code,
then small tasks built in a fresh session, each from a check shown failing. Putting the
procedure in `CLAUDE.md`, and one `SPEC.md` for all work, were rejected: the first would pass
200 lines, and the second grows without end. Shortened on 2026-12-04 to make room here. The
longer entry is in `git show 69d2da0:DECISIONS.md`.

**project-kit is the owner's personal methodology** (2026-11-21, owner's decision). The kit
is the method the owner uses, offered to people who work the same way. Version 2 is worked on
the `version2` branch, against nine published methods re-read from their live pages and the
gaps in `docs/version2-plan.md`, kept where they apply to a reader who builds and reads
diffs. Shortened on 2026-11-25 to make room here. The longer entry is in
`git show 6dff0b1:DECISIONS.md`.

**`NEXT.md` is split into state, decisions and traps** (2026-11-23, owner's decision).
`NEXT.md` measured about 13,000 tokens, and after compaction a file over 5,000 comes back as
a path only. `NEXT.md` keeps the current state, `DECISIONS.md` and `TRAPS.md` take what
changes slowly, a session reads all three at the start, and each stays under 5,000 tokens.
Keeping one file and pruning it was rejected: Decided and Traps alone were about 3,860 words.
Shortened on 2026-11-25 to make room here. The longer entry is in
`git show 6dff0b1:DECISIONS.md`.

**Hooks enforce only rules with no exceptions** (2026-11-25, owner's decision). The
template's optional settings add a PreToolUse hook that blocks `git` followed by `push` in
any spelling. It checks the hook's input with `grep`, so nothing has to be installed, at the
cost of also blocking a command that only mentions both words. The SessionStart hook says to
re-read the three state files when the session was compacted, and a PreCompact hook tells the
summary what to keep. A Stop hook for "save state" was rejected, because it fires every turn
and the tree is often dirty while a diff waits for approval. SessionEnd was rejected, because
Claude never sees its output.

**`DECISIONS.md` has a bar for what goes in** (2026-12-01, owner's decision). The template
says an entry goes in when a later session, without it, would pitch a rejected option again,
undo something deliberate, or break a constraint the files do not show, and that anything
the owner said not to do always goes in. The bar in Matt Pocock's ADR format, that a
decision be costly to undo, puzzling to a later reader and a choice between real
alternatives, was not taken as written: it leaves out cheap rejected options, and keeping
those from being pitched again is what this file is for. This file's own entries have not
been checked against the bar.

**A trap leaves `TRAPS.md` when it can no longer bite** (2026-12-01, owner's decision). The
template deletes a trap that a hook, a script or a test now stops, or whose tool or setup is
gone, with the commit naming both. Past 2,000 words, a trap whose story another file records
may be cut to its "Recognise it" line and a pointer. Deleting a trap because it has not
bitten in a while was rejected: it would delete the rare, expensive ones the file is for.
This repository's `TRAPS.md` takes the same rule, with its 5,000-token limit in place of the
word count. Checked on 2026-12-01: none qualified.

**No test harness: the kit is tested by the owner's own use** (2026-12-01, owner's decision).
A scripted harness, designed on 2026-11-06 in github.com/fbonds/project-kit-harness to run
Claude Code with an API key, was rejected for budget: no API spend, and the owner's Max plan
limits go to other projects. The owner uses the kit on real work and tests it by hand. The
attested cold-session runs still get no run lines, because the owner has no dates,
repositories or details for them, and claim-review stays out of the README. This replaces the
2026-11-06 entry on the attested runs, which said what one commit would do when harness
results existed.

**The first session sets up the kit** (2026-12-01, owner's decision). `template/CLAUDE.md`
opens with a paragraph that, while the setup grep prints anything, has the session work out
each value it can, put each one to the owner with a recommended answer, and delete the
paragraph on approval. It replaces filling in by hand from the grep's output, and the HTML
comment that asked for it, which Claude Code strips. A setup script was not chosen, because
the agent can look up the values and ask about the fill-ins the grep cannot see.

**Rule 1 covers checks, not direct reads** (2026-12-04, owner's decision). A check reports a
result on someone's behalf and must be shown failing. A direct read quotes the artifact at a
resolved path and reports "none, a direct read". Leaving rule 1 unscoped was rejected,
because every read reported "not shown failing", and so was requiring a contrasting search
for each read, because many reads have nothing to contrast with.

**The September review's three structural suggestions are not taken** (2026-12-09, owner's
decision). Generalising rule 9 to all external context is covered by rule 3, which treats a
ticket, a summary or old documentation as a description to check against the artifact, and by
rule 8, and rule 9 stays specific because memories load before any file. Moving rule 10 out
of the standards would break the stable numbering, and the rule already calls itself a
working agreement, with the Working rules carrying the operating policy. Splitting the ten
into always-on rules and procedures is rejected by "The template takes the same shape as this
repository", which keeps all ten in `CLAUDE.md` because it is re-injected after compaction.

**The template targets Antigravity CLI** (2026-12-29, owner's decision). On `agy-update`,
`template/` becomes Antigravity-only: `AGENTS.md`, `NEXT.md`, `DECISIONS.md`, `TRAPS.md`,
`.agents/skills/`, `.agents/hooks.json`, and `.agents/hooks/`. `Writing` stays at the end
of `template/AGENTS.md` because `.agents/rules/writing.md` loading was not tested live.
Parallel Claude Code and Antigravity templates and a shared core with both adapters were
rejected. This repository's root files stay on `CLAUDE.md` during this branch. Replaces "The
kit stays written for Claude Code" (`973cf51`).
