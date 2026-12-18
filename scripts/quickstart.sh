#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="335"
SKILL_SLUG="gro-plg-product-led-growth-loops"
REPO_URL="https://github.com/vbc-official/gro-plg-product-led-growth-loops.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Core Product Workflow" "Step-by-step map of how a user creates, collaborates on, or exports value inside the product."
  printf '  - %s: %s\n' "Current Organic & Invite Metrics" "Percentage of signups from invites, shared links, or 'Powered by' embeds, plus viral cycle time."
  printf '  - %s: %s\n' "Target Persona & Use Case" "Whether users collaborate internally (team), externally (clients/vendors), or publish publicly."
  printf '  - %s: %s\n' "Onboarding & Activation Rate" "Percentage of invited or organic recipients who complete signup and reach the Aha-Moment."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Diagrammed PLG loop architecture showing inputs, actions, outputs, and reinvestment."
  printf '%s\n' "2. [ ] Recipient landing experience wireframe and contextual CTA specs."
  printf '%s\n' "3. [ ] K-factor and CAC-multiplier baseline model."
  printf '%s\n' "4. [ ] Tracking plan covering loop exposure, sharing rate, and recipient conversion."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
