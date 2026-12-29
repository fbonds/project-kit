---
name: resume
description: >-
  Session-start checklist for PROJECT. Use at the start of a session, after compaction, or
  when asked to report where the repository stands.
---

# Resume

Run this checklist before proposing changes or editing files in PROJECT.

1. Confirm where you are: run `pwd` and `git status -sb`. Challenge the working directory
   if it looks wrong for the task.
2. Read `NEXT.md`, then `DECISIONS.md` and `TRAPS.md`.
3. Re-check the moving parts listed at the top of `NEXT.md`:
   `git ls-remote --heads --tags origin | tail -5`,
   `git rev-list --left-right --count '@{upstream}...HEAD'`,
   `git status -sb`, and the project's publish or deploy check. If the sandbox blocks a
   network check, report it as not checked and ask before running it outside the sandbox.
4. Check `~/.gemini/config/` and any cross-session notes that assert checkable facts about
   this repo (rule 9 in `AGENTS.md`).
5. Report, before doing anything else:
   - what the project is and what shipped or published last (dated),
   - what is in flight and what is queued but not started,
   - what is uncommitted,
   - at least one decision in `DECISIONS.md` that applies,
   - which statements were read from files and which were verified live,
   - what could not be checked here.
