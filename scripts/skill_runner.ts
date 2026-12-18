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
  "id": "335",
  "slug": "gro-plg-product-led-growth-loops",
  "title": "Designing Self-Serve Product-Led Growth (PLG) Viral and Content Loops",
  "description": "Architects self-serve Product-Led Growth (PLG) loops - including viral collaboration, powered-by badges, and user-generated content loops - that compound organic acquisition.",
  "category": "Growth, Paid Ads & CRO",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Core Product Workflow",
      "detail": "Step-by-step map of how a user creates, collaborates on, or exports value inside the product."
    },
    {
      "field": "Current Organic & Invite Metrics",
      "detail": "Percentage of signups from invites, shared links, or 'Powered by' embeds, plus viral cycle time."
    },
    {
      "field": "Target Persona & Use Case",
      "detail": "Whether users collaborate internally (team), externally (clients/vendors), or publish publicly."
    },
    {
      "field": "Onboarding & Activation Rate",
      "detail": "Percentage of invited or organic recipients who complete signup and reach the Aha-Moment."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Identify Natural Loop Mechanics",
      "actions": [
        "Audit product touchpoints for Viral Loops (team invites, client approvals), Content Loops (public templates, SEO pages), or Badge Loops (embeddable widgets).",
        "Select the loop type that aligns with what users already want to share to get their job done."
      ]
    },
    {
      "stepTitle": "Map Every Step of the Loop",
      "actions": [
        "Diagram the full cycle: New User -> Core Action -> Share/Publish Output -> External Viewer Sees Value -> Viewer Signs Up -> New User.",
        "Measure conversion rate and cycle time at each link in the loop."
      ]
    },
    {
      "stepTitle": "Design the Recipient Experience",
      "actions": [
        "Ensure shared links, embeds, or templates deliver immediate read/preview value without forcing an immediate signup wall.",
        "Place contextual, low-friction CTAs (e.g., 'Duplicate this template', 'Comment on this doc') at peak intent."
      ]
    },
    {
      "stepTitle": "Optimize Loop Velocity and Viral Factor",
      "actions": [
        "Increase the % of activated users who share/invite (e.g., default-open sharing, 1-click guest collaboration).",
        "Shorten viral cycle time by triggering collaboration prompts right after the user's Aha-Moment."
      ]
    },
    {
      "stepTitle": "Instrument Loop Telemetry",
      "actions": [
        "Track K-factor (invites sent x invite conversion rate) and loop-driven new signups by cohort.",
        "Monitor spam/abuse signals to ensure growth loops do not degrade recipient trust."
      ]
    }
  ],
  "rules": [
    "Viral Factor (K) = (Average Invites or Shares per User) x (Recipient Signup Conversion Rate).",
    "Even a sub-viral loop (K = 0.25-0.50) acts as a powerful CAC multiplier: Effective Multiplier = 1 / (1 - K).",
    "Every loop step must have a clearly instrumented event: Loop_Exposed -> Loop_Triggered -> Loop_Converted."
  ],
  "pitfalls": [
    "Forcing recipients to create an account just to view a shared file, killing conversion.",
    "Adding intrusive 'Powered by' watermarks on paid enterprise tiers instead of free/starter tiers.",
    "Optimizing for spammy contact-list imports that hurt brand reputation and deliverability."
  ],
  "checklist": [
    "Diagrammed PLG loop architecture showing inputs, actions, outputs, and reinvestment.",
    "Recipient landing experience wireframe and contextual CTA specs.",
    "K-factor and CAC-multiplier baseline model.",
    "Tracking plan covering loop exposure, sharing rate, and recipient conversion."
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
