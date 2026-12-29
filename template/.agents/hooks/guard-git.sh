#!/bin/sh
# PreToolUse guard for Antigravity run_command calls.
# Zero-dependency POSIX sh + awk + grep. Blocks common forms of git push,
# git add -A/--all/././, and git commit -a/-am/--all.
# Workspace PreToolUse hooks in Antigravity fail open on error, timeout, or invalid JSON,
# so blocking emits strict protojson on stdout and exits 0.
# Known limits: misses git aliases/wrappers, does not decode \uXXXX escapes, and matches
# quoted or unquoted non-command text inside CommandLine (such as a commit message or echo
# containing "git push"). It uses a small brace-depth awk scanner rather than a full JSON
# parser, so a literal "toolCall": { inside an earlier string field could confuse it.

set -eu

cmd=$(awk '
  function skip_ws(s, p, n,    c) {
    while (p <= n) {
      c = substr(s, p, 1)
      if (c == " " || c == "\t" || c == "\n" || c == "\r") p++
      else break
    }
    return p
  }
  # Reads a JSON string starting at opening quote index p; sets val and returns next index.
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
  # Extracts string field target_key directly inside JSON object starting at index p ("{").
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
  # Finds direct object field target_key inside JSON object starting at index p ("{").
  function find_direct_obj(s, p, n, target_key,    depth, key, nextp, c) {
    if (substr(s, p, 1) != "{") return 0
    depth = 1
    p++
    while (p <= n && depth > 0) {
      p = skip_ws(s, p, n)
      if (p > n) return 0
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
        if (nextp == 0) return 0
        key = val
        p = skip_ws(s, nextp, n)
        if (depth == 1 && substr(s, p, 1) == ":" && key == target_key) {
          p = skip_ws(s, p + 1, n)
          if (substr(s, p, 1) == "{") return p
          return 0
        }
        if (substr(s, p, 1) == ":") {
          p = skip_ws(s, p + 1, n)
        }
        continue
      }
      p++
    }
    return 0
  }
  { buf = buf $0 "\n" }
  END {
    n = length(buf)
    p = skip_ws(buf, 1, n)
    if (p > n || substr(buf, p, 1) != "{") exit 0
    tc = find_direct_obj(buf, p, n, "toolCall")
    if (tc == 0) exit 0
    args = find_direct_obj(buf, tc, n, "args")
    if (args == 0) exit 0
    out = find_direct_str(buf, args, n, "CommandLine")
    if (out != "") print out
  }
')

if [ -z "$cmd" ]; then
  printf '{}\n'
  exit 0
fi

# Collapse shell line continuations before regex matching.
cmd=$(printf '%s\n' "$cmd" | awk '
  {
    line = $0
    if (sub(/\\$/, "", line)) {
      buf = buf line
    } else {
      print buf line
      buf = ""
    }
  }
  END {
    if (buf != "") print buf
  }
')

argval='("[^"]*"|'\''[^'\'']*'\''|([^[:space:]\\]|\\.)+)'
git_opt="(-[Cc][[:space:]]*${argval}|-c[[:space:]]+[^[:space:]=]+=${argval}|--(git-dir|work-tree|namespace|exec-path|super-prefix)[[:space:]]+${argval}|-[^[:space:]]+)"
git_prefix="(^|[^[:alnum:]_-])git([[:space:]]+${git_opt})*[[:space:]]+"

if printf '%s\n' "$cmd" | grep -Eq "${git_prefix}push([^[:alnum:]_.-]|$)"; then
  printf '{"decision":"deny","reason":"Blocked by project hook: never push. The owner pushes."}\n'
  exit 0
fi

if printf '%s\n' "$cmd" | grep -Eq "${git_prefix}add([[:space:]]+[^;|&]*)*[[:space:]]+(-[[:alpha:]]*A[[:alpha:]]*|--all|\./?)([[:space:]]|$|[;|&)])"; then
  printf '{"decision":"deny","reason":"Blocked by project hook: stage explicitly by path, not git add -A, --all, or ."}\n'
  exit 0
fi

if printf '%s\n' "$cmd" | grep -Eq "${git_prefix}commit([[:space:]]+[^;|&]*)*[[:space:]]+(-[[:alpha:]]*a[[:alpha:]]*|--all)([[:space:]\"'\'']|$|[;|&)])"; then
  printf '{"decision":"deny","reason":"Blocked by project hook: stage explicitly by path, not git commit -a, -am, or --all."}\n'
  exit 0
fi

printf '{}\n'
exit 0
