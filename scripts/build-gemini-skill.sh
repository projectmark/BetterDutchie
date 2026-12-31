#!/usr/bin/env bash
# Bouwt het kant-en-klare Gemini-vaardigheidspakket gemini-app/better-dutchie.zip op uit de bronbestanden.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
OUTPUT_ZIP="${1:-${SOURCE_ROOT}/gemini-app/better-dutchie.zip}"

mkdir -p "$(dirname "${OUTPUT_ZIP}")"

for src in \
  "${SOURCE_ROOT}/gemini-app/better-dutchie/SKILL.md" \
  "${SOURCE_ROOT}/skills/dutch-style-guide/references/dutch-style-guide.md" \
  "${SOURCE_ROOT}/LICENSE" \
  "${SOURCE_ROOT}/NOTICE.md"; do
  if [[ ! -f "${src}" ]]; then
    echo "Fout: bronbestand ontbreekt: ${src}" >&2
    exit 1
  fi
done

rm -f "${OUTPUT_ZIP}"

# Gemini Apps verwacht SKILL.md direct in de hoofdmap van de zip (zonder extra bovenliggende map)
# en zonder bestanden zonder extensie (daarom LICENSE.txt).
if command -v python3 >/dev/null 2>&1; then
  python3 - "${SOURCE_ROOT}" "${OUTPUT_ZIP}" <<'PY'
import sys
import zipfile
from pathlib import Path

root = Path(sys.argv[1])
out_zip = Path(sys.argv[2])

items = [
    ("SKILL.md", root / "gemini-app" / "better-dutchie" / "SKILL.md"),
    ("references/dutch-style-guide.md", root / "skills" / "dutch-style-guide" / "references" / "dutch-style-guide.md"),
    ("LICENSE.txt", root / "LICENSE"),
    ("NOTICE.md", root / "NOTICE.md"),
]

with zipfile.ZipFile(out_zip, "w", compression=zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
    for entry, path in items:
        zf.write(path, arcname=entry)

with zipfile.ZipFile(out_zip, "r") as zf:
    names = set(zf.namelist())
    for entry, _ in items:
        if entry not in names:
            raise SystemExit(f"Verwachte entry ontbreekt in zip: {entry}")
PY
elif command -v zip >/dev/null 2>&1; then
  STAGE_DIR="$(mktemp -d)"
  trap 'rm -rf "${STAGE_DIR}"' EXIT
  mkdir -p "${STAGE_DIR}/references"
  cp "${SOURCE_ROOT}/gemini-app/better-dutchie/SKILL.md" "${STAGE_DIR}/SKILL.md"
  cp "${SOURCE_ROOT}/skills/dutch-style-guide/references/dutch-style-guide.md" "${STAGE_DIR}/references/dutch-style-guide.md"
  cp "${SOURCE_ROOT}/LICENSE" "${STAGE_DIR}/LICENSE.txt"
  cp "${SOURCE_ROOT}/NOTICE.md" "${STAGE_DIR}/NOTICE.md"
  (cd "${STAGE_DIR}" && zip -9 -q -r "${OUTPUT_ZIP}" SKILL.md references LICENSE.txt NOTICE.md)
else
  echo "Fout: python3 of zip is vereist om better-dutchie.zip te bouwen." >&2
  exit 1
fi

ZIP_SIZE="$(wc -c < "${OUTPUT_ZIP}" | tr -d '[:space:]')"
echo "Gemini-vaardigheidspakket gebouwd en gecontroleerd (${ZIP_SIZE} bytes):"
echo "  ${OUTPUT_ZIP}"
