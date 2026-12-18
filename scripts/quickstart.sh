#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="380"
SKILL_SLUG="str-seed-series-a-pitch-deck"
REPO_URL="https://github.com/vbc-official/str-seed-series-a-pitch-deck.git"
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
  printf '  - %s: %s\n' "Stage & Raise Target" "Round stage (Pre-Seed, Seed, Series A), target raise amount, and 18-24 month milestones."
  printf '  - %s: %s\n' "Traction & Cohort Metrics" "ARR/MRR growth, NRR, retention curves, pilot conversions, or waitlist velocity."
  printf '  - %s: %s\n' "Market & ICP Sizing" "Count of target buyers in core geography and validated annual contract value."
  printf '  - %s: %s\n' "Team & Moat Evidence" "Founder-market fit credentials, technical edge, distribution advantage, or IP."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 12-to-14-slide narrative outline with takeaway headlines"
  printf '%s\n' "2. [ ] Slide-by-slide copy and visual chart specification"
  printf '%s\n' "3. [ ] Bottoms-up TAM/SAM/SOM calculation worksheet"
  printf '%s\n' "4. [ ] Fundraising appendix covering unit economics, cohort retention, and use of funds"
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
