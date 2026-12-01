# Traps

The traps for PROJECT. A session reads this file at the start, after `NEXT.md`.

Things that cost time once and would cost it again: a tool that lies, a check that cannot
fail, an environment that behaves differently here. Add one the same session it bites,
with enough detail to recognise it, not just to remember it happened.

A specific trap leaves this file when it can no longer bite: a hook, a script or a test now
stops it, or the tool or setup it is about is gone. The commit that deletes it names the
trap and what stops it, and the git history keeps its text. When this file passes 2,000
words, a trap whose story another file in the repo already records may be cut to its
"Recognise it" line and a pointer to that file.

Start with these questions. Answer each for this project. An answer of "none" is a claim like
any other fact in this file, so it carries the date and how it was checked. Write "not known
yet" if you cannot tell. Do not delete one. Specific traps go below them.

- Which dashboard or console here lags, and by how much?
- Which listing shows the published state and hides the pending one?
- Which registry reports metadata that differs from the artifact?
- Which cache can serve an old copy?
- Which feature works only with what is on this machine: a seeded database, a local file,
  a signed-in account?
- Which code here misleads: an old pattern new code must not copy, or a directory that
  looks unused and is not?
