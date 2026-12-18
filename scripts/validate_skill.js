#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
