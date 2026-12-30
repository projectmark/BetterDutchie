#!/usr/bin/env sh
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
RULES_FILE="${SCRIPT_DIR}/../rules/AGENTS.md"

if [ ! -f "${RULES_FILE}" ]; then
  exit 0
fi

if command -v node >/dev/null 2>&1; then
  if node "${SCRIPT_DIR}/session-start.mjs" </dev/null 2>/dev/null; then
    exit 0
  fi
fi

for py in python3 python; do
  if command -v "${py}" >/dev/null 2>&1; then
    if "${py}" - "${RULES_FILE}" 2>/dev/null <<'PY'
import json
import re
import sys

path = sys.argv[1]
with open(path, "r", encoding="utf-8") as fh:
    raw = fh.read()
content = re.sub(r"^---\r?\n[\s\S]*?\r?\n---\r?\n*", "", raw).strip()
if content:
    payload = {
        "hookSpecificOutput": {
            "hookEventName": "SessionStart",
            "additionalContext": content,
        }
    }
    sys.stdout.buffer.write(json.dumps(payload, ensure_ascii=False).encode("utf-8"))
PY
    then
      exit 0
    fi
  fi
done

PS_SCRIPT="${SCRIPT_DIR}/session-start.ps1"
if [ -f "${PS_SCRIPT}" ]; then
  if command -v cygpath >/dev/null 2>&1; then
    PS_WIN_SCRIPT="$(cygpath -w "${PS_SCRIPT}")"
  else
    PS_WIN_SCRIPT="${PS_SCRIPT}"
  fi

  for ps in pwsh powershell.exe powershell; do
    if command -v "${ps}" >/dev/null 2>&1; then
      if "${ps}" -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "${PS_WIN_SCRIPT}" </dev/null 2>/dev/null; then
        exit 0
      fi
    fi
  done
fi

exit 0
