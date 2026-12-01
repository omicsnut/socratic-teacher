#!/usr/bin/env bash
# Zero-global workspace initializer for Socratic Teacher (Antigravity).
# Creates a target learning folder and wires `.agents/skills.json` directly to
# this repo's `skills/` directory — leaving all other coding projects untouched
# with 0 extra tokens in context.
#
# Usage:
#   ./portable/init-workspace.sh <target-folder> [--claude]

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <target-folder> [--claude]" >&2
  exit 1
fi

TARGET_DIR="$1"
ADD_CLAUDE=false
if [[ "${2:-}" == "--claude" ]]; then
  ADD_CLAUDE=true
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
SKILLS_DIR="${REPO_DIR}/skills"

mkdir -p "${TARGET_DIR}/.agents"

cat > "${TARGET_DIR}/.agents/skills.json" <<EOF
{
  "entries": [
    { "path": "${SKILLS_DIR}" }
  ]
}
EOF

if [[ "${ADD_CLAUDE}" == "true" ]]; then
  cat > "${TARGET_DIR}/CLAUDE.md" <<'EOF'
Read and follow AGENTS.md for all workspace rules and session startup steps.
EOF
fi

echo "Linked Socratic Teacher skills into: ${TARGET_DIR}/.agents/skills.json"
echo "Skills path: ${SKILLS_DIR}"
echo ""
echo "Next step: Open '${TARGET_DIR}' in Antigravity and say:"
echo "  \"Set up a new learning workspace for me\""
