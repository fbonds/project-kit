---
name: save-state
description: >-
  End-of-session procedure for PROJECT: verify state against the remote and artifacts,
  update NEXT.md, DECISIONS.md, and TRAPS.md, check global config, and commit when asked.
  Use when asked to save state or before pausing.
---

# How to save state

The standing instruction for ending a session in this repo, so a session starting cold,
with no conversation history, can resume without asking anything it could determine
itself. Run this when asked to save state, or before a pause.

## The instruction, as given

> Save state so a session starting cold in this repo, with no conversation history, can
> resume without asking me anything it could determine itself.
>
> **1. Record verified facts, not your recollection.** Anything external gets checked now
> and recorded with the date and the method. Anything you did not check, say so rather
> than omitting it.
>
> **2. Never point at this conversation.** If something only exists there, either write it
> out in full or record that it is lost. A cold session cannot read it.
>
> **3. State is not just what is left.** Record decisions and their reasons, what was ruled
> out and why, and anything I said not to do. A resumed session that knows only the
> remaining tasks will redo work I already rejected.
>
> **4. Say what is uncommitted, unpushed and unreleased, as three separate questions**,
> with what is in each.
>
> Then tell me what you wrote and what you could not verify.

**What rule 2 means, since the files outlive the chat that produced them.** "This
conversation" is the session transcript. It is not the files. A resumed session can read
every file in the repo and none of the chat, so:

- **Pointing at a file is good**, and preferred to repeating yourself: `NEXT.md`, a
  document under `docs/`, a commit hash, a tag. All readable later.
- **Pointing at the chat is worthless.** "As discussed", "per the earlier decision",
  "recover the list from the conversation" are dead ends.
- **If a fact exists only in the transcript**, write it out in full where it belongs, or
  record in plain words that it is lost. Do not leave a pointer standing in for it.

## The files, and how each session uses them

<!-- Replace this list with the real files as the project grows one. Keep the method
     entries below. Add each new document the session it is created, with what it is for and
     who it is written for. -->

**1. `AGENTS.md`, the standing instructions.** Loaded on every session. Holds setup, the
read-first and post-compaction rules, the test command, the ten standards, the check report
shape, the working rules, and the Writing section.

**2. `NEXT.md`, the working state.** What is true right now, with every external fact
carrying the date it was checked and the method. Read it first, treat its facts as dated,
update it whenever something ships, is verified, or is decided, and rewrite what went stale
rather than appending a correction underneath. Remove finished items from In flight, as that
section says.

**3. `DECISIONS.md`, what was decided.** What was settled and why, what was ruled out and
why, and anything the owner said not to do. Read it at the start. An entry in force is not
rewritten; a changed decision is added as a new entry, under the rule written there.

**4. `TRAPS.md`, what has cost time before.** The trap questions and their answers, and each
trap the project has hit. Read it at the start, and add a trap the same session it bites.

**5. `.agents/skills/resume/SKILL.md`, how to start a session.** The session-start
checklist.

**6. `.agents/skills/build/SKILL.md`, how new work is built.** The procedure from the first
question to done. Each piece of work gets a spec under `docs/specs/`.

**7. `.agents/skills/save-state/SKILL.md`, this file.** The procedure for ending a session,
and the index of what every file here is for.

**8. PROJECT files.** List them here: the design document, the roadmap, the public docs,
the generated artifacts and their sources. For each, say what belongs in it and what does
not, so the next session puts things in the right place rather than in `NEXT.md`.

## Step 1: check the external world, now

Nothing here is trusted from memory or from an earlier answer in the session. Record the
date with each fact, and say which checks could not run.

**The remotes and the local tree**, which is the one section every project has:

```sh
git ls-remote --heads --tags origin | tail -10
git rev-list --left-right --count '@{upstream}...HEAD'   # left = behind, right = unpushed
git status -sb && git worktree list
```

Antigravity's terminal sandbox blocks network access by default. If a remote check fails
inside the sandbox, report it as not checked or ask to run it outside the sandbox.

**Whatever this project publishes or deploys.** Fill this in with the commands that read
the real thing rather than a description of it, and keep them here once they work:

- **A published package** gets downloaded and read, not queried for metadata. Check the
  files, the modes and the contents of the artifact a user would actually receive.
- **A deployed site or app** gets fetched with a cache buster and compared byte for byte
  against the working tree, because a deploy step that reports success is not evidence.
- **A dashboard, console or registry** is checked by reading it, and the reading is dated,
  because those lag and change without notice.
- **A check that cannot run here** (no credentials, a tool that will not start, sandbox
  block) is written down as not run, never quietly skipped.

**The test suite**, and anything that can make a green run lie: a stale build directory, a
runner that silently skips files, a fixture that regenerates what a test stripped.

## Step 2: write it into the state files

What `NEXT.md`, `DECISIONS.md` and `TRAPS.md` have to contain between them:

- **Every external fact with its date and how it was checked**, and an explicit list of
  what was not checked.
- **Decisions and their reasons**, in `DECISIONS.md`, which a resumed session reads before
  starting anything: what was settled, what was ruled out and why, and anything the owner
  said not to do. Without it, a resumed session redoes rejected work and argues for options
  already refused.
- **Uncommitted, unpushed and unreleased as three separate questions.** They have different
  answers. Do not write the unpushed answer as a list of commits: the owner pushes, so it
  goes stale with no commit here to record it. Write the command that answers it and a
  dated snapshot marked as not to be trusted. Record what was last released or deployed
  too, with its date and how it was checked.
- **Anything that exists only in the chat transcript, written out in full.** A long
  proposal goes in its own file under `docs/`, indexed wherever `docs/` is indexed. A
  pointer to a chat log is worth nothing to the session that reads this next.
- **Approved wording, verbatim.** Not a summary of it.
- **Anything assumed rather than settled, on a line starting `Open:`**, saying what was
  assumed and who can settle it. A later session treats whatever is written as settled, so
  an unmarked guess becomes a decision nobody made.
- **Traps**, in `TRAPS.md`: anything that cost time once and would cost it again. Add one the
  same session it bites, while the detail is still exact.
- **What not to start unprompted**, where that was said.

Then run `wc -w NEXT.md`. If it prints more than 2,000, move material out before committing:
a finished item to the git log, a decision to `DECISIONS.md`, a trap to `TRAPS.md`, and a
long plan or proposal to its own file under `docs/` with a pointer left behind.

## Step 3: check global config and cross-session notes against the repo

Global config (`~/.gemini/config/`) and any cross-session notes load before any file is
read, so a stale note outranks a correct `NEXT.md`. They are the one part of the system
nothing else checks.

Read any global rules or notes that mention this project, compare each claim against the
repo and the checks above, and correct or delete what has drifted. A note that names a
file, a branch, a flag or a version is checkable: check it rather than assuming it still
holds. Notes are for what the repo cannot say, such as how the owner wants to work and what
is true outside these directories; anything the files already answer belongs in the files,
because two copies of a fact drift apart and the wrong one is read first.

Then name, in the report, which files or notes were checked and which were changed.

## Step 4: commit, and report

Stage explicitly, by path, and confirm with `git diff --cached --stat` before committing.
Never `git commit -am`. Commit only when asked, and do not push: the owner pushes.

Then say, in the reply: what was written and where, what was verified with the date, and
**what could not be verified**, naming each thing rather than omitting it.
