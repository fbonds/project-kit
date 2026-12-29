#!/bin/sh
# SessionStart re-check for Antigravity. Zero-dependency POSIX sh + awk + sed + tr + git.
# Hook commands run in the directory containing hooks.json (.agents/), so this reads the
# top-level cwd field from stdin JSON (falling back to ..), resolves the repo root for
# NEXT.md, runs git checks, and emits strict protojson injectSteps output.
# Known limits: does not decode \uXXXX escapes in cwd.

set -eu

repo_dir=$(awk '
  function skip_ws(s, p, n,    c) {
    while (p <= n) {
      c = substr(s, p, 1)
      if (c == " " || c == "\t" || c == "\n" || c == "\r") p++
      else break
    }
    return p
  }
  function read_str(s, p, n,    c, e) {
    val = ""
    p++
    while (p <= n) {
      c = substr(s, p, 1)
      if (c == "\"") return p + 1
      if (c == "\\") {
        p++
        if (p > n) return 0
        e = substr(s, p, 1)
        if (e == "n") val = val "\n"
        else if (e == "r") val = val "\r"
        else if (e == "t") val = val "\t"
        else if (e == "\"" || e == "\\" || e == "/") val = val e
        else val = val "\\" e
      } else {
        val = val c
      }
      p++
    }
    return 0
  }
  function find_direct_str(s, p, n, target_key,    depth, key, nextp, c) {
    if (substr(s, p, 1) != "{") return ""
    depth = 1
    p++
    while (p <= n && depth > 0) {
      p = skip_ws(s, p, n)
      if (p > n) return ""
      c = substr(s, p, 1)
      if (c == "}") {
        depth--
        p++
        continue
      }
      if (c == "{") {
        depth++
        p++
        continue
      }
      if (c == "\"") {
        nextp = read_str(s, p, n)
        if (nextp == 0) return ""
        key = val
        p = skip_ws(s, nextp, n)
        if (depth == 1 && substr(s, p, 1) == ":" && key == target_key) {
          p = skip_ws(s, p + 1, n)
          if (substr(s, p, 1) == "\"") {
            if (read_str(s, p, n) == 0) return ""
            return val
          }
          return ""
        }
        if (substr(s, p, 1) == ":") {
          p = skip_ws(s, p + 1, n)
        }
        continue
      }
      p++
    }
    return ""
  }
  { buf = buf $0 "\n" }
  END {
    n = length(buf)
    p = skip_ws(buf, 1, n)
    if (p > n || substr(buf, p, 1) != "{") exit 0
    out = find_direct_str(buf, p, n, "cwd")
    if (out != "") print out
  }
')

if [ -z "$repo_dir" ]; then
  repo_dir=".."
fi

msg=$(
  if ! cd "$repo_dir" 2>/dev/null; then
    printf 'SessionStart re-check: could not enter repo directory: %s\n' "$repo_dir"
    exit 0
  fi
  printf 'SessionStart re-check, run before NEXT.md is read:\n'
  if ! GIT_TERMINAL_PROMPT=0 git fetch -q origin 2>/dev/null; then
    printf 'git fetch failed: the counts below are against the last fetch (sandbox may block network)\n'
  fi
  git status -sb 2>&1 || true
  if u=$(git rev-parse --abbrev-ref '@{upstream}' 2>/dev/null); then
    counts=$(git rev-list --left-right --count '@{upstream}...HEAD' 2>/dev/null || printf 'unknown')
    printf 'behind, unpushed against %s: %s\n' "$u" "$counts"
  else
    printf 'this branch has no upstream: behind and unpushed not counted\n'
  fi
  git_root=$(git rev-parse --show-toplevel 2>/dev/null || printf '%s' "$repo_dir")
  if [ -f "$git_root/NEXT.md" ]; then
    sed -n '/^Updated/{p;q;}' "$git_root/NEXT.md"
  else
    printf 'NEXT.md not found in %s\n' "$git_root"
  fi
)

# Strip control characters (except \t, \n, \r) so ANSI color sequences cannot break JSON.
escaped=$(printf '%s' "$msg" | tr -d '\001-\010\013\014\016-\037' | awk '
  BEGIN { ORS = "" }
  {
    if (NR > 1) printf "\\n"
    line = $0
    gsub(/\\/, "\\\\", line)
    gsub(/"/, "\\\"", line)
    gsub(/\t/, "\\t", line)
    gsub(/\r/, "\\r", line)
    printf "%s", line
  }
')

printf '{"injectSteps":[{"systemMessage":{"systemMessage":"%s"}}]}\n' "$escaped"
exit 0
