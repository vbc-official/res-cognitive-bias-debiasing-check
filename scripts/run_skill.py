#!/usr/bin/env python3
"""Python runner and input validator for res-cognitive-bias-debiasing-check."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "469",
  "slug": "res-cognitive-bias-debiasing-check",
  "title": "Auditing Major Decisions Against Confirmation, Sunk-Cost, and Anchoring Biases",
  "description": "Runs a structured cognitive-bias audit on memos, investment cases, and strategic decisions to detect confirmation bias, sunk-cost fallacy, anchoring, availability bias, and groupthink.",
  "category": "Research, Learning & Critical Thinking",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Decision Memo or Proposal",
      "detail": "The argument, forecast, or plan being evaluated."
    },
    {
      "field": "Historical Context",
      "detail": "Prior spend, time invested, initial anchors, and who champions the proposal."
    },
    {
      "field": "Evidence Cited",
      "detail": "Data points, anecdotes, or benchmarks used to justify the recommendation."
    },
    {
      "field": "Alternatives Considered",
      "detail": "Other options evaluated (or omitted) alongside the favored choice."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Audit for Confirmation and Selection Bias",
      "actions": [
        "Check whether the memo cites only supporting anecdotes while ignoring null results or churned/lost-deal data.",
        "List the top 3 pieces of disconfirming evidence that were omitted or downplayed."
      ]
    },
    {
      "stepTitle": "Run the Sunk-Cost Clean-Slate Test",
      "actions": [
        "Strip out all references to prior spend, effort, or legacy commitments.",
        "Ask: 'If we were starting fresh today with $0 invested, would we allocate new capital to this exact path?'"
      ]
    },
    {
      "stepTitle": "Check Anchoring, Framing, and Availability",
      "actions": [
        "Trace where key numbers (price, timeline, target) originated to detect arbitrary initial anchors.",
        "Test whether recent vivid events (availability bias) are distorting base-rate probabilities, and reframe options in reverse (e.g., loss vs. gain)."
      ]
    },
    {
      "stepTitle": "Evaluate Groupthink and Planning Fallacy",
      "actions": [
        "Check if timelines and budgets rely on best-case 'inside view' estimates rather than historical reference-class actuals.",
        "Verify whether dissenting views were documented and addressed."
      ]
    },
    {
      "stepTitle": "Issue Debiasing Recommendations",
      "actions": [
        "Assign a Bias Risk Rating across key categories with specific textual evidence from the memo.",
        "Provide concrete debiasing actions (e.g., reference-class forecast, blinded review, explicit kill criteria)."
      ]
    }
  ],
  "rules": [
    "Clean-Slate Rule: Any justification containing 'we have already spent/built too much to stop now' is an automatic Sunk-Cost Fallacy flag.",
    "Reference-Class Override: If a project timeline is >25% more optimistic than the team's last 3 comparable projects without structural justification, flag Planning Fallacy.",
    "Disconfirmation Quota: A high-stakes memo must include at least 2 strong arguments or data points against its own recommendation."
  ],
  "pitfalls": [
    "Labeling every disagreement as 'confirmation bias' without pointing to specific omitted evidence.",
    "Using bias checklists as a weapon in office politics rather than an objective decision hygiene tool.",
    "Ignoring institutional incentives (e.g., empire building, career risk) that masquerade as cognitive bias."
  ],
  "checklist": [
    "Structured 6-bias audit scorecard (Confirmation, Sunk-Cost, Anchoring, Availability, Planning Fallacy, Groupthink).",
    "Specific evidence quotes or gaps flagged in the reviewed proposal.",
    "Clean-slate and reference-class recalibration notes.",
    "Concrete debiasing actions required before decision sign-off."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
