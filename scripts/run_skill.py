#!/usr/bin/env python3
"""Python runner and input validator for str-seed-series-a-pitch-deck."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "380",
  "slug": "str-seed-series-a-pitch-deck",
  "title": "Crafting Clear Seed and Series A Investor Pitch Decks",
  "description": "Structures persuasive, evidence-backed 10-to-15-slide Seed and Series A pitch decks that communicate problem urgency, traction proof, market math, and capital milestones.",
  "category": "Startup, SaaS & Business Finance",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Stage & Raise Target",
      "detail": "Round stage (Pre-Seed, Seed, Series A), target raise amount, and 18-24 month milestones."
    },
    {
      "field": "Traction & Cohort Metrics",
      "detail": "ARR/MRR growth, NRR, retention curves, pilot conversions, or waitlist velocity."
    },
    {
      "field": "Market & ICP Sizing",
      "detail": "Count of target buyers in core geography and validated annual contract value."
    },
    {
      "field": "Team & Moat Evidence",
      "detail": "Founder-market fit credentials, technical edge, distribution advantage, or IP."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define the Narrative Arc and Stage Fit",
      "actions": [
        "Tailor emphasis by stage: Pre-Seed/Seed focuses on insight, team, and early pull; Series A focuses on repeatable GTM and unit economics.",
        "Write a 12-sentence outline where each sentence becomes the headline of one slide."
      ]
    },
    {
      "stepTitle": "Draft Core Problem, Solution, and Why Now",
      "actions": [
        "Quantify the cost of the status quo for the buyer using concrete time, money, or risk numbers.",
        "Show the product workflow in 1-2 clean visuals and explain the structural shift making this possible now."
      ]
    },
    {
      "stepTitle": "Present Traction and Bottoms-Up Market Math",
      "actions": [
        "Display clean charts of revenue growth, cohort retention, or engagement alongside key unit economics.",
        "Calculate SOM/SAM/TAM from Target Accounts * ACV rather than citing generic third-party analyst reports."
      ]
    },
    {
      "stepTitle": "Articulate GTM, Moat, and Competition",
      "actions": [
        "Show how customers are acquired today (channel, CAC, payback) and how that scales over the next 18 months.",
        "Position competitors honestly on axes that matter to buyers rather than a rigged all-checkmarks matrix."
      ]
    },
    {
      "stepTitle": "Finalize the Ask, Use of Funds, and Appendix",
      "actions": [
        "State the exact raise amount, runway duration, and 3-4 measurable milestones the capital unlocks for the next round.",
        "Move dense financial tables, detailed org charts, and deep product specs into an appendix."
      ]
    }
  ],
  "rules": [
    "Target 10-14 core slides for live pitching and < 35 words per slide for rapid partner skimming.",
    "Bottoms-Up TAM = Total Qualified Target Accounts * Realistic Annual Contract Value (ACV).",
    "Raise Size = (Planned 18-24 Month Net Burn) * 1.20 Contingency Buffer."
  ],
  "pitfalls": [
    "Writing generic slide headers ('The Problem', 'Competition') instead of insight-driven headlines.",
    "Using a 2x2 competitor chart with your logo alone in the top-right corner and no credible differentiation.",
    "Asking for capital without tying it to concrete Series A/B graduation milestones."
  ],
  "checklist": [
    "12-to-14-slide narrative outline with takeaway headlines",
    "Slide-by-slide copy and visual chart specification",
    "Bottoms-up TAM/SAM/SOM calculation worksheet",
    "Fundraising appendix covering unit economics, cohort retention, and use of funds"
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
