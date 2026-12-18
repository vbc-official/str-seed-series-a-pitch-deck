import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
