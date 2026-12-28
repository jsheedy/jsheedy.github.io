#!/usr/bin/env bash
# Render the self-contained HTML résumé to a selectable US Letter PDF.
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# WeasyPrint is preferred when installed (the checked-in PDF uses it).
if [[ -z "${CHROME_BIN:-}" ]] && python3 -c 'import weasyprint' >/dev/null 2>&1; then
  python3 -m weasyprint "$root/index.html" "$root/joseph-sheedy-leadership-resume.pdf"
  echo "Created $root/joseph-sheedy-leadership-resume.pdf"
  exit 0
fi
browser="${CHROME_BIN:-}"
if [[ -z "$browser" ]]; then
  for candidate in google-chrome-stable google-chrome chromium chromium-browser; do
    if command -v "$candidate" >/dev/null 2>&1; then
      browser="$(command -v "$candidate")"
      break
    fi
  done
fi
if [[ -z "$browser" ]]; then
  echo "Install Chrome or Chromium, or set CHROME_BIN to its executable." >&2
  exit 1
fi
temp="$(mktemp -d)"
trap 'rm -rf "$temp"' EXIT
"$browser" --headless --disable-gpu --disable-dev-shm-usage --no-first-run \
  --no-pdf-header-footer --user-data-dir="$temp/profile" \
  --print-to-pdf="$temp/resume.pdf" "file://$root/index.html"
test -s "$temp/resume.pdf"
cp "$temp/resume.pdf" "$root/joseph-sheedy-leadership-resume.pdf"
echo "Created $root/joseph-sheedy-leadership-resume.pdf"
