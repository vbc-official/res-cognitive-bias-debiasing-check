#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="469"
SKILL_SLUG="res-cognitive-bias-debiasing-check"
REPO_URL="https://github.com/vbc-official/res-cognitive-bias-debiasing-check.git"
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
  printf '  - %s: %s\n' "Decision Memo or Proposal" "The argument, forecast, or plan being evaluated."
  printf '  - %s: %s\n' "Historical Context" "Prior spend, time invested, initial anchors, and who champions the proposal."
  printf '  - %s: %s\n' "Evidence Cited" "Data points, anecdotes, or benchmarks used to justify the recommendation."
  printf '  - %s: %s\n' "Alternatives Considered" "Other options evaluated (or omitted) alongside the favored choice."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Structured 6-bias audit scorecard (Confirmation, Sunk-Cost, Anchoring, Availability, Planning Fallacy, Groupthink)."
  printf '%s\n' "2. [ ] Specific evidence quotes or gaps flagged in the reviewed proposal."
  printf '%s\n' "3. [ ] Clean-slate and reference-class recalibration notes."
  printf '%s\n' "4. [ ] Concrete debiasing actions required before decision sign-off."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Audit for Confirmation and Selection Bias"
  printf '   - %s\n' "Check whether the memo cites only supporting anecdotes while ignoring null results or churned/lost-deal data."
  printf '   - %s\n' "List the top 3 pieces of disconfirming evidence that were omitted or downplayed."
  printf '%s\n' "2. Run the Sunk-Cost Clean-Slate Test"
  printf '   - %s\n' "Strip out all references to prior spend, effort, or legacy commitments."
  printf '   - %s\n' "Ask: 'If we were starting fresh today with $0 invested, would we allocate new capital to this exact path?'"
  printf '%s\n' "3. Check Anchoring, Framing, and Availability"
  printf '   - %s\n' "Trace where key numbers (price, timeline, target) originated to detect arbitrary initial anchors."
  printf '   - %s\n' "Test whether recent vivid events (availability bias) are distorting base-rate probabilities, and reframe options in reverse (e.g., loss vs. gain)."
  printf '%s\n' "4. Evaluate Groupthink and Planning Fallacy"
  printf '   - %s\n' "Check if timelines and budgets rely on best-case 'inside view' estimates rather than historical reference-class actuals."
  printf '   - %s\n' "Verify whether dissenting views were documented and addressed."
  printf '%s\n' "5. Issue Debiasing Recommendations"
  printf '   - %s\n' "Assign a Bias Risk Rating across key categories with specific textual evidence from the memo."
  printf '   - %s\n' "Provide concrete debiasing actions (e.g., reference-class forecast, blinded review, explicit kill criteria)."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Clean-Slate Rule: Any justification containing 'we have already spent/built too much to stop now' is an automatic Sunk-Cost Fallacy flag."
  printf '  * %s\n' "Reference-Class Override: If a project timeline is >25% more optimistic than the team's last 3 comparable projects without structural justification, flag Planning Fallacy."
  printf '  * %s\n' "Disconfirmation Quota: A high-stakes memo must include at least 2 strong arguments or data points against its own recommendation."
    ;;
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
